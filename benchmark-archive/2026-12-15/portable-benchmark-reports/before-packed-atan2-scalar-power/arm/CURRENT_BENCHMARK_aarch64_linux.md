# nvarray full benchmark (aarch64, linux)

**2026-12-15 13:22 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1991/1997**
Median nvarray vs NumPy: **2.22× faster** · Average nvarray vs NumPy: **3.83× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| ascontiguousarray **NumPy wins** | 3 elements | 66.5 | 69.0 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 66.5 | 68.5 | 1.03× slower |
| asarray **NumPy wins** | 3 elements | 66.5 | 68.0 | 1.02× slower |
| asarray **NumPy wins** | 1,024 elements | 66.5 | 68.0 | 1.02× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 53.4 | 53.5 | 1.00× slower |
| Arguments: array copy | 8 × 3, float64 | 140.0 | 140.0 | same speed |
| Array method: tolist.rows | 1,024 × 3 float64 | 84,801.7 | 81,379.7 | 1.04× faster |
| Array method: tobytes | 1,024 elements | 210.4 | 201.9 | 1.04× faster |
| Array method: tobytes | 3 elements | 96.7 | 92.3 | 1.05× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 71,195.1 | 67,912.1 | 1.05× faster |
| Array method: tolist | 3 elements | 133.3 | 126.9 | 1.05× faster |
| Array protocol: len | 3 int64 elements | 56.3 | 53.4 | 1.05× faster |
| Array method: tolist | 1,024 elements | 16,288.1 | 15,358.6 | 1.06× faster |
| Arguments: asarray copy | 8 × 3, float64 | 150.0 | 140.0 | 1.07× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,208.5 | 1,112.6 | 1.09× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 70,577.6 | 63,988.6 | 1.10× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 2,500.0 | 1.12× faster |
| Array method: tolist.rows | 3 × 3 float64 | 221.0 | 194.5 | 1.14× faster |
| Array protocol: reversed | 3 int64 elements | 278.4 | 242.6 | 1.15× faster |
| Arguments: array copy | 512 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| Arguments: asarray copy | 512 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 2,500.0 | 1.16× faster |
| Output reuse: sign | 512 × 3, float64 | 970.0 | 835.0 | 1.16× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 2,400.0 | 1.17× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 2,400.0 | 1.17× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 59,855.6 | 51,284.6 | 1.17× faster |
| interp | 1,024 elements | 3,295.5 | 2,807.0 | 1.17× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,466.7 | 1,238.8 | 1.18× faster |
| Array method: transpose | 3 elements | 188.0 | 158.5 | 1.19× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 600.0 | 500.0 | 1.20× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 600.0 | 500.0 | 1.20× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 146.5 | 121.0 | 1.21× faster |
| Output reuse: sqrt | 512 × 3, float64 | 800.0 | 660.0 | 1.21× faster |
| fromiter | 1,024 elements | 13,506.0 | 11,134.5 | 1.21× faster |
| Output reuse: isnan | 512 × 3, float64 | 450.0 | 370.0 | 1.22× faster |
| Arguments: fromiter count | 512 Python integers | 6,950.0 | 5,695.0 | 1.22× faster |
| zeros | 1,024 elements | 200.3 | 163.8 | 1.22× faster |
| Array method: transpose | 1,024 elements | 194.0 | 158.5 | 1.22× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,900.0 | 4,000.0 | 1.22× faster |
| Output reuse: isinf | 512 × 3, float64 | 455.0 | 370.0 | 1.23× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,800.0 | 3,900.0 | 1.23× faster |
| Arguments: astype copy | 8 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| log | 1,024 elements | 3,665.0 | 2,972.0 | 1.23× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,040.0 | 840.0 | 1.24× faster |
| Array method: prod | 1,024 elements | 1,669.5 | 1,347.0 | 1.24× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 800.0 | 1.25× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 800.0 | 1.25× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 13,010.0 | 10,380.0 | 1.25× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 12,970.0 | 10,290.0 | 1.26× faster |
| Array method: reshape | 1,024 elements | 167.8 | 132.6 | 1.27× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 13,220.0 | 10,440.0 | 1.27× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,010.0 | 795.0 | 1.27× faster |
| concatenate | 3 elements | 385.0 | 302.0 | 1.27× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,645.8 | 1,290.7 | 1.28× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,200.0 | 2,500.0 | 1.28× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 2,500.0 | 1.28× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,000.0 | 3,900.0 | 1.28× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,200.0 | 4,830.1 | 1.28× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 700.0 | 1.29× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 700.0 | 1.29× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 700.0 | 1.29× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 700.0 | 1.29× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 700.0 | 1.29× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 700.0 | 1.29× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 700.0 | 1.29× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 700.0 | 1.29× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| empty | 1,024 elements | 149.1 | 115.7 | 1.29× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,900.0 | 3,800.0 | 1.29× faster |
| sign | 1,024 elements | 702.7 | 544.6 | 1.29× faster |
| Array method: ravel | 1,024 elements | 113.5 | 87.9 | 1.29× faster |
| arctan | 1,024 elements | 3,459.5 | 2,676.5 | 1.29× faster |
| sqrt | 1,024 elements | 580.4 | 448.2 | 1.29× faster |
| unique | 1,024 elements | 8,216.4 | 6,295.9 | 1.31× faster |
| Array method: ravel | 3 elements | 113.8 | 87.2 | 1.31× faster |
| integer mod | 1,024 elements, int64 | 1,611.8 | 1,233.0 | 1.31× faster |
| Arguments: astype copy | 512 × 3, float64 | 170.0 | 130.0 | 1.31× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,050.0 | 800.0 | 1.31× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,405.8 | 1,067.5 | 1.32× faster |
| arange | 1,024 elements | 627.2 | 472.7 | 1.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 800.0 | 600.0 | 1.33× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,200.0 | 2,400.0 | 1.33× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 750.0 | 1.33× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 2,800.0 | 2,100.0 | 1.33× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 2,800.0 | 2,100.0 | 1.33× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,585.0 | 2,670.0 | 1.34× faster |
| minimum | 1,024 elements | 433.2 | 321.7 | 1.35× faster |
| hypot | 1,024 elements | 4,411.9 | 3,274.9 | 1.35× faster |
| Output reuse: degrees | 8 × 3, float64 | 310.0 | 230.0 | 1.35× faster |
| nvarray | 3 elements | 129.7 | 96.2 | 1.35× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,700.0 | 2,000.0 | 1.35× faster |
| in-place mod | 1,024 elements | 2,300.0 | 1,700.0 | 1.35× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,250.0 | 2,400.0 | 1.35× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 950.0 | 700.0 | 1.36× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 950.0 | 700.0 | 1.36× faster |
| Output reuse: logical not | 8 × 3, float64 | 300.0 | 220.0 | 1.36× faster |
| multiply | 1,024 elements | 434.9 | 318.8 | 1.36× faster |
| divide | 1,024 elements | 483.7 | 354.0 | 1.37× faster |
| squeeze | 1 × 3 | 240.0 | 175.5 | 1.37× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 9,300.0 | 6,800.0 | 1.37× faster |
| float64 | scalar 3 | 122.5 | 89.5 | 1.37× faster |
| maximum | 1,024 elements | 444.2 | 324.5 | 1.37× faster |
| add | 1,024 elements | 434.5 | 317.1 | 1.37× faster |
| Output reuse: trunc | 512 × 3, float64 | 460.0 | 335.0 | 1.37× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,100.0 | 800.0 | 1.38× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 800.0 | 1.38× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 800.0 | 1.38× faster |
| Output reuse: arctan | 512 × 3, float64 | 4,960.0 | 3,600.0 | 1.38× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 690.0 | 500.0 | 1.38× faster |
| log2 | 1,024 elements | 3,670.0 | 2,640.5 | 1.39× faster |
| flip | 1,024 elements | 346.0 | 248.5 | 1.39× faster |
| integer remainder | 1,024 elements, int64 | 1,712.1 | 1,228.5 | 1.39× faster |
| Output reuse: square | 512 × 3, float64 | 460.0 | 330.0 | 1.39× faster |
| count nonzero | 1,024 elements | 531.5 | 381.0 | 1.40× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,340.0 | 960.0 | 1.40× faster |
| Output reuse: log | 512 × 3, float64 | 5,280.0 | 3,780.0 | 1.40× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,500.0 | 6,800.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 700.0 | 500.0 | 1.40× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,400.0 | 1,000.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 700.0 | 500.0 | 1.40× faster |
| true divide | 1,024 elements | 474.8 | 338.8 | 1.40× faster |
| Output reuse: divmod | 8 × 3, float64 | 800.0 | 570.0 | 1.40× faster |
| Output reuse: log2 | 512 × 3, float64 | 5,280.1 | 3,760.0 | 1.40× faster |
| where(condition): 1d | 8 elements | 310.0 | 220.0 | 1.41× faster |
| Output reuse: radians | 8 × 3, float64 | 310.0 | 220.0 | 1.41× faster |
| Output reuse: power | 512 × 3, float64 | 10,120.1 | 7,160.0 | 1.41× faster |
| subtract | 1,024 elements | 449.1 | 317.4 | 1.41× faster |
| concatenate | 1,024 elements | 695.0 | 491.0 | 1.42× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 850.0 | 600.0 | 1.42× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 850.0 | 600.0 | 1.42× faster |
| flip | 3 elements | 354.5 | 250.0 | 1.42× faster |
| Output reuse: isfinite | 512 × 3, float64 | 440.0 | 310.0 | 1.42× faster |
| Output reuse: divmod | 512 × 3, float64 | 7,445.1 | 5,245.0 | 1.42× faster |
| Output reuse: hypot | 512 × 3, float64 | 5,000.0 | 3,520.0 | 1.42× faster |
| Output reuse: add | 512 × 3, float64 | 640.0 | 450.0 | 1.42× faster |
| sqrt out | 512 elements | 470.0 | 330.0 | 1.42× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,000.0 | 1,400.0 | 1.43× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,000.0 | 700.0 | 1.43× faster |
| in-place power | 1,024 elements | 1,000.0 | 700.0 | 1.43× faster |
| nvarray | 1,024 elements | 205.3 | 143.6 | 1.43× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,950.0 | 1.44× faster |
| atleast 1d | 1,024 elements | 205.5 | 143.0 | 1.44× faster |
| integer floor divide | 1,024 elements, int64 | 1,181.9 | 822.2 | 1.44× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,150.0 | 800.0 | 1.44× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,150.0 | 800.0 | 1.44× faster |
| Output reuse: signbit | 512 × 3, float64 | 410.0 | 285.0 | 1.44× faster |
| Output reuse: log | 8 × 3, float64 | 360.0 | 250.0 | 1.44× faster |
| Output reuse: arctan | 8 × 3, float64 | 360.0 | 250.0 | 1.44× faster |
| zeros | 3 elements | 129.1 | 89.5 | 1.44× faster |
| Arguments: fromiter count | 8 Python integers | 570.0 | 395.0 | 1.44× faster |
| empty | 3 elements | 125.0 | 86.6 | 1.44× faster |
| Output reuse: subtract | 512 × 3, float64 | 650.0 | 450.0 | 1.44× faster |
| Output reuse: multiply | 512 × 3, float64 | 650.0 | 450.0 | 1.44× faster |
| random.seed | seed value | 1,451.0 | 1,001.5 | 1.45× faster |
| arcsin | 1,024 elements | 4,094.5 | 2,826.0 | 1.45× faster |
| Output reuse: floor divide | 512 × 3, float64 | 7,140.1 | 4,925.0 | 1.45× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,900.0 | 2,000.0 | 1.45× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,900.0 | 2,000.0 | 1.45× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,780.6 | 1,915.9 | 1.45× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 900.0 | 620.0 | 1.45× faster |
| Arguments: take clip | 512 × 3, float64 | 1,890.0 | 1,300.0 | 1.45× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 800.0 | 550.0 | 1.45× faster |
| divmod | 1,024 elements | 5,405.1 | 3,706.6 | 1.46× faster |
| Arguments: bincount weights | 8 elements | 380.0 | 260.0 | 1.46× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 11,020.1 | 7,510.0 | 1.47× faster |
| Output reuse: floor | 512 × 3, float64 | 470.0 | 320.0 | 1.47× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,500.0 | 1,700.0 | 1.47× faster |
| random.rand | 1,024 elements | 3,868.5 | 2,628.0 | 1.47× faster |
| atleast 1d | 3 elements | 219.5 | 149.0 | 1.47× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,900.0 | 1.47× faster |
| arctan2 | 1,024 elements | 8,396.3 | 5,689.6 | 1.48× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,430.0 | 4,350.0 | 1.48× faster |
| Output reuse: log2 | 8 × 3, float64 | 370.0 | 250.0 | 1.48× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,230.0 | 830.0 | 1.48× faster |
| Array method: reshape | 3 elements | 168.4 | 113.6 | 1.48× faster |
| radians | 3 elements | 214.5 | 144.2 | 1.49× faster |
| operator.divmod | 1,024 elements | 1,907.2 | 1,279.3 | 1.49× faster |
| integer divmod | 1,024 elements, int64 | 1,884.8 | 1,263.5 | 1.49× faster |
| isinf | 1,024 elements | 361.0 | 241.5 | 1.49× faster |
| var | 3 elements | 4,809.0 | 3,215.5 | 1.50× faster |
| isnan | 1,024 elements | 362.0 | 242.0 | 1.50× faster |
| logical xor | 1,024 elements | 897.7 | 599.8 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 900.0 | 600.0 | 1.50× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,600.0 | 2,400.0 | 1.50× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 800.0 | 1.50× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 800.0 | 1.50× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,050.0 | 700.0 | 1.50× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,050.0 | 700.0 | 1.50× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,050.0 | 700.0 | 1.50× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,050.0 | 700.0 | 1.50× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,600.0 | 2,400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 600.0 | 400.0 | 1.50× faster |
| in-place power | 3 elements | 600.0 | 400.0 | 1.50× faster |
| Output reuse: exp | 8 × 3, float64 | 360.0 | 240.0 | 1.50× faster |
| Output reuse: square | 8 × 3, float64 | 300.0 | 200.0 | 1.50× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 780.0 | 520.0 | 1.50× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 780.0 | 520.0 | 1.50× faster |
| var | 1,024 elements | 5,623.5 | 3,741.0 | 1.50× faster |
| Output reuse: remainder | 512 × 3, float64 | 7,080.0 | 4,700.0 | 1.51× faster |
| power | 1,024 elements | 6,816.7 | 4,522.7 | 1.51× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,400.0 | 2,250.0 | 1.51× faster |
| float64 | scalar 1,024 | 122.5 | 81.0 | 1.51× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,195.0 | 790.0 | 1.51× faster |
| Output reuse: rint | 512 × 3, float64 | 470.0 | 310.0 | 1.52× faster |
| array | 3 elements | 218.5 | 144.1 | 1.52× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 790.0 | 520.0 | 1.52× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,800.0 | 2,500.0 | 1.52× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,800.0 | 2,500.0 | 1.52× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,500.0 | 2,300.0 | 1.52× faster |
| Output reuse: ceil | 512 × 3, float64 | 480.0 | 315.1 | 1.52× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 2,100.0 | 1.52× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,869.9 | 3,850.0 | 1.52× faster |
| Arguments: astype dtype | 512 × 3, float64 | 565.0 | 370.0 | 1.53× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,300.0 | 850.0 | 1.53× faster |
| Output reuse: log1p | 8 × 3, float64 | 390.0 | 255.0 | 1.53× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 2,940.0 | 1,920.0 | 1.53× faster |
| integer less | 1,024 elements, int64 | 398.5 | 259.9 | 1.53× faster |
| Array method: copy | 1,024 elements | 316.8 | 206.6 | 1.53× faster |
| integer operator.greater equal | 1,024 elements, int64 | 421.3 | 274.7 | 1.53× faster |
| pow | 1,024 elements | 7,085.6 | 4,617.3 | 1.53× faster |
| Array method: astype | 1,024 elements | 447.1 | 291.2 | 1.54× faster |
| equal | 1,024 elements | 407.4 | 265.1 | 1.54× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 650.0 | 1.54× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 5,895.0 | 3,830.0 | 1.54× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 710.0 | 460.0 | 1.54× faster |
| Output reuse: minimum | 512 × 3, float64 | 850.0 | 550.0 | 1.55× faster |
| Output reuse: vecdot | 512 × 3, float64 | 2,690.0 | 1,740.0 | 1.55× faster |
| operator.floordiv | 1,024 elements | 1,274.0 | 823.2 | 1.55× faster |
| Arguments: bincount weights | 512 elements | 930.0 | 600.0 | 1.55× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,280.0 | 1,465.0 | 1.56× faster |
| Output reuse: maximum | 512 × 3, float64 | 850.0 | 545.0 | 1.56× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 390.0 | 250.0 | 1.56× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,600.0 | 1.56× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 5,000.0 | 3,200.0 | 1.56× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 5,000.0 | 3,200.0 | 1.56× faster |
| bincount | 3 elements | 255.5 | 163.5 | 1.56× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,600.0 | 2,300.0 | 1.57× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,600.0 | 2,300.0 | 1.57× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,600.0 | 2,300.0 | 1.57× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 2,300.0 | 1.57× faster |
| Output reuse: abs | 512 × 3, float64 | 470.0 | 300.0 | 1.57× faster |
| around.decimals | 1,024 elements | 2,107.5 | 1,342.0 | 1.57× faster |
| deg2rad | 3 elements | 214.9 | 136.8 | 1.57× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 2,100.0 | 1.57× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 700.0 | 1.57× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,200.0 | 1,400.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,100.0 | 700.0 | 1.57× faster |
| integer greater equal | 1,024 elements, int64 | 409.9 | 260.8 | 1.57× faster |
| mod | 3 elements | 251.9 | 159.9 | 1.58× faster |
| fmax | 1,024 elements | 441.5 | 280.0 | 1.58× faster |
| Output reuse: divide | 512 × 3, float64 | 710.0 | 450.0 | 1.58× faster |
| greater | 1,024 elements | 413.1 | 261.7 | 1.58× faster |
| Arguments: transpose axes | 512 × 3, float64 | 450.0 | 285.0 | 1.58× faster |
| Output reuse: trunc | 8 × 3, float64 | 300.0 | 190.0 | 1.58× faster |
| remainder | 3 elements | 250.8 | 158.8 | 1.58× faster |
| pow | 3 elements | 265.8 | 168.1 | 1.58× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 11,400.0 | 7,200.0 | 1.58× faster |
| Output reuse: arcsin | 8 × 3, float64 | 380.0 | 240.0 | 1.58× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,200.0 | 5,800.0 | 1.59× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,700.0 | 1.59× faster |
| degrees | 3 elements | 218.4 | 137.5 | 1.59× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,500.0 | 2,200.0 | 1.59× faster |
| vecdot | 1,024 elements | 840.0 | 528.0 | 1.59× faster |
| Array method: copy | 3 elements | 170.7 | 107.2 | 1.59× faster |
| iterable | 3 elements | 111.5 | 70.0 | 1.59× faster |
| integer operator.greater | 1,024 elements, int64 | 418.8 | 262.9 | 1.59× faster |
| Output reuse: logical not | 512 × 3, float64 | 940.0 | 590.0 | 1.59× faster |
| Output reuse: round | 512 × 3, float64 | 940.0 | 590.0 | 1.59× faster |
| frombuffer.writable | 3 elements | 194.5 | 122.0 | 1.59× faster |
| frombuffer.writable | 1,024 elements | 197.0 | 123.5 | 1.60× faster |
| exp | 1,024 elements | 3,211.0 | 2,012.5 | 1.60× faster |
| integer equal | 1,024 elements, int64 | 415.8 | 260.6 | 1.60× faster |
| less | 1,024 elements | 438.8 | 274.9 | 1.60× faster |
| power | 3 elements | 271.6 | 169.8 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 800.0 | 500.0 | 1.60× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 500.0 | 1.60× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,600.0 | 1,000.0 | 1.60× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 500.0 | 1.60× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,600.0 | 1,000.0 | 1.60× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 800.0 | 500.0 | 1.60× faster |
| in-place mod | 3 elements | 800.0 | 500.0 | 1.60× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,300.0 | 5,800.0 | 1.60× faster |
| left shift | 1,024 elements | 509.3 | 317.4 | 1.60× faster |
| less equal | 1,024 elements | 428.6 | 266.7 | 1.61× faster |
| indices | 32 × 32 | 2,353.0 | 1,464.0 | 1.61× faster |
| integer greater | 1,024 elements, int64 | 417.7 | 259.7 | 1.61× faster |
| fmin | 1,024 elements | 445.0 | 276.5 | 1.61× faster |
| integer operator.less equal | 1,024 elements, int64 | 423.0 | 262.7 | 1.61× faster |
| sin out | 512 elements | 2,240.0 | 1,390.0 | 1.61× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,000.0 | 3,100.0 | 1.61× faster |
| integer less equal | 1,024 elements, int64 | 419.7 | 259.7 | 1.62× faster |
| floor divide | 1,024 elements | 4,823.2 | 2,983.1 | 1.62× faster |
| iterable | 1,024 elements | 112.5 | 69.5 | 1.62× faster |
| log1p | 1,024 elements | 4,995.0 | 3,084.5 | 1.62× faster |
| where(condition): 2d | 8 × 2 | 470.0 | 290.0 | 1.62× faster |
| Array method: flatten | 3 elements | 173.6 | 106.9 | 1.62× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 5,850.0 | 3,600.0 | 1.62× faster |
| Arguments: transpose axes | 8 × 3, float64 | 455.0 | 280.0 | 1.62× faster |
| round.decimals | 1,024 elements | 2,186.5 | 1,345.5 | 1.63× faster |
| fromiter | 3 elements | 431.5 | 265.5 | 1.63× faster |
| add | 3 elements | 255.9 | 157.4 | 1.63× faster |
| Array method: all | 1,024 elements | 787.8 | 484.1 | 1.63× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,500.0 | 2,150.0 | 1.63× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,400.0 | 7,000.0 | 1.63× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,580.0 | 970.0 | 1.63× faster |
| Array method: flatten | 1,024 elements | 339.4 | 208.2 | 1.63× faster |
| Output reuse: negative | 512 × 3, float64 | 490.0 | 300.0 | 1.63× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,350.0 | 2,050.0 | 1.63× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 9,400.0 | 5,750.0 | 1.63× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 900.0 | 550.0 | 1.64× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 900.0 | 550.0 | 1.64× faster |
| Array protocol: unpickle | 3 int64 elements | 2,460.8 | 1,503.1 | 1.64× faster |
| greater equal | 1,024 elements | 431.4 | 263.4 | 1.64× faster |
| integer operator.less | 1,024 elements, int64 | 442.6 | 270.1 | 1.64× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 5,900.0 | 3,600.0 | 1.64× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,150.0 | 700.0 | 1.64× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,400.0 | 850.0 | 1.65× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,700.0 | 1.65× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 2,800.0 | 1,700.0 | 1.65× faster |
| Output reuse: concatenate | 8 × 3, float64 | 560.0 | 340.0 | 1.65× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 9,400.0 | 5,700.0 | 1.65× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,800.0 | 2,300.0 | 1.65× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,400.0 | 6,900.0 | 1.65× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 380.0 | 230.0 | 1.65× faster |
| Output reuse: expm1 | 8 × 3, float64 | 380.0 | 230.0 | 1.65× faster |
| rad2deg | 3 elements | 226.5 | 137.0 | 1.65× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,450.0 | 1.66× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,375.0 | 830.0 | 1.66× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,100.0 | 6,700.0 | 1.66× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,100.0 | 6,700.0 | 1.66× faster |
| remainder | 1,024 elements | 4,887.4 | 2,949.5 | 1.66× faster |
| integer operator.equal | 1,024 elements, int64 | 432.6 | 260.9 | 1.66× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,310.0 | 790.0 | 1.66× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,330.0 | 4,420.0 | 1.66× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,400.0 | 2,050.0 | 1.66× faster |
| trunc | 3 elements | 270.5 | 163.0 | 1.66× faster |
| mod | 1,024 elements | 4,903.4 | 2,947.0 | 1.66× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,500.0 | 2,100.0 | 1.67× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,500.0 | 2,100.0 | 1.67× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,500.0 | 2,100.0 | 1.67× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,000.0 | 5,400.0 | 1.67× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,500.0 | 1.67× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,500.0 | 1.67× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,000.0 | 1,200.0 | 1.67× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| Arguments: empty like shape | 8 × 3, float64 | 350.0 | 210.0 | 1.67× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 400.0 | 240.0 | 1.67× faster |
| Output reuse: sign | 8 × 3, float64 | 300.0 | 180.0 | 1.67× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 600.0 | 360.0 | 1.67× faster |
| floor divide | 3 elements | 249.6 | 148.6 | 1.68× faster |
| Output reuse: log10 | 8 × 3, float64 | 420.0 | 250.0 | 1.68× faster |
| fmin.different | 1,024 elements | 412.5 | 245.5 | 1.68× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,700.0 | 2,200.0 | 1.68× faster |
| Arguments: sort descending | 512 × 3, float64 | 6,940.0 | 4,125.0 | 1.68× faster |
| Output reuse: less equal | 512 × 3, float64 | 590.0 | 350.0 | 1.69× faster |
| integer not equal | 1,024 elements, int64 | 440.5 | 261.2 | 1.69× faster |
| expm1 | 1,024 elements | 3,853.0 | 2,284.0 | 1.69× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 1,600.0 | 1.69× faster |
| fabs | 3 elements | 229.5 | 136.0 | 1.69× faster |
| subtract | 3 elements | 254.0 | 150.4 | 1.69× faster |
| operator.xor | 1,024 elements | 493.4 | 291.8 | 1.69× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 650.0 | 1.69× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 650.0 | 1.69× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 650.0 | 1.69× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 650.0 | 1.69× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 650.0 | 1.69× faster |
| Arguments: take clip | 8 × 3, float64 | 830.0 | 490.0 | 1.69× faster |
| integer subtract | 1,024 elements, int64 | 473.7 | 279.6 | 1.69× faster |
| not equal | 1,024 elements | 461.0 | 271.7 | 1.70× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,400.0 | 2,000.0 | 1.70× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,400.0 | 2,000.0 | 1.70× faster |
| Output reuse: less | 512 × 3, float64 | 595.0 | 350.0 | 1.70× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 9,100.0 | 5,350.0 | 1.70× faster |
| array split | 1,024 elements | 4,435.0 | 2,605.0 | 1.70× faster |
| fmax | 3 elements | 266.5 | 156.5 | 1.70× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,100.0 | 7,100.0 | 1.70× faster |
| bitwise xor | 1,024 elements | 491.2 | 288.0 | 1.71× faster |
| Output reuse: rint | 8 × 3, float64 | 290.0 | 170.0 | 1.71× faster |
| Output reuse: isfinite | 8 × 3, float64 | 290.0 | 170.0 | 1.71× faster |
| Output reuse: invert | 8 × 3, int64 | 290.0 | 170.0 | 1.71× faster |
| trunc | 1,024 elements | 420.5 | 246.5 | 1.71× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 11,800.0 | 6,900.0 | 1.71× faster |
| multiply | 3 elements | 256.2 | 149.7 | 1.71× faster |
| integer operator.multiply | 1,024 elements, int64 | 634.9 | 370.6 | 1.71× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,301.5 | 2,509.5 | 1.71× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,600.0 | 2,100.0 | 1.71× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,600.0 | 2,100.0 | 1.71× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,600.0 | 2,100.0 | 1.71× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,200.0 | 700.0 | 1.71× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,200.0 | 700.0 | 1.71× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,200.0 | 700.0 | 1.71× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 2,100.0 | 1.71× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,400.0 | 1,400.0 | 1.71× faster |
| Arguments: empty like shape | 512 × 3, float64 | 360.0 | 210.0 | 1.71× faster |
| Output reuse: equal | 512 × 3, float64 | 600.0 | 350.0 | 1.71× faster |
| Output reuse: greater | 512 × 3, float64 | 600.0 | 350.0 | 1.71× faster |
| Output reuse: greater equal | 512 × 3, float64 | 600.0 | 350.0 | 1.71× faster |
| prod | 1,024 elements | 2,231.5 | 1,297.5 | 1.72× faster |
| bitwise and | 1,024 elements | 494.8 | 287.5 | 1.72× faster |
| signbit | 1,024 elements | 331.5 | 192.5 | 1.72× faster |
| Arguments: argsort descending | 512 × 3, float64 | 7,270.0 | 4,220.0 | 1.72× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 2,070.0 | 1,200.0 | 1.72× faster |
| integer maximum | 1,024 elements, int64 | 424.5 | 245.6 | 1.73× faster |
| integer operator.not equal | 1,024 elements, int64 | 474.3 | 274.3 | 1.73× faster |
| Output reuse: floor divide | 8 × 3, float64 | 520.0 | 300.0 | 1.73× faster |
| isfinite | 1,024 elements | 354.5 | 204.5 | 1.73× faster |
| Output reuse: take | 8 × 3, float64 | 1,110.0 | 640.0 | 1.73× faster |
| Output reuse: expm1 | 512 × 3, float64 | 5,830.0 | 3,360.0 | 1.74× faster |
| Output reuse: abs | 8 × 3, float64 | 295.0 | 170.0 | 1.74× faster |
| Output reuse: ceil | 8 × 3, float64 | 295.0 | 170.0 | 1.74× faster |
| integer operator.subtract | 1,024 elements, int64 | 488.1 | 281.1 | 1.74× faster |
| right shift | 1,024 elements | 554.1 | 317.6 | 1.74× faster |
| copysign | 3 elements | 260.0 | 149.0 | 1.74× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,500.0 | 3,150.0 | 1.75× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 218.0 | 124.7 | 1.75× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,500.0 | 2,000.0 | 1.75× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,600.0 | 1.75× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,600.0 | 1.75× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,600.0 | 1.75× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,050.0 | 600.0 | 1.75× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,050.0 | 600.0 | 1.75× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,050.0 | 600.0 | 1.75× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,100.0 | 1,200.0 | 1.75× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,200.0 | 2,400.0 | 1.75× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 500.0 | 285.1 | 1.75× faster |
| atleast 2d | 1,024 elements | 379.0 | 216.0 | 1.75× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 503.0 | 286.6 | 1.76× faster |
| integer minimum | 1,024 elements, int64 | 421.4 | 239.9 | 1.76× faster |
| logical xor | 3 elements | 245.8 | 139.9 | 1.76× faster |
| integer multiply | 1,024 elements, int64 | 619.6 | 352.6 | 1.76× faster |
| bitwise or | 1,024 elements | 512.8 | 291.4 | 1.76× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 16,280.0 | 9,250.0 | 1.76× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,100.0 | 6,300.0 | 1.76× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,700.0 | 2,100.0 | 1.76× faster |
| Output reuse: cos | 8 × 3, float64 | 370.0 | 210.0 | 1.76× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 502.6 | 285.1 | 1.76× faster |
| Output reuse: negative | 8 × 3, float64 | 300.0 | 170.0 | 1.76× faster |
| Output reuse: positive | 8 × 3, float64 | 300.0 | 170.0 | 1.76× faster |
| Output reuse: sqrt | 8 × 3, float64 | 300.0 | 170.0 | 1.76× faster |
| Output reuse: floor | 8 × 3, float64 | 300.0 | 170.0 | 1.76× faster |
| Output reuse: isnan | 8 × 3, float64 | 300.0 | 170.0 | 1.76× faster |
| Output reuse: isinf | 8 × 3, float64 | 300.0 | 170.0 | 1.76× faster |
| Output reuse: signbit | 8 × 3, float64 | 300.0 | 170.0 | 1.76× faster |
| logical or | 1,024 elements | 745.6 | 422.5 | 1.76× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,500.0 | 6,500.0 | 1.77× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 1,300.0 | 1.77× faster |
| square | 3 elements | 257.5 | 145.5 | 1.77× faster |
| fmin | 3 elements | 267.5 | 151.0 | 1.77× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 390.0 | 220.0 | 1.77× faster |
| sin out | 8 elements | 320.0 | 180.0 | 1.78× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,400.0 | 1,350.0 | 1.78× faster |
| rint | 1,024 elements | 378.0 | 212.5 | 1.78× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,600.0 | 6,500.0 | 1.78× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 500.0 | 280.1 | 1.79× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,400.0 | 1.79× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,400.0 | 1.79× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,400.0 | 1.79× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,400.0 | 1.79× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 590.0 | 330.0 | 1.79× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 9,500.0 | 5,300.0 | 1.79× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 9,500.0 | 5,300.0 | 1.79× faster |
| frombuffer | 3 elements | 220.5 | 123.0 | 1.79× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,200.0 | 2,900.0 | 1.79× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,300.0 | 6,300.0 | 1.79× faster |
| frombuffer | 1,024 elements | 221.0 | 123.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 900.0 | 500.0 | 1.80× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,700.0 | 1,500.0 | 1.80× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 500.0 | 1.80× faster |
| in-place floor divide | 3 elements | 900.0 | 500.0 | 1.80× faster |
| 3D vector subtraction | pre-existing rows | 268.6 | 149.2 | 1.80× faster |
| operator.right shift | 1,024 elements | 579.5 | 320.9 | 1.81× faster |
| atleast 2d | 3 elements | 385.0 | 213.0 | 1.81× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,350.0 | 1,300.0 | 1.81× faster |
| floor | 1,024 elements | 369.0 | 204.1 | 1.81× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,800.0 | 2,100.0 | 1.81× faster |
| Output reuse: sin | 8 × 3, float64 | 380.0 | 210.0 | 1.81× faster |
| Output reuse: tan | 8 × 3, float64 | 380.0 | 210.0 | 1.81× faster |
| 2D vector subtraction | pre-existing rows | 270.7 | 149.5 | 1.81× faster |
| 2D vector addition | pre-existing rows | 286.0 | 157.8 | 1.81× faster |
| sqrt out | 8 elements | 290.0 | 160.0 | 1.81× faster |
| Output reuse: power | 8 × 3, float64 | 580.0 | 320.0 | 1.81× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,000.0 | 2,200.0 | 1.82× faster |
| diagonal | 1 × 3 | 543.0 | 298.5 | 1.82× faster |
| Arguments: take wrap | 8 × 3, float64 | 855.0 | 470.0 | 1.82× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,650.0 | 5,300.0 | 1.82× faster |
| Output reuse: remainder | 8 × 3, float64 | 510.0 | 280.0 | 1.82× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 510.0 | 280.0 | 1.82× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,100.0 | 1,700.0 | 1.82× faster |
| Output reuse: fabs | 8 × 3, float64 | 310.0 | 170.0 | 1.82× faster |
| ceil | 1,024 elements | 371.7 | 203.7 | 1.82× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,200.0 | 2,300.0 | 1.83× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,700.0 | 5,300.0 | 1.83× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,300.0 | 1,800.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| in-place bitwise and | 1,024 elements | 1,100.0 | 600.0 | 1.83× faster |
| in-place bitwise or | 1,024 elements | 1,100.0 | 600.0 | 1.83× faster |
| in-place bitwise xor | 1,024 elements | 1,100.0 | 600.0 | 1.83× faster |
| Output reuse: sinh | 8 × 3, float64 | 440.0 | 240.0 | 1.83× faster |
| Output reuse: vecdot | 8 × 3, float64 | 550.0 | 300.0 | 1.83× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,500.0 | 1,900.0 | 1.84× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,500.0 | 1,900.0 | 1.84× faster |
| ndim | 1,024 elements | 159.5 | 86.5 | 1.84× faster |
| true divide | 3 elements | 248.2 | 134.6 | 1.84× faster |
| unique: return counts | 512 elements | 7,195.0 | 3,900.0 | 1.84× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,200.0 | 650.0 | 1.85× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,200.0 | 650.0 | 1.85× faster |
| square | 1,024 elements | 404.5 | 219.0 | 1.85× faster |
| empty like | 3 elements | 204.5 | 110.5 | 1.85× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,000.0 | 2,700.0 | 1.85× faster |
| logical and | 1,024 elements | 788.1 | 425.5 | 1.85× faster |
| integer power | 1,024 elements, int64 | 1,495.1 | 806.3 | 1.85× faster |
| rint | 3 elements | 230.0 | 124.0 | 1.85× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 28,265.0 | 15,229.9 | 1.86× faster |
| split | 1,024 elements | 4,924.5 | 2,653.0 | 1.86× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,200.0 | 2,800.0 | 1.86× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,400.0 | 1.86× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,400.0 | 1.86× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,300.0 | 700.0 | 1.86× faster |
| Output reuse: arccos | 8 × 3, float64 | 390.0 | 210.0 | 1.86× faster |
| Output reuse: not equal | 512 × 3, float64 | 650.0 | 350.0 | 1.86× faster |
| divide | 3 elements | 248.4 | 133.4 | 1.86× faster |
| diagonal | 32 × 32 | 550.5 | 295.5 | 1.86× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,100.0 | 2,200.0 | 1.86× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,100.0 | 2,200.0 | 1.86× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,050.0 | 1,100.0 | 1.86× faster |
| Output reuse: logical and | 512 × 3, float64 | 1,810.0 | 970.0 | 1.87× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,500.0 | 1.87× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,500.0 | 1.87× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,500.0 | 1.87× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,500.0 | 1.87× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 750.0 | 1.87× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 2,800.0 | 1,500.0 | 1.87× faster |
| expm1 | 3 elements | 246.5 | 132.0 | 1.87× faster |
| operator.divmod | 3 elements | 568.8 | 304.5 | 1.87× faster |
| Output reuse: fmin | 512 × 3, float64 | 860.0 | 460.0 | 1.87× faster |
| Arguments: tobytes order | 8 × 3, float64 | 290.0 | 155.0 | 1.87× faster |
| log10 | 3 elements | 243.5 | 130.0 | 1.87× faster |
| random.uniform | 1,024 elements | 5,101.5 | 2,723.5 | 1.87× faster |
| Output reuse: tan | 512 × 3, float64 | 5,800.0 | 3,095.0 | 1.87× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,600.0 | 1.88× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,250.0 | 1,200.0 | 1.88× faster |
| logical and | 3 elements | 245.2 | 130.7 | 1.88× faster |
| ndim | 3 elements | 160.5 | 85.5 | 1.88× faster |
| Output reuse: exp | 512 × 3, float64 | 4,610.0 | 2,455.0 | 1.88× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 940.0 | 500.0 | 1.88× faster |
| arcsin | 3 elements | 245.5 | 130.5 | 1.88× faster |
| integer divmod | 3 elements, int64 | 540.8 | 287.3 | 1.88× faster |
| 2D vector component-wise multiplication | pre-existing rows | 282.1 | 149.8 | 1.88× faster |
| integer true divide | 1,024 elements, int64 | 1,197.0 | 634.5 | 1.89× faster |
| integer divide | 1,024 elements, int64 | 1,198.3 | 635.0 | 1.89× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,700.0 | 900.0 | 1.89× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,700.0 | 900.0 | 1.89× faster |
| Output reuse: fmax | 512 × 3, float64 | 870.0 | 460.0 | 1.89× faster |
| exp | 3 elements | 244.0 | 129.0 | 1.89× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,600.0 | 5,600.0 | 1.89× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,300.0 | 2,800.0 | 1.89× faster |
| 3D vector addition | pre-existing rows | 281.8 | 148.5 | 1.90× faster |
| sinh | 3 elements | 252.5 | 133.0 | 1.90× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 28,879.9 | 15,189.9 | 1.90× faster |
| logical or | 3 elements | 244.7 | 128.7 | 1.90× faster |
| log | 3 elements | 245.5 | 129.0 | 1.90× faster |
| log2 | 3 elements | 245.5 | 129.0 | 1.90× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 590.0 | 310.0 | 1.90× faster |
| array split | 3 elements | 3,808.5 | 2,000.5 | 1.90× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,220.0 | 640.0 | 1.91× faster |
| arctan | 3 elements | 244.0 | 128.0 | 1.91× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,100.0 | 1.91× faster |
| 3D vector component-wise multiplication | pre-existing rows | 286.7 | 150.1 | 1.91× faster |
| bincount | 1,024 elements | 1,326.0 | 693.5 | 1.91× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 12,050.0 | 6,300.0 | 1.91× faster |
| operator.left shift | 1,024 elements | 573.7 | 299.8 | 1.91× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,100.0 | 5,800.0 | 1.91× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,150.0 | 600.0 | 1.92× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,150.0 | 600.0 | 1.92× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 460.0 | 240.0 | 1.92× faster |
| logical not | 1,024 elements | 698.1 | 364.0 | 1.92× faster |
| where(condition): 1d | 512 elements | 1,190.0 | 620.0 | 1.92× faster |
| unique with inverse indices | 512 elements, float64, reversed | 12,100.0 | 6,300.0 | 1.92× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,300.0 | 5,350.0 | 1.93× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,200.0 | 2,700.0 | 1.93× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,400.0 | 5,400.0 | 1.93× faster |
| log1p | 3 elements | 248.5 | 129.0 | 1.93× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,600.0 | 5,500.0 | 1.93× faster |
| integer operator.negative | 1,024 elements, int64 | 379.8 | 197.0 | 1.93× faster |
| arange | 3 elements | 279.6 | 145.0 | 1.93× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,800.0 | 5,600.0 | 1.93× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,400.0 | 1.93× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,400.0 | 1.93× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 1,400.0 | 1.93× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,350.0 | 700.0 | 1.93× faster |
| Arguments: astype dtype | 8 × 3, float64 | 270.0 | 140.0 | 1.93× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,100.0 | 5,750.0 | 1.93× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,500.0 | 1.93× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,500.0 | 1.93× faster |
| Output reuse: log10 | 512 × 3, float64 | 7,580.0 | 3,920.0 | 1.93× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,224.5 | 632.7 | 1.94× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,550.0 | 1.94× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 1,600.0 | 1.94× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 9,300.0 | 4,800.0 | 1.94× faster |
| integer pow | 1,024 elements, int64 | 1,494.0 | 770.6 | 1.94× faster |
| interp.periodic | 1,024 elements | 24,732.0 | 12,734.5 | 1.94× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,600.0 | 1,850.0 | 1.95× faster |
| Output reuse: cos | 512 × 3, float64 | 5,510.0 | 2,830.1 | 1.95× faster |
| fmin.different | 3 elements | 238.5 | 122.5 | 1.95× faster |
| hypot | 3 elements | 243.7 | 125.1 | 1.95× faster |
| 3D vector component-wise division | pre-existing rows | 257.8 | 132.3 | 1.95× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,900.0 | 2,000.0 | 1.95× faster |
| Output reuse: left shift | 512 × 3, int64 | 780.0 | 400.0 | 1.95× faster |
| squeeze | 1 × 16 × 64 | 235.0 | 120.5 | 1.95× faster |
| integer mod | 3 elements, int64 | 239.7 | 122.9 | 1.95× faster |
| integer less equal | 3 elements, int64 | 244.5 | 125.1 | 1.95× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 860.0 | 440.0 | 1.95× faster |
| Array method: max | 1,024 elements | 449.8 | 230.1 | 1.95× faster |
| integer operator.power | 1,024 elements, int64 | 1,509.9 | 771.6 | 1.96× faster |
| less | 3 elements | 262.4 | 134.0 | 1.96× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,550.0 | 1,300.0 | 1.96× faster |
| Output reuse: left shift | 8 × 3, int64 | 510.0 | 260.0 | 1.96× faster |
| absolute | 1,024 elements | 386.4 | 196.8 | 1.96× faster |
| normalize | 1,024 elements | 1,826.0 | 929.1 | 1.97× faster |
| Output reuse: invert | 512 × 3, int64 | 570.0 | 290.0 | 1.97× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,150.0 | 1,600.0 | 1.97× faster |
| arcsinh | 3 elements | 254.0 | 129.0 | 1.97× faster |
| Output reuse: sin | 512 × 3, float64 | 5,850.0 | 2,970.0 | 1.97× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,350.0 | 1,700.0 | 1.97× faster |
| Array protocol: pickle | 3 int64 elements | 3,849.6 | 1,953.0 | 1.97× faster |
| maximum | 3 elements | 244.8 | 123.9 | 1.98× faster |
| 2D vector component-wise division | pre-existing rows | 258.3 | 130.7 | 1.98× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 870.0 | 440.0 | 1.98× faster |
| abs | 1,024 elements | 370.7 | 187.3 | 1.98× faster |
| linalg.norm | 1,024 elements | 1,189.3 | 600.8 | 1.98× faster |
| ceil | 3 elements | 216.4 | 109.2 | 1.98× faster |
| integer floor divide | 3 elements, int64 | 240.0 | 121.0 | 1.98× faster |
| Output reuse: clip | 512 × 3, float64 | 1,910.0 | 960.0 | 1.99× faster |
| column stack | 1,024 elements | 1,678.5 | 842.5 | 1.99× faster |
| integer power | 3 elements, int64 | 239.6 | 120.1 | 2.00× faster |
| negative | 1,024 elements | 394.2 | 197.4 | 2.00× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 30,409.9 | 15,220.0 | 2.00× faster |
| bitwise or | 3 elements | 251.8 | 126.0 | 2.00× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,200.0 | 600.0 | 2.00× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,400.0 | 2,200.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,200.0 | 1,600.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,200.0 | 1,600.0 | 2.00× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,400.0 | 700.0 | 2.00× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,600.0 | 2,800.0 | 2.00× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,400.0 | 1,700.0 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,000.0 | 500.0 | 2.00× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,200.0 | 1,600.0 | 2.00× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 3,200.0 | 1,600.0 | 2.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 600.0 | 2.00× faster |
| integer remainder | 3 elements, int64 | 245.8 | 122.9 | 2.00× faster |
| in-place bitwise and | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise or | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise xor | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place left shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place right shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| Output reuse: right shift | 8 × 3, int64 | 520.0 | 260.0 | 2.00× faster |
| integer pow | 3 elements, int64 | 239.1 | 119.5 | 2.00× faster |
| minimum | 3 elements | 244.9 | 122.3 | 2.00× faster |
| integer greater | 3 elements, int64 | 243.7 | 121.3 | 2.01× faster |
| integer negative | 1,024 elements, int64 | 379.2 | 188.6 | 2.01× faster |
| less equal | 3 elements | 258.3 | 127.8 | 2.02× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 9,500.0 | 4,700.0 | 2.02× faster |
| signbit | 3 elements | 235.5 | 116.5 | 2.02× faster |
| bitwise xor | 3 elements | 240.0 | 118.7 | 2.02× faster |
| Array method: astype | 3 elements | 233.3 | 115.3 | 2.02× faster |
| Output reuse: right shift | 512 × 3, int64 | 790.0 | 390.0 | 2.03× faster |
| integer operator.add | 1,024 elements, int64 | 501.2 | 247.4 | 2.03× faster |
| integer equal | 3 elements, int64 | 242.7 | 119.8 | 2.03× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,150.0 | 5,500.0 | 2.03× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,650.0 | 1,800.0 | 2.03× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 650.0 | 320.0 | 2.03× faster |
| arctan2 | 3 elements | 272.2 | 133.9 | 2.03× faster |
| bitwise and | 3 elements | 243.7 | 119.8 | 2.03× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,900.0 | 2,900.0 | 2.03× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,850.0 | 1,400.0 | 2.04× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 5,449.5 | 2.04× faster |
| integer less | 3 elements, int64 | 244.7 | 120.1 | 2.04× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,300.0 | 2,600.0 | 2.04× faster |
| floor | 3 elements | 223.5 | 109.6 | 2.04× faster |
| equal | 3 elements | 259.8 | 127.4 | 2.04× faster |
| not equal | 3 elements | 247.8 | 121.3 | 2.04× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 31,049.9 | 15,170.0 | 2.05× faster |
| Output reuse: add | 8 × 3, float64 | 430.0 | 210.0 | 2.05× faster |
| Output reuse: divide | 8 × 3, float64 | 430.0 | 210.0 | 2.05× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,335.0 | 1,140.0 | 2.05× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,900.0 | 1,900.0 | 2.05× faster |
| copy | 1,024 elements | 482.5 | 234.5 | 2.06× faster |
| Array method: min | 1,024 elements | 479.8 | 232.8 | 2.06× faster |
| split | 3 elements | 4,389.5 | 2,129.5 | 2.06× faster |
| sin | 3 elements | 225.2 | 109.2 | 2.06× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 1,500.0 | 2.07× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 386.5 | 187.0 | 2.07× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,200.0 | 5,900.0 | 2.07× faster |
| greater equal | 3 elements | 259.2 | 125.2 | 2.07× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,400.0 | 2.07× faster |
| isfinite | 3 elements | 241.5 | 116.5 | 2.07× faster |
| copy | 3 elements | 315.5 | 152.0 | 2.08× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,250.0 | 5,900.0 | 2.08× faster |
| integer not equal | 3 elements, int64 | 247.7 | 119.3 | 2.08× faster |
| empty like | 1,024 elements | 230.5 | 111.0 | 2.08× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,300.0 | 2.08× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,060.0 | 510.0 | 2.08× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,500.0 | 1,200.0 | 2.08× faster |
| Output reuse: hypot | 8 × 3, float64 | 500.0 | 240.0 | 2.08× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,700.0 | 2,250.0 | 2.09× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 11,700.0 | 5,600.0 | 2.09× faster |
| isinf | 3 elements | 243.5 | 116.5 | 2.09× faster |
| integer add | 1,024 elements, int64 | 495.2 | 236.9 | 2.09× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,300.0 | 1,100.0 | 2.09× faster |
| isnan | 3 elements | 246.0 | 117.5 | 2.09× faster |
| Output reuse: multiply | 8 × 3, float64 | 440.0 | 210.0 | 2.10× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,050.0 | 500.0 | 2.10× faster |
| log10 | 1,024 elements | 5,859.5 | 2,787.0 | 2.10× faster |
| cos | 3 elements | 218.0 | 103.6 | 2.10× faster |
| integer add | 3 elements, int64 | 252.8 | 120.1 | 2.10× faster |
| left shift | 3 elements | 256.0 | 121.5 | 2.11× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,950.0 | 1,400.0 | 2.11× faster |
| in-place floor divide | 1,024 elements | 1,900.0 | 900.0 | 2.11× faster |
| right shift | 3 elements | 254.4 | 120.4 | 2.11× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 2,750.0 | 1,300.0 | 2.12× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,600.0 | 1,700.0 | 2.12× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,600.0 | 1,700.0 | 2.12× faster |
| greater | 3 elements | 255.2 | 120.4 | 2.12× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,550.0 | 730.0 | 2.12× faster |
| integer subtract | 3 elements, int64 | 240.1 | 113.0 | 2.12× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,899.5 | 5,600.0 | 2.12× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,900.0 | 5,600.0 | 2.12× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,400.0 | 1,600.0 | 2.12× faster |
| tan | 3 elements | 229.7 | 107.9 | 2.13× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,200.0 | 1,500.0 | 2.13× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,200.0 | 1,500.0 | 2.13× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,200.0 | 1,500.0 | 2.13× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,700.0 | 2,200.0 | 2.14× faster |
| integer multiply | 3 elements, int64 | 242.2 | 113.2 | 2.14× faster |
| integer greater equal | 3 elements, int64 | 254.5 | 118.8 | 2.14× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,400.0 | 2.14× faster |
| bitwise invert | 3 elements | 214.6 | 99.9 | 2.15× faster |
| Output reuse: subtract | 8 × 3, float64 | 430.0 | 200.0 | 2.15× faster |
| Output reuse: take | 512 × 3, float64 | 2,110.0 | 980.0 | 2.15× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,400.0 | 650.0 | 2.15× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 410.0 | 190.0 | 2.16× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 12,550.0 | 5,800.0 | 2.16× faster |
| invert | 3 elements | 214.2 | 98.9 | 2.17× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,300.0 | 600.0 | 2.17× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,300.0 | 600.0 | 2.17× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,300.0 | 600.0 | 2.17× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,600.0 | 1,200.0 | 2.17× faster |
| tan | 1,024 elements | 4,432.5 | 2,044.3 | 2.17× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,150.0 | 530.0 | 2.17× faster |
| integer operator.bitwise and | 3 elements, int64 | 271.4 | 124.9 | 2.17× faster |
| integer minimum | 3 elements, int64 | 252.0 | 115.9 | 2.17× faster |
| isscalar | 1,024 elements | 536.0 | 246.5 | 2.17× faster |
| Output reuse: minimum | 8 × 3, float64 | 435.0 | 200.0 | 2.17× faster |
| integer positive | 3 elements, int64 | 215.4 | 98.5 | 2.19× faster |
| integer operator.power | 3 elements, int64 | 261.1 | 118.7 | 2.20× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,100.0 | 500.0 | 2.20× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,400.0 | 2,000.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| in-place left shift | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| in-place right shift | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| Output reuse: maximum | 8 × 3, float64 | 440.0 | 200.0 | 2.20× faster |
| size | 1,024 elements | 198.0 | 90.0 | 2.20× faster |
| integer negative | 3 elements, int64 | 229.6 | 104.3 | 2.20× faster |
| isscalar | 3 elements | 549.5 | 249.5 | 2.20× faster |
| integer operator.greater equal | 3 elements, int64 | 265.9 | 120.7 | 2.20× faster |
| logical not | 3 elements | 221.1 | 100.3 | 2.20× faster |
| operator.floordiv | 3 elements | 263.0 | 119.2 | 2.21× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,650.0 | 1,650.0 | 2.21× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,100.0 | 1,400.0 | 2.21× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 410.0 | 185.0 | 2.22× faster |
| size | 3 elements | 198.5 | 89.5 | 2.22× faster |
| integer absolute | 3 elements, int64 | 213.3 | 96.0 | 2.22× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,000.0 | 450.0 | 2.22× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,000.0 | 450.0 | 2.22× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,000.0 | 450.0 | 2.22× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,900.0 | 4,450.0 | 2.22× faster |
| integer abs | 3 elements, int64 | 224.8 | 100.8 | 2.23× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 1,300.0 | 2.23× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,900.0 | 1,300.0 | 2.23× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,900.0 | 1,300.0 | 2.23× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 11,600.0 | 5,199.5 | 2.23× faster |
| bitwise not | 3 elements | 225.4 | 101.0 | 2.23× faster |
| positive | 3 elements | 227.9 | 102.0 | 2.23× faster |
| integer operator.bitwise or | 3 elements, int64 | 267.8 | 119.7 | 2.24× faster |
| sign | 3 elements | 220.4 | 98.4 | 2.24× faster |
| operator.left shift | 3 elements | 282.0 | 125.9 | 2.24× faster |
| arccos | 3 elements | 231.4 | 103.2 | 2.24× faster |
| copysign | 1,024 elements | 704.5 | 314.0 | 2.24× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,550.0 | 690.0 | 2.25× faster |
| integer operator.less | 3 elements, int64 | 268.5 | 119.5 | 2.25× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,500.0 | 2,000.0 | 2.25× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,250.0 | 1,000.0 | 2.25× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| Output reuse: fmin | 8 × 3, float64 | 450.0 | 200.0 | 2.25× faster |
| operator.right shift | 3 elements | 265.0 | 117.5 | 2.26× faster |
| integer operator.add | 3 elements, int64 | 265.3 | 117.5 | 2.26× faster |
| take | 1,024 elements | 1,782.5 | 789.0 | 2.26× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 8,250.0 | 3,650.0 | 2.26× faster |
| integer operator.not equal | 3 elements, int64 | 270.0 | 119.2 | 2.27× faster |
| integer operator.less equal | 3 elements, int64 | 271.5 | 119.8 | 2.27× faster |
| negative | 3 elements | 225.9 | 99.6 | 2.27× faster |
| operator.xor | 3 elements | 265.5 | 117.0 | 2.27× faster |
| integer operator.equal | 3 elements, int64 | 284.7 | 125.4 | 2.27× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,000.0 | 4,400.0 | 2.27× faster |
| invert | 1,024 elements | 449.2 | 197.6 | 2.27× faster |
| column stack | 3 elements | 1,139.5 | 501.0 | 2.27× faster |
| integer operator.remainder | 3 elements, int64 | 274.8 | 120.7 | 2.28× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,300.0 | 5,400.0 | 2.28× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,400.0 | 2.29× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,400.0 | 2.29× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,400.0 | 2.29× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,400.0 | 2.29× faster |
| integer positive | 1,024 elements, int64 | 438.3 | 191.4 | 2.29× faster |
| unravel index | 3 elements | 515.5 | 225.0 | 2.29× faster |
| integer operator.invert | 1,024 elements, int64 | 446.3 | 194.5 | 2.29× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,400.0 | 5,400.0 | 2.30× faster |
| Output reuse: copysign | 8 × 3, float64 | 425.0 | 185.0 | 2.30× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,150.0 | 500.0 | 2.30× faster |
| vstack | 1,024 elements | 1,634.0 | 708.5 | 2.31× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,000.0 | 5,200.0 | 2.31× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,000.0 | 1,300.0 | 2.31× faster |
| Output reuse: fmax | 8 × 3, float64 | 450.0 | 195.0 | 2.31× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,700.0 | 4,200.0 | 2.31× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,780.0 | 1,200.0 | 2.32× faster |
| sqrt | 3 elements | 217.9 | 94.0 | 2.32× faster |
| integer operator.greater | 3 elements, int64 | 276.1 | 119.0 | 2.32× faster |
| integer maximum | 3 elements, int64 | 254.9 | 109.6 | 2.33× faster |
| absolute | 3 elements | 220.1 | 94.6 | 2.33× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,100.0 | 5,200.0 | 2.33× faster |
| Output reuse: round | 8 × 3, float64 | 745.0 | 320.0 | 2.33× faster |
| integer operator.multiply | 3 elements, int64 | 264.4 | 113.4 | 2.33× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,100.0 | 900.0 | 2.33× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,600.0 | 4,100.0 | 2.34× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,400.0 | 2.36× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,400.0 | 2.36× faster |
| sin | 1,024 elements | 4,208.7 | 1,783.7 | 2.36× faster |
| abs | 3 elements | 232.7 | 98.5 | 2.36× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,040.0 | 440.0 | 2.36× faster |
| bitwise invert | 1,024 elements | 468.3 | 197.8 | 2.37× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,800.0 | 1,600.0 | 2.38× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,675.0 | 3,220.0 | 2.38× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,100.0 | 1,300.0 | 2.38× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,040.0 | 855.0 | 2.39× faster |
| Output reuse: stack | 512 × 3, float64 | 4,990.0 | 2,090.1 | 2.39× faster |
| integer absolute | 1,024 elements, int64 | 442.8 | 185.4 | 2.39× faster |
| searchsorted | 1,024 elements | 9,151.0 | 3,831.5 | 2.39× faster |
| integer operator.positive | 3 elements, int64 | 245.2 | 102.5 | 2.39× faster |
| unravel index | 1,024 elements | 1,786.0 | 745.5 | 2.40× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 11,500.0 | 4,800.0 | 2.40× faster |
| integer operator.invert | 3 elements, int64 | 233.7 | 97.5 | 2.40× faster |
| result type | 3 elements | 166.3 | 69.3 | 2.40× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D vector absolute value | pre-existing rows | 225.4 | 93.7 | 2.41× faster |
| Arguments: std correction | 512 × 3, float64 | 17,070.0 | 7,085.0 | 2.41× faster |
| integer operator.positive | 1,024 elements, int64 | 478.1 | 197.9 | 2.42× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 1,200.0 | 2.42× faster |
| result type | 1,024 elements | 167.0 | 69.1 | 2.42× faster |
| arcsinh | 1,024 elements | 6,937.0 | 2,867.0 | 2.42× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 460.0 | 190.0 | 2.42× faster |
| Arguments: tobytes order | 512 × 3, float64 | 800.0 | 330.0 | 2.42× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 9,700.0 | 4,000.0 | 2.43× faster |
| integer operator.negative | 3 elements, int64 | 236.0 | 97.3 | 2.43× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,140.0 | 470.0 | 2.43× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,400.0 | 2.43× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,400.0 | 2.43× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 1,700.0 | 700.0 | 2.43× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 9,500.0 | 3,900.0 | 2.44× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 13,400.0 | 5,500.0 | 2.44× faster |
| 3D vector absolute value | pre-existing rows | 231.0 | 94.8 | 2.44× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,900.0 | 1,600.0 | 2.44× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,900.0 | 1,600.0 | 2.44× faster |
| Array method: min | 3 elements | 355.4 | 145.4 | 2.44× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,200.0 | 900.0 | 2.44× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,200.0 | 900.0 | 2.44× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,100.0 | 450.0 | 2.44× faster |
| Output reuse: less | 8 × 3, float64 | 440.0 | 180.0 | 2.44× faster |
| Output reuse: less equal | 8 × 3, float64 | 440.0 | 180.0 | 2.44× faster |
| Output reuse: greater | 8 × 3, float64 | 440.0 | 180.0 | 2.44× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,900.0 | 2,000.0 | 2.45× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 1,100.0 | 2.45× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,550.0 | 630.0 | 2.46× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,200.0 | 1,300.0 | 2.46× faster |
| nonzero | 3 elements | 430.0 | 174.5 | 2.46× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,700.0 | 1,500.0 | 2.47× faster |
| integer operator.subtract | 3 elements, int64 | 279.0 | 113.1 | 2.47× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,100.0 | 850.0 | 2.47× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,260.0 | 510.0 | 2.47× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 13,600.0 | 5,500.0 | 2.47× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,700.0 | 1,900.0 | 2.47× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 470.0 | 190.0 | 2.47× faster |
| Array method: prod | 3 elements | 454.0 | 183.5 | 2.47× faster |
| vstack | 3 elements | 1,257.5 | 507.5 | 2.48× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,400.0 | 5,000.0 | 2.48× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,450.0 | 2.48× faster |
| integer operator.absolute | 1,024 elements, int64 | 458.9 | 184.4 | 2.49× faster |
| around.decimals | 3 elements | 1,561.0 | 626.5 | 2.49× faster |
| 2D vector unary plus | pre-existing rows | 244.8 | 98.2 | 2.49× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 4,000.0 | 1,600.0 | 2.50× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,250.0 | 900.0 | 2.50× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,400.0 | 2.50× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,400.0 | 2.50× faster |
| Output reuse: equal | 8 × 3, float64 | 450.0 | 180.0 | 2.50× faster |
| Output reuse: not equal | 8 × 3, float64 | 450.0 | 180.0 | 2.50× faster |
| bitwise not | 1,024 elements | 471.3 | 187.9 | 2.51× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,540.0 | 1,410.0 | 2.51× faster |
| repeat | 1,024 elements | 1,902.0 | 757.5 | 2.51× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,080.0 | 430.0 | 2.51× faster |
| integer abs | 1,024 elements, int64 | 467.8 | 186.2 | 2.51× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,475.0 | 985.0 | 2.51× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,900.0 | 1,549.5 | 2.52× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,400.0 | 950.0 | 2.53× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 10,540.0 | 4,170.0 | 2.53× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,400.0 | 4,900.0 | 2.53× faster |
| 3D vector unary plus | pre-existing rows | 249.4 | 98.3 | 2.54× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,150.0 | 4,000.0 | 2.54× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,300.0 | 1,300.0 | 2.54× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,300.0 | 1,300.0 | 2.54× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,300.0 | 1,300.0 | 2.54× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,550.0 | 1,395.0 | 2.54× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,200.0 | 4,000.0 | 2.55× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 740.0 | 290.0 | 2.55× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,700.0 | 3,800.0 | 2.55× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,700.0 | 3,800.0 | 2.55× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,600.0 | 1,800.0 | 2.56× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,300.0 | 900.0 | 2.56× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 900.0 | 2.56× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 900.0 | 2.56× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,100.0 | 430.0 | 2.56× faster |
| where(condition): 2d | 512 × 2 | 4,125.0 | 1,610.0 | 2.56× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,950.0 | 760.0 | 2.57× faster |
| array equiv | 1,024 elements | 1,300.0 | 506.5 | 2.57× faster |
| cos | 1,024 elements | 4,432.6 | 1,726.9 | 2.57× faster |
| Array method: max | 3 elements | 376.7 | 146.6 | 2.57× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 700.0 | 2.57× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,800.0 | 700.0 | 2.57× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,800.0 | 700.0 | 2.57× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,400.0 | 2.57× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,100.0 | 4,700.0 | 2.57× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,190.0 | 460.0 | 2.59× faster |
| diag | 32 elements | 1,013.0 | 391.5 | 2.59× faster |
| Output reuse: greater equal | 8 × 3, float64 | 440.0 | 170.0 | 2.59× faster |
| bool | scalar 1,024 | 184.0 | 71.0 | 2.59× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,660.1 | 640.0 | 2.59× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,600.0 | 1,000.0 | 2.60× faster |
| bool | scalar 3 | 185.0 | 71.0 | 2.61× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,250.0 | 4,700.0 | 2.61× faster |
| integer operator.absolute | 3 elements, int64 | 249.6 | 95.6 | 2.61× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,200.0 | 3,900.0 | 2.62× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,200.0 | 3,900.0 | 2.62× faster |
| reshape | 1,024 elements | 531.5 | 202.5 | 2.62× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 8,400.0 | 3,200.0 | 2.62× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 800.0 | 2.62× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,100.0 | 800.0 | 2.62× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 800.0 | 2.62× faster |
| round.decimals | 3 elements | 1,628.0 | 620.0 | 2.63× faster |
| shape | 1,024 elements | 184.0 | 70.0 | 2.63× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 3,950.0 | 1,500.0 | 2.63× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 1,100.0 | 2.64× faster |
| full | 1,024 elements | 738.5 | 279.5 | 2.64× faster |
| diag | 3 elements | 766.5 | 290.0 | 2.64× faster |
| variable-count repeat | 512 elements, float64, reversed | 10,600.0 | 4,000.0 | 2.65× faster |
| variable-count repeat | 512 elements, int64, reversed | 10,600.0 | 4,000.0 | 2.65× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,100.0 | 2,300.0 | 2.65× faster |
| shape | 3 elements | 186.5 | 70.0 | 2.66× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,120.0 | 420.0 | 2.67× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,095.0 | 410.0 | 2.67× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 10,700.0 | 4,000.0 | 2.68× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 3,910.0 | 1,460.0 | 2.68× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,225.0 | 830.0 | 2.68× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,850.0 | 690.0 | 2.68× faster |
| stack | 1,024 elements | 1,742.0 | 649.2 | 2.68× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 10,500.0 | 3,900.0 | 2.69× faster |
| Arguments: index range | 512 × 3, float64 | 17,070.0 | 6,340.0 | 2.69× faster |
| eye | 32 × 32 | 997.0 | 369.5 | 2.70× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,700.0 | 1,000.0 | 2.70× faster |
| Output reuse: positive | 512 × 3, float64 | 810.0 | 300.0 | 2.70× faster |
| ones | 1,024 elements | 777.6 | 287.4 | 2.71× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,299.9 | 850.0 | 2.71× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,300.0 | 850.0 | 2.71× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| Output reuse: sinh | 512 × 3, float64 | 9,750.0 | 3,590.0 | 2.72× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 699.5 | 2.72× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 699.5 | 2.72× faster |
| eye | 2 × 2 | 744.5 | 272.5 | 2.73× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,300.0 | 4,500.0 | 2.73× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 10,700.0 | 3,900.0 | 2.74× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 305.0 | 111.0 | 2.75× faster |
| outer | 1,024 elements | 6,410.5 | 2,327.5 | 2.75× faster |
| Arguments: unique equal nan | 512 elements | 7,345.0 | 2,660.0 | 2.76× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 10,500.0 | 3,800.0 | 2.76× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,699.5 | 1,700.0 | 2.76× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,700.0 | 1,700.0 | 2.76× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,500.0 | 5,600.0 | 2.77× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,100.0 | 2,200.0 | 2.77× faster |
| array equal | 1,024 elements | 1,145.0 | 411.5 | 2.78× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,950.0 | 700.0 | 2.79× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,950.0 | 700.0 | 2.79× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,950.0 | 700.0 | 2.79× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,320.0 | 830.0 | 2.80× faster |
| array equiv | 3 elements | 1,033.5 | 369.5 | 2.80× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,930.0 | 690.0 | 2.80× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D vector negation | pre-existing rows | 257.9 | 91.9 | 2.81× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 14,800.0 | 5,200.0 | 2.85× faster |
| Output reuse: stack | 8 × 3, float64 | 1,680.0 | 590.0 | 2.85× faster |
| full like | 1,024 elements | 859.0 | 301.5 | 2.85× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,550.0 | 4,400.0 | 2.85× faster |
| Array method: any | 3 elements | 744.0 | 260.5 | 2.86× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,000.0 | 1,400.0 | 2.86× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,000.0 | 1,400.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| all | 1,024 elements | 1,292.9 | 451.5 | 2.86× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,600.0 | 4,400.0 | 2.86× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,300.0 | 800.0 | 2.88× faster |
| divmod | 3 elements | 571.2 | 198.5 | 2.88× faster |
| Arguments: std ddof | 512 × 3, float64 | 17,345.0 | 6,025.0 | 2.88× faster |
| Arguments: interp period | 512 elements | 9,560.0 | 3,320.0 | 2.88× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 900.0 | 2.89× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,600.0 | 900.0 | 2.89× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,600.0 | 900.0 | 2.89× faster |
| reshape | 3 elements | 526.5 | 182.0 | 2.89× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,750.0 | 950.0 | 2.89× faster |
| Arguments: reshape copy | 8 × 3, float64 | 840.0 | 290.0 | 2.90× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 1,000.0 | 2.90× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 380.3 | 131.0 | 2.90× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,100.0 | 2,100.0 | 2.90× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,400.0 | 5,300.0 | 2.91× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,399.5 | 2,200.0 | 2.91× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,200.0 | 1,100.0 | 2.91× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,400.0 | 2,200.0 | 2.91× faster |
| transpose | 16 × 64 | 327.5 | 112.5 | 2.91× faster |
| nanmax | 1,024 elements, finite/NaN | 1,781.5 | 611.0 | 2.92× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,250.0 | 4,200.0 | 2.92× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 12,400.0 | 4,250.0 | 2.92× faster |
| sinh | 1,024 elements | 7,418.0 | 2,542.0 | 2.92× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 15,200.0 | 5,200.0 | 2.92× faster |
| count nonzero | 3 elements | 237.0 | 81.0 | 2.93× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,150.0 | 2,100.0 | 2.93× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,050.0 | 700.0 | 2.93× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,050.0 | 700.0 | 2.93× faster |
| 3D vector negation | pre-existing rows | 271.7 | 92.5 | 2.94× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,000.0 | 5,100.0 | 2.94× faster |
| Array protocol: iter | 3 int64 elements | 437.8 | 148.2 | 2.95× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,800.0 | 2,300.0 | 2.96× faster |
| Array protocol: iter | 1,024 int64 elements | 21,729.0 | 7,345.8 | 2.96× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,280.0 | 770.0 | 2.96× faster |
| nonzero | 1,024 elements | 2,462.0 | 829.0 | 2.97× faster |
| sort | 3 elements, non-monotonic | 570.5 | 192.0 | 2.97× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 14,900.0 | 5,000.0 | 2.98× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 1,100.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,400.0 | 800.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,400.0 | 800.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,400.0 | 800.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,400.0 | 800.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,300.0 | 2,100.0 | 3.00× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,900.0 | 2,300.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,100.0 | 700.0 | 3.00× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| Output reuse: clip | 8 × 3, float64 | 1,410.0 | 470.0 | 3.00× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,550.0 | 515.0 | 3.01× faster |
| nanmin | 1,024 elements, finite/NaN | 1,846.5 | 611.5 | 3.02× faster |
| diff | 1,024 elements | 1,684.0 | 556.0 | 3.03× faster |
| intp | scalar 1,024 | 212.5 | 70.0 | 3.04× faster |
| flatnonzero | 1,024 elements | 2,673.5 | 879.5 | 3.04× faster |
| int64 | scalar 3 | 211.5 | 69.5 | 3.04× faster |
| transpose | 1 × 3 | 341.0 | 112.0 | 3.04× faster |
| trace | 32 × 32 | 825.5 | 271.0 | 3.05× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,400.0 | 2,100.0 | 3.05× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,100.0 | 2,000.0 | 3.05× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,200.0 | 4,000.0 | 3.05× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,830.0 | 600.0 | 3.05× faster |
| fliplr | 3 elements | 268.5 | 88.0 | 3.05× faster |
| Array protocol: reversed | 1,024 int64 elements | 21,662.5 | 7,084.6 | 3.06× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 650.0 | 3.08× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 650.0 | 3.08× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 650.0 | 3.08× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,850.0 | 600.0 | 3.08× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,850.0 | 600.0 | 3.08× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 1,000.0 | 3.10× faster |
| intp | scalar 3 | 216.0 | 69.5 | 3.11× faster |
| Array method: sum | 1,024 elements | 527.5 | 169.7 | 3.11× faster |
| matmul | 3 elements | 472.5 | 151.9 | 3.11× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,500.0 | 800.0 | 3.12× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,200.0 | 2,300.0 | 3.13× faster |
| int64 | scalar 1,024 | 216.0 | 69.0 | 3.13× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,900.0 | 2,200.0 | 3.14× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,900.0 | 2,200.0 | 3.14× faster |
| trace | 1 × 3 | 803.0 | 256.0 | 3.14× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,600.0 | 2,100.0 | 3.14× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,600.0 | 2,100.0 | 3.14× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,600.0 | 2,100.0 | 3.14× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,400.0 | 4,900.0 | 3.14× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,250.0 | 2,300.0 | 3.15× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,300.0 | 3.15× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,300.0 | 3.15× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,000.0 | 1,900.0 | 3.16× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 600.0 | 190.0 | 3.16× faster |
| flatnonzero | 3 elements | 747.5 | 236.5 | 3.16× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,500.0 | 4,900.0 | 3.16× faster |
| squared distance | 1,024 elements | 1,327.1 | 419.5 | 3.16× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| isneginf | 1,024 elements | 1,121.0 | 353.0 | 3.18× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,160.0 | 680.0 | 3.18× faster |
| positive | 1,024 elements | 610.7 | 191.7 | 3.19× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,020.0 | 320.0 | 3.19× faster |
| array equal | 3 elements | 874.0 | 274.0 | 3.19× faster |
| frombuffer.offset | 3 elements | 411.5 | 129.0 | 3.19× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,400.0 | 2,000.0 | 3.20× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,400.0 | 2,000.0 | 3.20× faster |
| Arguments: index range | 8 × 3, float64 | 1,440.0 | 450.0 | 3.20× faster |
| stack | 3 elements | 1,318.6 | 409.9 | 3.22× faster |
| random.randint | 1,024 elements | 9,378.0 | 2,913.5 | 3.22× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 900.0 | 3.22× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,900.0 | 900.0 | 3.22× faster |
| Array method: any | 1,024 elements | 862.5 | 267.5 | 3.22× faster |
| frombuffer.offset | 1,024 elements | 415.0 | 128.5 | 3.23× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,100.0 | 650.0 | 3.23× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,300.0 | 3.23× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,300.0 | 3.23× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,300.0 | 3.23× faster |
| fliplr | 1,024 elements | 284.5 | 88.0 | 3.23× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 506.6 | 156.6 | 3.23× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,150.0 | 1,900.0 | 3.24× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,300.0 | 2,250.0 | 3.24× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,915.0 | 590.0 | 3.25× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,949.5 | 600.0 | 3.25× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,250.0 | 1,000.0 | 3.25× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,250.0 | 1,000.0 | 3.25× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,250.0 | 1,000.0 | 3.25× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,950.0 | 600.0 | 3.25× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,950.0 | 600.0 | 3.25× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,950.0 | 600.0 | 3.25× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,950.0 | 600.0 | 3.25× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,040.0 | 320.0 | 3.25× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,250.0 | 999.5 | 3.25× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,085.0 | 640.0 | 3.26× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,250.0 | 690.0 | 3.26× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 950.0 | 3.26× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,200.0 | 1,900.0 | 3.26× faster |
| argmax | 1,024 elements | 1,112.5 | 340.0 | 3.27× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,200.0 | 2,200.0 | 3.27× faster |
| linspace: dtype=float64 | 512 samples | 3,310.0 | 1,010.0 | 3.28× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,900.0 | 2,100.0 | 3.29× faster |
| Output reuse: std | 512 × 3, float64 | 16,945.1 | 5,150.0 | 3.29× faster |
| Output reuse: sum | 512 × 3, float64 | 5,935.0 | 1,800.0 | 3.30× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,200.0 | 4,600.0 | 3.30× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,200.0 | 4,600.0 | 3.30× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,790.0 | 540.0 | 3.31× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,260.0 | 380.0 | 3.32× faster |
| 2D vector addition | indexed row, tuple as right operand | 507.8 | 152.9 | 3.32× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,165.0 | 650.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,000.0 | 1,200.0 | 3.33× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,000.0 | 900.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,000.0 | 600.0 | 3.33× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,000.0 | 600.0 | 3.33× faster |
| broadcast arrays | 1,024 elements | 923.5 | 277.0 | 3.33× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 495.7 | 148.3 | 3.34× faster |
| cumprod | 1,024 elements | 4,605.9 | 1,377.2 | 3.34× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,400.0 | 1,900.0 | 3.37× faster |
| 3D vector addition | indexed row, tuple as left operand | 528.4 | 156.8 | 3.37× faster |
| Array protocol: repr | 1,024 int64 elements | 18,535.0 | 5,497.7 | 3.37× faster |
| broadcast arrays | 3 elements | 928.0 | 275.0 | 3.37× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 800.0 | 3.38× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 800.0 | 3.38× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,045.0 | 605.0 | 3.38× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 4,400.0 | 1,300.0 | 3.38× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,100.0 | 1,800.0 | 3.39× faster |
| random.rand | 3 elements | 439.5 | 129.5 | 3.39× faster |
| 2D vector addition | indexed row, tuple as left operand | 505.2 | 148.6 | 3.40× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,000.0 | 3.40× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 850.0 | 250.0 | 3.40× faster |
| moveaxis | 1 × 3 | 2,105.5 | 619.0 | 3.40× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 505.8 | 148.6 | 3.40× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,050.0 | 600.0 | 3.42× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,100.0 | 1,200.0 | 3.42× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 530.4 | 155.0 | 3.42× faster |
| ix  | 1,024 elements | 1,650.5 | 480.1 | 3.44× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,805.0 | 525.0 | 3.44× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 511.0 | 148.4 | 3.44× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 900.0 | 3.44× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,100.0 | 900.0 | 3.44× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,200.0 | 1,800.0 | 3.44× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,900.0 | 2,000.0 | 3.45× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,950.0 | 2,000.0 | 3.48× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 8,700.0 | 2,500.0 | 3.48× faster |
| ix  | 3 elements | 1,646.8 | 473.1 | 3.48× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 511.5 | 146.7 | 3.49× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 800.0 | 3.50× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 800.0 | 3.50× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,000.0 | 2,000.0 | 3.50× faster |
| arccos | 1,024 elements | 4,335.9 | 1,233.3 | 3.52× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,110.0 | 600.0 | 3.52× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 507.2 | 144.2 | 3.52× faster |
| vecdot | 3 elements | 402.0 | 114.0 | 3.53× faster |
| diff | 3 elements | 1,384.0 | 391.0 | 3.54× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,870.0 | 810.0 | 3.54× faster |
| linspace: dtype=int64 | 512 samples | 3,970.0 | 1,120.0 | 3.54× faster |
| Array method: sum | 3 elements | 377.9 | 106.6 | 3.55× faster |
| Output reuse: argmin | 8 × 3, float64 | 780.0 | 220.0 | 3.55× faster |
| Output reuse: argmax | 8 × 3, float64 | 780.0 | 220.0 | 3.55× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 528.4 | 148.9 | 3.55× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 525.1 | 147.8 | 3.55× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,200.0 | 900.0 | 3.56× faster |
| Arguments: full like shape | 8 × 3, float64 | 890.0 | 250.0 | 3.56× faster |
| linspace: retstep=True | 512 samples | 3,065.0 | 860.0 | 3.56× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,500.0 | 700.0 | 3.57× faster |
| moveaxis | 16 × 64 | 2,097.5 | 586.5 | 3.58× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,760.0 | 1,330.0 | 3.58× faster |
| Arguments: clip bounds | 512 × 3, float64 | 1,790.0 | 500.0 | 3.58× faster |
| integer operator.matmul | 3 elements, int64 | 450.9 | 125.8 | 3.58× faster |
| identity | 32 × 32 | 1,418.0 | 395.0 | 3.59× faster |
| Arguments: searchsorted right | 512 elements | 790.0 | 220.0 | 3.59× faster |
| Output reuse: radians | 512 × 3, float64 | 1,690.0 | 470.0 | 3.60× faster |
| Arguments: std dtype | 512 × 3, float64 | 16,995.0 | 4,725.0 | 3.60× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,800.0 | 500.0 | 3.60× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,750.0 | 1,315.0 | 3.61× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 529.1 | 146.3 | 3.62× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,120.0 | 585.0 | 3.62× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 526.3 | 145.2 | 3.62× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,740.0 | 480.0 | 3.62× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 428.9 | 118.3 | 3.63× faster |
| broadcast shapes | 3 elements | 911.5 | 251.0 | 3.63× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 550.0 | 3.64× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 800.0 | 220.0 | 3.64× faster |
| distance | 1,024 elements | 1,721.0 | 472.4 | 3.64× faster |
| 3D vector addition | indexed row, tuple as right operand | 529.0 | 145.1 | 3.65× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 543.0 | 148.1 | 3.67× faster |
| Arguments: ones like shape | 8 × 3, float64 | 900.0 | 245.0 | 3.67× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,650.0 | 1,530.0 | 3.69× faster |
| Output reuse: nanmax | 512 × 3, float64 | 8,975.0 | 2,430.0 | 3.69× faster |
| ones like | 1,024 elements | 1,037.5 | 280.5 | 3.70× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,700.0 | 1,000.0 | 3.70× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,110.0 | 570.0 | 3.70× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 415.6 | 111.8 | 3.72× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,020.0 | 1,350.0 | 3.72× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 4,100.0 | 1,100.0 | 3.73× faster |
| 2D vector subtraction | existing row, tuple as left operand | 451.8 | 121.2 | 3.73× faster |
| ravel multi index | 3 elements | 624.5 | 167.5 | 3.73× faster |
| integer divide | 3 elements, int64 | 537.0 | 143.9 | 3.73× faster |
| where | 1,024 elements | 1,052.0 | 281.7 | 3.73× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,010.0 | 1,340.0 | 3.74× faster |
| meshgrid | two 32-element vectors | 8,138.0 | 2,176.0 | 3.74× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,250.0 | 600.0 | 3.75× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 3,000.0 | 800.0 | 3.75× faster |
| where | 3 elements | 510.0 | 136.0 | 3.75× faster |
| broadcast shapes | 1,024 elements | 887.5 | 235.0 | 3.78× faster |
| linspace: dtype=bool | 512 samples | 3,629.9 | 960.0 | 3.78× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,665.0 | 440.0 | 3.78× faster |
| integer true divide | 3 elements, int64 | 517.3 | 136.2 | 3.80× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,050.0 | 800.0 | 3.81× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,050.0 | 800.0 | 3.81× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,755.0 | 460.0 | 3.82× faster |
| identity | 2 × 2 | 1,122.5 | 293.0 | 3.83× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,500.0 | 650.0 | 3.85× faster |
| hstack | 1,024 elements | 1,364.6 | 353.7 | 3.86× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 455.1 | 117.8 | 3.86× faster |
| matmul | 1,024 elements | 884.3 | 228.5 | 3.87× faster |
| 3D vector subtraction | existing row, tuple as left operand | 447.1 | 115.4 | 3.87× faster |
| rollaxis | 16 × 64 | 512.0 | 132.0 | 3.88× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,360.0 | 350.0 | 3.89× faster |
| take | 3 elements | 674.5 | 173.5 | 3.89× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,500.0 | 900.0 | 3.89× faster |
| 2D vector subtraction | existing row, tuple as right operand | 427.6 | 109.9 | 3.89× faster |
| Output reuse: mean | 512 × 3, float64 | 7,015.0 | 1,800.0 | 3.90× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,900.0 | 1,000.0 | 3.90× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 11,700.0 | 3,000.0 | 3.90× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 11,700.0 | 3,000.0 | 3.90× faster |
| rollaxis | 1 × 3 | 510.0 | 130.5 | 3.91× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,370.0 | 350.0 | 3.91× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 421.6 | 106.9 | 3.94× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,550.0 | 900.0 | 3.94× faster |
| Arguments: searchsorted right | 8 elements | 750.0 | 190.0 | 3.95× faster |
| deg2rad | 1,024 elements | 1,191.8 | 301.6 | 3.95× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 11,900.0 | 3,000.0 | 3.97× faster |
| Output reuse: amax | 512 × 3, float64 | 8,470.0 | 2,120.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,800.0 | 950.0 | 4.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,600.0 | 900.0 | 4.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,600.0 | 900.0 | 4.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| Arguments: array split axis | 512 × 3, float64 | 4,000.0 | 995.0 | 4.02× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,415.0 | 600.1 | 4.02× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 12,100.0 | 3,000.0 | 4.03× faster |
| isposinf | 1,024 elements | 1,416.5 | 351.0 | 4.04× faster |
| 2D vector addition | existing row, tuple as left operand | 450.7 | 111.3 | 4.05× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 435.6 | 107.4 | 4.06× faster |
| 3D vector subtraction | existing row, tuple as right operand | 448.0 | 110.2 | 4.07× faster |
| 3D vector addition | existing row, tuple as left operand | 455.2 | 111.9 | 4.07× faster |
| radians | 1,024 elements | 1,240.4 | 304.7 | 4.07× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,810.0 | 690.0 | 4.07× faster |
| Array method: all | 3 elements | 620.9 | 152.1 | 4.08× faster |
| integer operator.true divide | 3 elements, int64 | 565.5 | 138.4 | 4.09× faster |
| Arguments: array split axis | 8 × 3, float64 | 4,010.0 | 980.0 | 4.09× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 452.2 | 110.5 | 4.09× faster |
| 2D vector addition | existing row, tuple as right operand | 452.1 | 110.4 | 4.10× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,700.0 | 900.0 | 4.11× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,700.0 | 900.0 | 4.11× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,700.0 | 900.0 | 4.11× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 451.4 | 109.7 | 4.11× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,525.0 | 370.0 | 4.12× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 28,845.0 | 6,994.9 | 4.12× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,300.0 | 800.0 | 4.12× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,320.0 | 320.0 | 4.12× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 460.9 | 111.4 | 4.14× faster |
| zeros like: dtype=bool | 8 elements | 790.0 | 190.0 | 4.16× faster |
| expand dims | 3 elements | 1,207.0 | 290.0 | 4.16× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,500.0 | 600.0 | 4.17× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,500.0 | 600.0 | 4.17× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,600.0 | 1,100.0 | 4.18× faster |
| operator.matmul | 3 elements | 432.0 | 103.0 | 4.19× faster |
| ptp | 1,024 elements | 1,592.0 | 379.0 | 4.20× faster |
| Output reuse: prod | 512 × 3, float64 | 4,290.1 | 1,020.0 | 4.21× faster |
| expand dims | 1,024 elements | 1,214.0 | 288.5 | 4.21× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 29,319.9 | 6,950.0 | 4.22× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,800.0 | 900.0 | 4.22× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,800.0 | 900.0 | 4.22× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,800.0 | 900.0 | 4.22× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,800.0 | 900.0 | 4.22× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,800.0 | 900.0 | 4.22× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 16,100.0 | 3,800.0 | 4.24× faster |
| broadcast to | 1,024 elements | 1,647.5 | 386.0 | 4.27× faster |
| broadcast to | 3 elements | 1,651.5 | 386.5 | 4.27× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,885.0 | 440.0 | 4.28× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 16,300.0 | 3,800.0 | 4.29× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,050.0 | 1,640.0 | 4.30× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,290.0 | 530.0 | 4.32× faster |
| 3D vector addition | existing row, tuple as right operand | 473.7 | 109.4 | 4.33× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,900.0 | 900.0 | 4.33× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,690.0 | 390.0 | 4.33× faster |
| full | 3 elements | 483.5 | 111.5 | 4.34× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 19,100.0 | 4,400.0 | 4.34× faster |
| full like | 3 elements | 608.0 | 140.0 | 4.34× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,305.0 | 760.0 | 4.35× faster |
| unique: return index | 512 elements | 8,610.0 | 1,970.0 | 4.37× faster |
| Arguments: var correction | 512 × 3, float64 | 16,545.0 | 3,780.0 | 4.38× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 19,300.0 | 4,400.0 | 4.39× faster |
| zeros like: dtype=int | 8 elements | 790.0 | 180.0 | 4.39× faster |
| cumsum | 1,024 elements | 4,445.5 | 1,010.5 | 4.40× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,200.0 | 500.0 | 4.40× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 27,645.0 | 6,265.0 | 4.41× faster |
| Arguments: var ddof | 512 × 3, float64 | 16,685.1 | 3,780.0 | 4.41× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,000.0 | 900.0 | 4.44× faster |
| around | 1,024 elements | 907.5 | 204.0 | 4.45× faster |
| clip | 1,024 elements | 1,608.7 | 359.2 | 4.48× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,480.0 | 330.0 | 4.48× faster |
| Output reuse: var | 512 × 3, float64 | 16,525.1 | 3,680.0 | 4.49× faster |
| linspace: endpoint=False | 512 samples | 2,875.0 | 640.0 | 4.49× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 800.0 | 4.50× faster |
| zeros like: dtype=float | 8 elements | 790.0 | 175.0 | 4.51× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 28,469.9 | 6,290.0 | 4.53× faster |
| zeros like: dtype=bool | 512 elements | 840.0 | 185.0 | 4.54× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,440.0 | 530.0 | 4.60× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,265.0 | 490.0 | 4.62× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 11,100.0 | 2,400.0 | 4.62× faster |
| array | 1,024 elements | 18,586.1 | 4,011.9 | 4.63× faster |
| repeat | 3 elements | 649.5 | 140.0 | 4.64× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,700.0 | 1,010.0 | 4.65× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,680.0 | 360.0 | 4.67× faster |
| meshgrid | two 3-element vectors | 7,352.0 | 1,574.0 | 4.67× faster |
| round | 1,024 elements | 869.7 | 185.5 | 4.69× faster |
| rad2deg | 1,024 elements | 1,246.9 | 263.9 | 4.72× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,590.0 | 970.0 | 4.73× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,800.0 | 800.0 | 4.75× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,800.0 | 800.0 | 4.75× faster |
| interp.unordered | 3 elements | 557.0 | 117.0 | 4.76× faster |
| argwhere | 1,024 elements | 3,498.4 | 734.2 | 4.76× faster |
| degrees | 1,024 elements | 1,185.8 | 248.3 | 4.78× faster |
| 3D vector dot product | pre-existing rows | 354.1 | 74.1 | 4.78× faster |
| 2D vector dot product | pre-existing rows | 351.7 | 73.2 | 4.80× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,325.0 | 480.0 | 4.84× faster |
| operator.matmul | 1,024 elements | 867.5 | 179.0 | 4.85× faster |
| unique with inverse indices | 512 elements, int64, reversed | 11,150.0 | 2,300.0 | 4.85× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,720.0 | 970.0 | 4.87× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,900.0 | 800.0 | 4.88× faster |
| 2D vector cross product | pre-existing rows | 354.5 | 72.7 | 4.88× faster |
| interp | 3 elements | 556.0 | 114.0 | 4.88× faster |
| Arguments: var dtype | 512 × 3, float64 | 16,445.0 | 3,370.0 | 4.88× faster |
| Output reuse: logical xor | 8 × 3, float64 | 980.0 | 200.0 | 4.90× faster |
| Array method: mean | 1,024 elements | 1,611.5 | 326.5 | 4.94× faster |
| inner | 1,024 elements | 893.5 | 181.0 | 4.94× faster |
| dot | 3 elements | 365.9 | 74.1 | 4.94× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,240.0 | 650.0 | 4.98× faster |
| inner | 3 elements | 449.0 | 90.0 | 4.99× faster |
| Output reuse: nanmin | 512 × 3, float64 | 8,990.0 | 1,800.0 | 4.99× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 4,000.0 | 800.0 | 5.00× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,000.0 | 200.0 | 5.00× faster |
| dot | 1,024 elements | 826.4 | 164.1 | 5.04× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,975.0 | 590.0 | 5.04× faster |
| zeros like: dtype=int | 512 elements | 970.0 | 190.0 | 5.11× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,740.0 | 340.0 | 5.12× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 21,100.0 | 4,100.0 | 5.15× faster |
| zeros like: dtype=float | 512 elements | 980.0 | 190.0 | 5.16× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 20,700.0 | 4,000.0 | 5.17× faster |
| amin | 1,024 elements | 1,061.7 | 203.6 | 5.21× faster |
| amax | 1,024 elements | 1,015.6 | 194.6 | 5.22× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,775.1 | 340.0 | 5.22× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,045.0 | 200.0 | 5.22× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,000.0 | 190.0 | 5.26× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,700.0 | 700.0 | 5.29× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,700.0 | 700.0 | 5.29× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,910.0 | 360.0 | 5.31× faster |
| std | 1,024 elements | 6,063.0 | 1,135.5 | 5.34× faster |
| hstack | 3 elements | 938.4 | 175.0 | 5.36× faster |
| squared length | 1,024 elements | 827.2 | 154.0 | 5.37× faster |
| Output reuse: isneginf | 8 × 3, float64 | 860.0 | 160.0 | 5.38× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,689.9 | 500.0 | 5.38× faster |
| Array method: mean | 3 elements | 1,436.0 | 264.0 | 5.44× faster |
| linalg.det | 32 × 32 | 6,817.0 | 1,246.1 | 5.47× faster |
| 2D vector squared length | pre-existing rows | 382.3 | 69.4 | 5.51× faster |
| determinant | 32 × 32 | 6,522.5 | 1,182.0 | 5.52× faster |
| squared length | 3 elements | 386.3 | 69.6 | 5.55× faster |
| 3D vector squared length | pre-existing rows | 390.3 | 70.0 | 5.58× faster |
| argmin | 1,024 elements | 1,100.5 | 195.0 | 5.64× faster |
| ones | 3 elements | 543.2 | 96.1 | 5.65× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,715.0 | 480.0 | 5.66× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,720.1 | 480.0 | 5.67× faster |
| Output reuse: prod | 8 × 3, float64 | 1,250.0 | 220.0 | 5.68× faster |
| Output reuse: amin | 512 × 3, float64 | 8,500.0 | 1,490.0 | 5.70× faster |
| diagflat | 32 elements | 2,763.5 | 482.5 | 5.73× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,350.0 | 235.0 | 5.74× faster |
| Output reuse: amax | 8 × 3, float64 | 1,380.0 | 240.0 | 5.75× faster |
| Array protocol: contains | 1,024 int64 elements | 1,176.7 | 203.8 | 5.77× faster |
| Output reuse: sum | 8 × 3, float64 | 1,330.0 | 230.0 | 5.78× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,660.0 | 1,320.0 | 5.80× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,080.0 | 185.0 | 5.84× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 10,360.0 | 1,770.0 | 5.85× faster |
| unique: return index, return counts, return inverse | 512 elements | 16,989.9 | 2,900.0 | 5.86× faster |
| ravel multi index | 1,024 elements | 3,744.0 | 637.5 | 5.87× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,945.0 | 330.0 | 5.89× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 10,160.0 | 1,720.0 | 5.91× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,955.0 | 500.0 | 5.91× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 10,135.0 | 1,710.0 | 5.93× faster |
| Arguments: unique options | 512 elements | 17,565.0 | 2,930.0 | 5.99× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 500.0 | 6.00× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 500.0 | 6.00× faster |
| Output reuse: nansum | 512 × 3, float64 | 7,995.0 | 1,330.0 | 6.01× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,660.0 | 440.0 | 6.05× faster |
| argmax | 3 elements | 799.5 | 131.5 | 6.08× faster |
| Output reuse: all | 8 × 3, float64 | 1,280.0 | 210.0 | 6.10× faster |
| isclose | 1,024 elements | 11,529.0 | 1,863.5 | 6.19× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 13,390.0 | 2,160.0 | 6.20× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,055.0 | 170.0 | 6.21× faster |
| around | 3 elements | 730.0 | 117.5 | 6.21× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,680.0 | 270.0 | 6.22× faster |
| unique: return index | 8 elements | 2,750.0 | 440.0 | 6.25× faster |
| Output reuse: any | 8 × 3, float64 | 1,320.0 | 210.0 | 6.29× faster |
| zeros like | 1,024 elements | 928.6 | 147.0 | 6.32× faster |
| Output reuse: amin | 8 × 3, float64 | 1,390.0 | 220.0 | 6.32× faster |
| diagflat | 3 elements | 2,386.0 | 377.5 | 6.32× faster |
| linspace | 1,024 elements | 3,193.5 | 505.0 | 6.32× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,270.0 | 200.0 | 6.35× faster |
| linspace: dtype=float64 | 8 samples | 2,860.0 | 450.0 | 6.36× faster |
| random.uniform | 3 elements | 1,177.0 | 184.0 | 6.40× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,120.0 | 4,080.0 | 6.40× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,195.0 | 810.0 | 6.41× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 26,210.0 | 4,050.0 | 6.47× faster |
| argmin | 3 elements | 832.0 | 128.5 | 6.47× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,040.0 | 160.0 | 6.50× faster |
| searchsorted | 3 elements | 660.0 | 101.5 | 6.50× faster |
| sum | 1,024 elements | 1,195.6 | 183.0 | 6.53× faster |
| ones like | 3 elements | 763.5 | 116.5 | 6.55× faster |
| outer | 3 elements | 1,085.5 | 165.5 | 6.56× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,260.0 | 190.0 | 6.63× faster |
| linspace: dtype=int64 | 8 samples | 3,465.0 | 520.0 | 6.66× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 26,885.0 | 4,030.0 | 6.67× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 6,180.0 | 920.0 | 6.72× faster |
| ptp | 3 elements | 1,384.5 | 204.5 | 6.77× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,800.0 | 1,000.0 | 6.80× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,800.0 | 1,000.0 | 6.80× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,800.0 | 1,000.0 | 6.80× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,800.0 | 1,000.0 | 6.80× faster |
| argsort | 3 elements, non-monotonic | 900.5 | 129.5 | 6.95× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,750.0 | 250.0 | 7.00× faster |
| round | 3 elements | 669.6 | 95.5 | 7.01× faster |
| allclose | 1,024 elements | 12,302.0 | 1,746.5 | 7.04× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,270.0 | 180.0 | 7.06× faster |
| linspace: retstep=True | 8 samples | 2,660.0 | 375.0 | 7.09× faster |
| linspace: dtype=bool | 8 samples | 3,130.0 | 440.0 | 7.11× faster |
| any | 3 elements | 1,179.0 | 164.0 | 7.19× faster |
| isneginf | 3 elements | 831.5 | 115.5 | 7.20× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,200.0 | 1,000.0 | 7.20× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,200.0 | 1,000.0 | 7.20× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,200.0 | 1,000.0 | 7.20× faster |
| linspace: endpoint=False | 8 samples | 2,560.0 | 355.0 | 7.21× faster |
| zeros like | 3 elements | 669.5 | 92.6 | 7.23× faster |
| linspace: array endpoints, axis=1 | 512 samples | 12,549.9 | 1,719.9 | 7.30× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,300.0 | 1,000.0 | 7.30× faster |
| Arguments: interp period | 8 elements | 5,860.0 | 800.0 | 7.33× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,770.0 | 240.0 | 7.38× faster |
| interp.unordered | 1,024 elements | 44,511.6 | 6,017.0 | 7.40× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,370.0 | 180.0 | 7.61× faster |
| tile | 1,024 elements | 2,434.0 | 317.5 | 7.67× faster |
| cumsum | 3 elements | 1,023.5 | 133.5 | 7.67× faster |
| prod | 3 elements | 967.5 | 125.0 | 7.74× faster |
| nansum | 1,024 elements, finite/NaN | 4,363.0 | 558.5 | 7.81× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,915.0 | 3,430.0 | 7.85× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,505.0 | 3,500.0 | 7.86× faster |
| 2D vector squared distance | pre-existing rows | 612.7 | 77.9 | 7.87× faster |
| cumprod | 3 elements | 937.0 | 117.6 | 7.97× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 27,744.9 | 3,480.0 | 7.97× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 28,019.9 | 3,470.0 | 8.07× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,500.0 | 800.0 | 8.12× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,550.0 | 800.0 | 8.19× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,600.0 | 800.0 | 8.25× faster |
| indices | 2 × 2 | 1,697.0 | 205.5 | 8.26× faster |
| Output reuse: logical or | 512 × 3, float64 | 1,820.0 | 220.0 | 8.27× faster |
| amax | 3 elements | 903.7 | 109.1 | 8.28× faster |
| 3D vector squared distance | pre-existing rows | 614.7 | 73.7 | 8.34× faster |
| any | 1,024 elements | 1,366.5 | 163.5 | 8.36× faster |
| squared distance | 3 elements | 617.0 | 73.4 | 8.41× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,860.0 | 220.0 | 8.45× faster |
| amin | 3 elements | 941.1 | 111.1 | 8.47× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,000.0 | 700.0 | 8.57× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,890.0 | 220.0 | 8.59× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,900.0 | 800.0 | 8.62× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,900.0 | 800.0 | 8.62× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 29,675.0 | 3,440.0 | 8.63× faster |
| interp.periodic | 3 elements | 5,700.0 | 652.5 | 8.74× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,000.0 | 800.0 | 8.75× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,000.0 | 800.0 | 8.75× faster |
| linalg.norm | 3 elements | 743.3 | 83.7 | 8.88× faster |
| mean | 1,024 elements | 1,948.5 | 218.5 | 8.92× faster |
| isposinf | 3 elements | 1,044.0 | 115.5 | 9.04× faster |
| sum | 3 elements | 990.9 | 109.5 | 9.05× faster |
| Output reuse: any | 512 × 3, float64 | 4,890.0 | 540.0 | 9.06× faster |
| cross | 1,024 × 3 | 16,307.6 | 1,797.8 | 9.07× faster |
| 2D vector length (norm) | pre-existing rows | 741.6 | 81.7 | 9.08× faster |
| roll | 1,024 elements | 4,536.0 | 496.0 | 9.15× faster |
| fabs | 1,024 elements | 2,120.0 | 229.5 | 9.24× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,500.0 | 700.0 | 9.29× faster |
| clip | 3 elements | 1,371.8 | 146.5 | 9.36× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,350.0 | 250.0 | 9.40× faster |
| distance | 3 elements | 1,047.5 | 109.9 | 9.53× faster |
| all | 3 elements | 1,116.4 | 114.9 | 9.72× faster |
| 2D vector distance | pre-existing rows | 1,082.8 | 111.0 | 9.75× faster |
| 3D vector length (norm) | pre-existing rows | 782.5 | 80.0 | 9.78× faster |
| Output reuse: mean | 8 × 3, float64 | 2,370.0 | 240.0 | 9.88× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 8,440.0 | 850.0 | 9.93× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,080.0 | 310.0 | 9.94× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,695.0 | 170.0 | 9.97× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,500.0 | 250.0 | 10.00× faster |
| Output reuse: all | 512 × 3, float64 | 5,030.0 | 500.0 | 10.06× faster |
| 3D vector distance | pre-existing rows | 1,062.2 | 104.5 | 10.16× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,100.0 | 600.0 | 10.17× faster |
| unique with inverse indices | 8 elements, int64, reversed | 6,150.0 | 600.0 | 10.25× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 19,669.5 | 1,895.5 | 10.38× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 2,010.0 | 190.0 | 10.58× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 6,400.0 | 600.0 | 10.67× faster |
| nansum | 3 elements, finite/NaN | 2,336.5 | 219.0 | 10.67× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 7,050.0 | 650.0 | 10.85× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,550.0 | 600.0 | 10.92× faster |
| mean | 3 elements | 1,710.0 | 154.5 | 11.07× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 7,899.5 | 700.0 | 11.29× faster |
| unique with inverse indices | 8 elements, float64, reversed | 6,800.0 | 600.0 | 11.33× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,800.0 | 600.0 | 11.33× faster |
| sort | 1,024 elements, non-monotonic, repeated | 19,096.5 | 1,660.5 | 11.50× faster |
| determinant | 3 × 3 | 1,539.3 | 131.0 | 11.75× faster |
| linalg.det | 3 × 3 | 1,577.7 | 132.3 | 11.93× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,770.0 | 230.0 | 12.04× faster |
| Output reuse: std | 8 × 3, float64 | 5,560.0 | 460.0 | 12.09× faster |
| mean method: out | 512 × 4 × 3, float64 | 25,785.0 | 2,110.0 | 12.22× faster |
| Output reuse: var | 8 × 3, float64 | 5,275.0 | 430.0 | 12.27× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 25,775.0 | 2,100.0 | 12.27× faster |
| linspace | 3 elements | 2,484.5 | 198.7 | 12.50× faster |
| unique: return counts | 8 elements | 5,005.0 | 400.0 | 12.51× faster |
| random.randint | 3 elements | 2,923.5 | 233.5 | 12.52× faster |
| normalize | 3 elements | 1,132.6 | 90.3 | 12.54× faster |
| mean function: out | 512 × 4 × 3, float64 | 27,670.0 | 2,180.0 | 12.69× faster |
| 3D vector normalization | pre-existing rows | 1,219.4 | 95.3 | 12.80× faster |
| Arguments: unique equal nan | 8 elements | 5,010.0 | 380.0 | 13.18× faster |
| argwhere | 3 elements | 1,537.7 | 116.5 | 13.20× faster |
| roll | 3 elements | 4,282.5 | 318.0 | 13.47× faster |
| 2D vector normalization | pre-existing rows | 1,243.1 | 91.9 | 13.53× faster |
| tile | 3 elements | 1,939.5 | 139.0 | 13.95× faster |
| linspace: array endpoints, axis=1 | 8 samples | 7,995.0 | 570.0 | 14.03× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 28,895.0 | 2,060.0 | 14.03× faster |
| unique: return index, return counts, return inverse | 8 elements | 8,850.0 | 620.0 | 14.27× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 25,459.9 | 1,690.0 | 15.07× faster |
| sum method: out | 512 × 4 × 3, float64 | 24,074.9 | 1,595.0 | 15.09× faster |
| nanmax | 3 elements, finite/NaN | 1,656.5 | 109.0 | 15.20× faster |
| Arguments: unique options | 8 elements | 8,815.0 | 580.0 | 15.20× faster |
| Array protocol: contains | 3 int64 elements | 1,003.5 | 65.0 | 15.44× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,735.0 | 365.0 | 15.71× faster |
| sum function: out | 512 × 4 × 3, float64 | 24,850.0 | 1,570.0 | 15.83× faster |
| Arguments: var correction | 8 × 3, float64 | 5,395.0 | 340.1 | 15.86× faster |
| Arguments: std ddof | 8 × 3, float64 | 6,060.0 | 380.0 | 15.95× faster |
| nanmin | 3 elements, finite/NaN | 1,723.5 | 108.0 | 15.96× faster |
| Arguments: std correction | 8 × 3, float64 | 5,670.0 | 350.0 | 16.20× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,960.0 | 360.0 | 16.56× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 26,394.9 | 1,580.0 | 16.71× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,435.0 | 310.0 | 17.53× faster |
| Output reuse: ptp | 512 × 3, float64 | 16,225.1 | 850.0 | 19.09× faster |
| unique | 3 elements | 5,200.0 | 227.9 | 22.82× faster |
| std | 3 elements | 5,218.5 | 218.0 | 23.94× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 19,525.0 | 670.0 | 29.14× faster |
| unique: axis=0, return index | 8 × 2 | 15,920.0 | 510.0 | 31.22× faster |
| isclose | 3 elements | 9,162.5 | 286.5 | 31.98× faster |
| unique: axis=0, return counts | 512 × 2 | 144,244.8 | 4,490.0 | 32.13× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 23,430.0 | 720.0 | 32.54× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 154,334.8 | 4,550.0 | 33.92× faster |
| unique: axis=0, return counts | 8 × 2 | 18,005.0 | 520.0 | 34.62× faster |
| unique: axis=0, return index | 512 × 2 | 142,224.8 | 3,910.0 | 36.37× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 196,690.3 | 5,020.0 | 39.18× faster |
| allclose | 3 elements | 10,142.5 | 156.5 | 64.81× faster |
| cross | 3 elements | 11,034.5 | 94.6 | 116.64× faster |
| 3D vector cross product | pre-existing rows | 11,513.5 | 93.9 | 122.61× faster |
| Array protocol: repr | 3 int64 elements | 13,250.5 | 108.0 | 122.69× faster |
| coplanar | 4 points | 13,611.0 | 51.0 | 266.88× faster |
| coplanar | 1,024 points | 703,412.8 | 1,030.0 | 682.93× faster |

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
