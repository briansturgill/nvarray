# nvarray full benchmark (aarch64, linux)

Measured on December 15, 2026 on Linux ARM64 with GCC 13.3. The source is the shared transcendental checkout with the two-lane atan2 loop and scalar power reuse (_probe_transcendental.c 18961406eed7, _bounded_transcendental.inc 28381067b750).

**2026-12-15 13:42 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1993/1997**
Median nvarray vs NumPy: **2.22× faster** · Average nvarray vs NumPy: **3.83× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| ascontiguousarray **NumPy wins** | 3 elements | 69.5 | 73.5 | 1.06× slower |
| asarray **NumPy wins** | 1,024 elements | 70.5 | 74.0 | 1.05× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 70.0 | 72.5 | 1.04× slower |
| asarray **NumPy wins** | 3 elements | 70.5 | 72.5 | 1.03× slower |
| Array protocol: len | 3 int64 elements | 53.6 | 53.5 | 1.00× faster |
| Array protocol: len | 1,024 int64 elements | 53.6 | 53.4 | 1.00× faster |
| Array method: tolist | 3 elements | 134.9 | 133.7 | 1.01× faster |
| Array method: tobytes | 1,024 elements | 211.1 | 209.1 | 1.01× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 75,026.0 | 73,578.0 | 1.02× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 87,683.0 | 83,270.0 | 1.05× faster |
| Array protocol: reversed | 3 int64 elements | 278.3 | 260.6 | 1.07× faster |
| Arguments: asarray copy | 8 × 3, float64 | 140.0 | 130.0 | 1.08× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,242.9 | 1,124.3 | 1.11× faster |
| Array method: tolist | 1,024 elements | 17,085.1 | 15,411.1 | 1.11× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 73,396.5 | 65,430.5 | 1.12× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 900.0 | 800.0 | 1.12× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,392.6 | 1,230.8 | 1.13× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 59,914.0 | 52,015.5 | 1.15× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,000.0 | 2,600.0 | 1.15× faster |
| Arguments: array copy | 8 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| Arguments: array copy | 512 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| Arguments: asarray copy | 512 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| Array method: tolist.rows | 3 × 3 float64 | 230.5 | 199.0 | 1.16× faster |
| Array method: tobytes | 3 elements | 101.6 | 87.5 | 1.16× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 2,400.0 | 1.17× faster |
| Array method: transpose | 3 elements | 195.0 | 165.5 | 1.18× faster |
| Array method: transpose | 1,024 elements | 192.5 | 163.0 | 1.18× faster |
| zeros | 1,024 elements | 202.9 | 171.5 | 1.18× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,700.0 | 3,950.0 | 1.19× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,000.0 | 4,200.0 | 1.19× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 2,600.0 | 1.19× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 142.5 | 119.0 | 1.20× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,800.0 | 4,000.0 | 1.20× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 600.0 | 500.0 | 1.20× faster |
| Array method: reshape | 1,024 elements | 168.6 | 139.9 | 1.21× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 2,400.0 | 1.21× faster |
| fromiter | 1,024 elements | 13,483.5 | 11,133.5 | 1.21× faster |
| maximum | 1,024 elements | 423.9 | 349.3 | 1.21× faster |
| Arguments: astype copy | 512 × 3, float64 | 170.0 | 140.0 | 1.21× faster |
| Array method: prod | 1,024 elements | 1,680.5 | 1,371.5 | 1.23× faster |
| Arguments: astype copy | 8 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| concatenate | 1,024 elements | 731.0 | 591.0 | 1.24× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,000.0 | 805.0 | 1.24× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 800.0 | 1.25× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 800.0 | 1.25× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 500.0 | 400.0 | 1.25× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 500.0 | 400.0 | 1.25× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 500.0 | 400.0 | 1.25× faster |
| Output reuse: sqrt | 512 × 3, float64 | 840.0 | 670.0 | 1.25× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 13,105.0 | 10,434.9 | 1.26× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 999.9 | 790.0 | 1.27× faster |
| interp | 1,024 elements | 3,553.0 | 2,803.5 | 1.27× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 13,059.9 | 10,290.0 | 1.27× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,700.0 | 3,700.0 | 1.27× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 13,315.0 | 10,440.0 | 1.28× faster |
| Output reuse: sign | 512 × 3, float64 | 1,010.0 | 790.0 | 1.28× faster |
| Arguments: fromiter count | 512 Python integers | 7,315.0 | 5,700.0 | 1.28× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,373.7 | 1,069.2 | 1.28× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 700.0 | 1.29× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 700.0 | 1.29× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 700.0 | 1.29× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 700.0 | 1.29× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 900.0 | 700.0 | 1.29× faster |
| arange | 1,024 elements | 665.6 | 517.3 | 1.29× faster |
| integer mod | 1,024 elements, int64 | 1,673.1 | 1,297.2 | 1.29× faster |
| concatenate | 3 elements | 422.5 | 327.5 | 1.29× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 850.0 | 1.29× faster |
| Array method: ravel | 1,024 elements | 113.9 | 88.0 | 1.29× faster |
| Array method: ravel | 3 elements | 119.2 | 91.8 | 1.30× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,250.0 | 2,500.0 | 1.30× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,600.0 | 2,000.0 | 1.30× faster |
| arctan | 1,024 elements | 3,447.5 | 2,648.0 | 1.30× faster |
| minimum | 1,024 elements | 451.0 | 344.1 | 1.31× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,050.0 | 800.0 | 1.31× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,275.0 | 970.0 | 1.31× faster |
| integer remainder | 1,024 elements, int64 | 1,620.0 | 1,231.0 | 1.32× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 2,200.0 | 1.32× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,300.0 | 2,500.0 | 1.32× faster |
| hypot | 1,024 elements | 4,223.6 | 3,192.0 | 1.32× faster |
| true divide | 1,024 elements | 454.7 | 341.2 | 1.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 800.0 | 600.0 | 1.33× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,800.0 | 2,100.0 | 1.33× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,400.0 | 2,550.0 | 1.33× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 900.0 | 1.33× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 900.0 | 1.33× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 750.0 | 1.33× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 2,800.0 | 2,100.0 | 1.33× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 600.0 | 450.0 | 1.33× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,647.5 | 1,232.2 | 1.34× faster |
| add | 1,024 elements | 452.9 | 338.0 | 1.34× faster |
| multiply | 1,024 elements | 424.3 | 316.6 | 1.34× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,210.0 | 4,630.0 | 1.34× faster |
| squeeze | 1 × 3 | 231.5 | 172.5 | 1.34× faster |
| Output reuse: isinf | 512 × 3, float64 | 470.0 | 350.0 | 1.34× faster |
| sign | 1,024 elements | 732.6 | 544.3 | 1.35× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 700.0 | 520.0 | 1.35× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,300.0 | 2,450.0 | 1.35× faster |
| nvarray | 1,024 elements | 205.2 | 151.7 | 1.35× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 950.0 | 700.0 | 1.36× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 950.0 | 700.0 | 1.36× faster |
| nvarray | 3 elements | 135.8 | 99.9 | 1.36× faster |
| sqrt | 1,024 elements | 577.6 | 423.8 | 1.36× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,670.0 | 2,690.0 | 1.36× faster |
| Output reuse: isnan | 512 × 3, float64 | 480.0 | 350.0 | 1.37× faster |
| unique | 1,024 elements | 8,630.6 | 6,284.7 | 1.37× faster |
| empty | 1,024 elements | 151.9 | 110.6 | 1.37× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| in-place mod | 1,024 elements | 2,200.0 | 1,600.0 | 1.38× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 9,400.0 | 6,800.0 | 1.38× faster |
| Arguments: bincount weights | 8 elements | 390.0 | 280.0 | 1.39× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,500.0 | 6,800.0 | 1.40× faster |
| flip | 1,024 elements | 344.5 | 246.5 | 1.40× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 2,000.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 700.0 | 499.5 | 1.40× faster |
| divide | 1,024 elements | 484.0 | 345.3 | 1.40× faster |
| flip | 3 elements | 347.0 | 247.5 | 1.40× faster |
| Output reuse: degrees | 8 × 3, float64 | 330.0 | 235.0 | 1.40× faster |
| atleast 1d | 3 elements | 216.5 | 154.0 | 1.41× faster |
| where(condition): 1d | 8 elements | 310.0 | 220.0 | 1.41× faster |
| Output reuse: log2 | 512 × 3, float64 | 5,280.0 | 3,745.0 | 1.41× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 850.0 | 1.41× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 15,584.9 | 11,025.0 | 1.41× faster |
| subtract | 1,024 elements | 451.2 | 318.7 | 1.42× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 850.0 | 600.0 | 1.42× faster |
| count nonzero | 1,024 elements | 514.5 | 362.5 | 1.42× faster |
| atleast 1d | 1,024 elements | 216.5 | 152.5 | 1.42× faster |
| log | 1,024 elements | 3,664.5 | 2,580.5 | 1.42× faster |
| sqrt out | 512 elements | 470.0 | 330.0 | 1.42× faster |
| log2 | 1,024 elements | 3,644.5 | 2,557.0 | 1.43× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,000.0 | 700.0 | 1.43× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,000.0 | 700.0 | 1.43× faster |
| in-place power | 1,024 elements | 1,000.0 | 700.0 | 1.43× faster |
| Output reuse: radians | 8 × 3, float64 | 330.0 | 230.0 | 1.43× faster |
| integer less equal | 1,024 elements, int64 | 395.2 | 275.4 | 1.44× faster |
| Arguments: fromiter count | 8 Python integers | 560.0 | 390.0 | 1.44× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,150.0 | 800.0 | 1.44× faster |
| Output reuse: arctan | 512 × 3, float64 | 4,970.0 | 3,445.0 | 1.44× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,300.0 | 900.0 | 1.44× faster |
| integer greater | 1,024 elements, int64 | 393.9 | 272.3 | 1.45× faster |
| zeros | 3 elements | 135.7 | 93.7 | 1.45× faster |
| Output reuse: log | 512 × 3, float64 | 5,280.0 | 3,645.0 | 1.45× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 5,845.0 | 4,035.0 | 1.45× faster |
| logical xor | 1,024 elements | 865.3 | 595.8 | 1.45× faster |
| Arguments: take clip | 512 × 3, float64 | 1,890.0 | 1,300.0 | 1.45× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 800.0 | 550.0 | 1.45× faster |
| Output reuse: add | 512 × 3, float64 | 670.0 | 460.0 | 1.46× faster |
| integer greater equal | 1,024 elements, int64 | 397.8 | 273.1 | 1.46× faster |
| random.seed | seed value | 1,386.5 | 951.0 | 1.46× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 350.0 | 240.0 | 1.46× faster |
| Output reuse: log | 8 × 3, float64 | 380.0 | 260.0 | 1.46× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 680.0 | 464.9 | 1.46× faster |
| operator.floordiv | 1,024 elements | 1,263.8 | 862.7 | 1.46× faster |
| Output reuse: divmod | 8 × 3, float64 | 850.0 | 580.0 | 1.47× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 750.0 | 1.47× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 750.0 | 1.47× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 750.0 | 1.47× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 750.0 | 1.47× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 910.0 | 620.0 | 1.47× faster |
| Output reuse: trunc | 512 × 3, float64 | 470.0 | 320.0 | 1.47× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,430.0 | 4,370.0 | 1.47× faster |
| empty | 3 elements | 127.5 | 86.6 | 1.47× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,900.0 | 1.47× faster |
| operator.divmod | 1,024 elements | 1,996.0 | 1,350.6 | 1.48× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,400.0 | 2,300.0 | 1.48× faster |
| divmod | 1,024 elements | 5,459.2 | 3,691.0 | 1.48× faster |
| Array method: reshape | 3 elements | 167.9 | 113.3 | 1.48× faster |
| Output reuse: multiply | 512 × 3, float64 | 675.0 | 455.0 | 1.48× faster |
| var | 3 elements | 4,812.0 | 3,241.5 | 1.48× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,641.3 | 1,776.5 | 1.49× faster |
| Arguments: transpose axes | 512 × 3, float64 | 425.0 | 285.0 | 1.49× faster |
| arctan2 | 1,024 elements | 8,380.2 | 5,619.2 | 1.49× faster |
| Output reuse: hypot | 512 × 3, float64 | 5,000.0 | 3,340.0 | 1.50× faster |
| Output reuse: divmod | 512 × 3, float64 | 7,860.0 | 5,250.0 | 1.50× faster |
| arcsin | 1,024 elements | 4,254.0 | 2,840.0 | 1.50× faster |
| integer floor divide | 1,024 elements, int64 | 1,232.7 | 822.4 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 900.0 | 600.0 | 1.50× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,450.0 | 2,300.0 | 1.50× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,050.0 | 700.0 | 1.50× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,050.0 | 700.0 | 1.50× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,050.0 | 700.0 | 1.50× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 800.0 | 1.50× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,050.0 | 700.0 | 1.50× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,200.0 | 800.0 | 1.50× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 750.0 | 500.0 | 1.50× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 750.0 | 500.0 | 1.50× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,300.0 | 2,200.0 | 1.50× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 2,400.0 | 1.50× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 2,400.0 | 1.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,050.0 | 700.0 | 1.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,050.0 | 700.0 | 1.50× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,400.0 | 1.50× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,600.0 | 2,400.0 | 1.50× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,500.0 | 1,000.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 600.0 | 400.0 | 1.50× faster |
| in-place power | 3 elements | 600.0 | 400.0 | 1.50× faster |
| Output reuse: floor | 512 × 3, float64 | 465.0 | 310.0 | 1.50× faster |
| Output reuse: signbit | 512 × 3, float64 | 420.0 | 280.0 | 1.50× faster |
| var | 1,024 elements | 5,593.5 | 3,727.5 | 1.50× faster |
| array | 3 elements | 229.5 | 152.3 | 1.51× faster |
| Output reuse: subtract | 512 × 3, float64 | 680.0 | 450.0 | 1.51× faster |
| power | 3 elements | 254.5 | 168.2 | 1.51× faster |
| isnan | 1,024 elements | 386.0 | 255.0 | 1.51× faster |
| less | 1,024 elements | 400.7 | 264.4 | 1.52× faster |
| Output reuse: round | 512 × 3, float64 | 940.0 | 620.0 | 1.52× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,870.0 | 3,860.0 | 1.52× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,650.0 | 2,400.0 | 1.52× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,350.0 | 2,200.0 | 1.52× faster |
| Output reuse: logical not | 8 × 3, float64 | 320.0 | 210.0 | 1.52× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,050.0 | 2,000.0 | 1.53× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 5,200.0 | 3,400.0 | 1.53× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 5,200.0 | 3,400.0 | 1.53× faster |
| integer less | 1,024 elements, int64 | 397.2 | 259.5 | 1.53× faster |
| float64 | scalar 1,024 | 124.0 | 81.0 | 1.53× faster |
| Output reuse: isfinite | 512 × 3, float64 | 460.0 | 300.0 | 1.53× faster |
| float64 | scalar 3 | 123.5 | 80.5 | 1.53× faster |
| isinf | 1,024 elements | 390.5 | 254.5 | 1.53× faster |
| Arguments: empty like shape | 8 × 3, float64 | 330.0 | 215.0 | 1.53× faster |
| Array method: astype | 1,024 elements | 455.4 | 296.5 | 1.54× faster |
| integer divmod | 1,024 elements, int64 | 1,959.2 | 1,274.4 | 1.54× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,700.0 | 3,050.0 | 1.54× faster |
| integer equal | 1,024 elements, int64 | 399.8 | 259.3 | 1.54× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,280.0 | 830.0 | 1.54× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,400.0 | 2,200.0 | 1.55× faster |
| subtract | 3 elements | 242.5 | 156.9 | 1.55× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,010.0 | 1,945.0 | 1.55× faster |
| deg2rad | 3 elements | 214.0 | 138.2 | 1.55× faster |
| iterable | 3 elements | 111.5 | 72.0 | 1.55× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 11,020.0 | 7,110.0 | 1.55× faster |
| radians | 3 elements | 214.1 | 138.1 | 1.55× faster |
| Arguments: transpose axes | 8 × 3, float64 | 435.0 | 280.0 | 1.55× faster |
| Array method: copy | 1,024 elements | 312.6 | 201.2 | 1.55× faster |
| Arguments: astype dtype | 512 × 3, float64 | 575.0 | 370.0 | 1.55× faster |
| less equal | 1,024 elements | 403.8 | 259.7 | 1.55× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,800.0 | 1.56× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,350.0 | 1.56× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,400.0 | 900.0 | 1.56× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 700.0 | 450.0 | 1.56× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 700.0 | 450.0 | 1.56× faster |
| greater | 1,024 elements | 425.6 | 273.3 | 1.56× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,350.0 | 2,150.0 | 1.56× faster |
| Output reuse: vecdot | 512 × 3, float64 | 2,680.0 | 1,720.0 | 1.56× faster |
| vecdot | 1,024 elements | 845.5 | 542.5 | 1.56× faster |
| Output reuse: log2 | 8 × 3, float64 | 390.0 | 250.0 | 1.56× faster |
| greater equal | 1,024 elements | 406.4 | 260.1 | 1.56× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,250.0 | 800.0 | 1.56× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,500.0 | 1,600.0 | 1.56× faster |
| Output reuse: square | 512 × 3, float64 | 500.0 | 320.0 | 1.56× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,235.0 | 790.0 | 1.56× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,345.0 | 1,500.0 | 1.56× faster |
| equal | 1,024 elements | 429.2 | 274.5 | 1.56× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,600.0 | 2,300.0 | 1.57× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,600.0 | 2,300.0 | 1.57× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,700.0 | 3,000.0 | 1.57× faster |
| Arguments: bincount weights | 512 elements | 940.0 | 600.0 | 1.57× faster |
| Output reuse: ceil | 512 × 3, float64 | 470.0 | 300.0 | 1.57× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 2,100.0 | 1.57× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| iterable | 1,024 elements | 112.5 | 71.5 | 1.57× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 820.0 | 520.0 | 1.58× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 820.0 | 520.0 | 1.58× faster |
| Output reuse: trunc | 8 × 3, float64 | 300.0 | 190.0 | 1.58× faster |
| integer operator.less | 1,024 elements, int64 | 413.8 | 261.5 | 1.58× faster |
| Output reuse: arctan | 8 × 3, float64 | 380.0 | 240.0 | 1.58× faster |
| Output reuse: maximum | 512 × 3, float64 | 855.0 | 540.0 | 1.58× faster |
| rad2deg | 3 elements | 217.1 | 136.9 | 1.59× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,700.0 | 1,700.0 | 1.59× faster |
| integer operator.greater equal | 1,024 elements, int64 | 415.3 | 261.4 | 1.59× faster |
| integer operator.equal | 1,024 elements, int64 | 437.8 | 275.3 | 1.59× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,320.0 | 830.0 | 1.59× faster |
| random.rand | 1,024 elements | 3,848.0 | 2,419.0 | 1.59× faster |
| Array method: flatten | 3 elements | 180.5 | 113.3 | 1.59× faster |
| integer operator.less equal | 1,024 elements, int64 | 414.8 | 259.9 | 1.60× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 830.0 | 520.0 | 1.60× faster |
| fmax | 1,024 elements | 483.0 | 302.5 | 1.60× faster |
| remainder | 3 elements | 250.9 | 157.1 | 1.60× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,750.0 | 6,100.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 800.0 | 500.0 | 1.60× faster |
| where(condition): 2d | 8 × 2 | 480.0 | 300.0 | 1.60× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 500.0 | 1.60× faster |
| in-place floor divide | 3 elements | 800.0 | 500.0 | 1.60× faster |
| in-place mod | 3 elements | 800.0 | 500.0 | 1.60× faster |
| Arguments: empty like shape | 512 × 3, float64 | 360.0 | 225.0 | 1.60× faster |
| mod | 3 elements | 266.5 | 166.5 | 1.60× faster |
| Array method: all | 1,024 elements | 785.2 | 490.0 | 1.60× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 9,300.0 | 5,800.0 | 1.60× faster |
| bincount | 3 elements | 252.0 | 157.0 | 1.61× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,400.0 | 7,100.0 | 1.61× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,400.0 | 7,100.0 | 1.61× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 11,400.0 | 7,100.0 | 1.61× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,800.0 | 6,100.0 | 1.61× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,700.0 | 2,300.0 | 1.61× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 370.0 | 230.0 | 1.61× faster |
| Output reuse: floor divide | 512 × 3, float64 | 7,515.0 | 4,670.0 | 1.61× faster |
| sin out | 512 elements | 2,240.0 | 1,390.0 | 1.61× faster |
| indices | 32 × 32 | 2,387.5 | 1,480.5 | 1.61× faster |
| integer operator.greater | 1,024 elements, int64 | 418.7 | 259.6 | 1.61× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,550.0 | 2,200.0 | 1.61× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 9,200.0 | 5,700.0 | 1.61× faster |
| bitwise or | 1,024 elements | 483.9 | 299.8 | 1.61× faster |
| Output reuse: minimum | 512 × 3, float64 | 840.0 | 520.0 | 1.62× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,150.0 | 6,900.0 | 1.62× faster |
| floor divide | 1,024 elements | 4,879.9 | 3,014.2 | 1.62× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,400.0 | 2,100.0 | 1.62× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,400.0 | 2,100.0 | 1.62× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,400.0 | 2,100.0 | 1.62× faster |
| Output reuse: power | 512 × 3, float64 | 10,710.0 | 6,615.0 | 1.62× faster |
| multiply | 3 elements | 243.1 | 149.9 | 1.62× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,600.0 | 1.62× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| pow | 3 elements | 261.1 | 160.6 | 1.63× faster |
| around.decimals | 1,024 elements | 2,179.0 | 1,340.0 | 1.63× faster |
| fromiter | 3 elements | 431.0 | 265.0 | 1.63× faster |
| Output reuse: square | 8 × 3, float64 | 310.0 | 190.0 | 1.63× faster |
| Arguments: take clip | 8 × 3, float64 | 800.0 | 490.0 | 1.63× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,450.0 | 1,500.0 | 1.63× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 9,900.0 | 6,050.0 | 1.64× faster |
| Output reuse: log1p | 8 × 3, float64 | 410.0 | 250.0 | 1.64× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,150.0 | 700.0 | 1.64× faster |
| Output reuse: divide | 512 × 3, float64 | 740.0 | 450.0 | 1.64× faster |
| fmin | 1,024 elements | 452.0 | 274.5 | 1.65× faster |
| round.decimals | 1,024 elements | 2,202.0 | 1,337.0 | 1.65× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,400.0 | 850.0 | 1.65× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,700.0 | 1.65× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,700.0 | 1.65× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,700.0 | 1.65× faster |
| Array method: copy | 3 elements | 177.0 | 107.3 | 1.65× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,300.0 | 2,000.0 | 1.65× faster |
| Output reuse: exp | 8 × 3, float64 | 380.0 | 230.0 | 1.65× faster |
| power | 1,024 elements | 7,170.9 | 4,334.2 | 1.65× faster |
| integer not equal | 1,024 elements, int64 | 430.3 | 260.0 | 1.66× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 580.0 | 350.0 | 1.66× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,260.0 | 760.0 | 1.66× faster |
| frombuffer.writable | 1,024 elements | 198.5 | 119.5 | 1.66× faster |
| mod | 1,024 elements | 4,859.6 | 2,923.6 | 1.66× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,000.0 | 600.0 | 1.67× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,500.0 | 2,100.0 | 1.67× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,500.0 | 1.67× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,500.0 | 1.67× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,500.0 | 2,100.0 | 1.67× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,000.0 | 1,200.0 | 1.67× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,000.0 | 3,000.0 | 1.67× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,500.0 | 900.0 | 1.67× faster |
| Output reuse: expm1 | 8 × 3, float64 | 400.0 | 240.0 | 1.67× faster |
| Output reuse: abs | 512 × 3, float64 | 500.0 | 300.0 | 1.67× faster |
| Output reuse: remainder | 512 × 3, float64 | 7,455.0 | 4,470.0 | 1.67× faster |
| remainder | 1,024 elements | 4,896.0 | 2,935.1 | 1.67× faster |
| integer minimum | 1,024 elements, int64 | 422.2 | 252.8 | 1.67× faster |
| trunc | 1,024 elements | 387.5 | 232.0 | 1.67× faster |
| degrees | 3 elements | 228.8 | 136.8 | 1.67× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 478.3 | 285.7 | 1.67× faster |
| pow | 1,024 elements | 6,806.1 | 4,063.2 | 1.68× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 483.8 | 288.8 | 1.68× faster |
| left shift | 1,024 elements | 507.7 | 302.7 | 1.68× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,350.0 | 1,400.0 | 1.68× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,850.0 | 7,050.0 | 1.68× faster |
| Output reuse: sign | 8 × 3, float64 | 320.0 | 190.0 | 1.68× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,100.0 | 5,400.0 | 1.69× faster |
| floor divide | 3 elements | 251.6 | 149.2 | 1.69× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,700.0 | 1,600.0 | 1.69× faster |
| Output reuse: rint | 512 × 3, float64 | 490.0 | 290.0 | 1.69× faster |
| Output reuse: less equal | 512 × 3, float64 | 600.0 | 355.0 | 1.69× faster |
| frombuffer.writable | 3 elements | 202.0 | 119.5 | 1.69× faster |
| log1p | 1,024 elements | 4,977.5 | 2,943.0 | 1.69× faster |
| add | 3 elements | 254.1 | 150.2 | 1.69× faster |
| Output reuse: log10 | 8 × 3, float64 | 440.0 | 260.0 | 1.69× faster |
| bitwise xor | 1,024 elements | 483.6 | 285.4 | 1.69× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 3,900.0 | 2,300.0 | 1.70× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 390.0 | 230.0 | 1.70× faster |
| Output reuse: arcsin | 8 × 3, float64 | 390.0 | 230.0 | 1.70× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,700.0 | 1,000.0 | 1.70× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,400.0 | 2,000.0 | 1.70× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,400.0 | 2,000.0 | 1.70× faster |
| not equal | 1,024 elements | 449.2 | 263.8 | 1.70× faster |
| bitwise and | 1,024 elements | 488.7 | 286.9 | 1.70× faster |
| fabs | 3 elements | 249.0 | 146.0 | 1.71× faster |
| signbit | 1,024 elements | 349.0 | 204.0 | 1.71× faster |
| 2D vector addition | pre-existing rows | 266.3 | 155.5 | 1.71× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,600.0 | 2,100.0 | 1.71× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,600.0 | 2,100.0 | 1.71× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,000.0 | 7,000.0 | 1.71× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,400.0 | 1,400.0 | 1.71× faster |
| Output reuse: equal | 512 × 3, float64 | 600.0 | 350.0 | 1.71× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,500.0 | 6,700.0 | 1.72× faster |
| exp | 1,024 elements | 3,208.5 | 1,866.5 | 1.72× faster |
| take | 1,024 elements | 1,364.5 | 793.0 | 1.72× faster |
| Output reuse: negative | 8 × 3, float64 | 310.0 | 180.0 | 1.72× faster |
| fmax | 3 elements | 267.0 | 155.0 | 1.72× faster |
| right shift | 1,024 elements | 550.2 | 319.4 | 1.72× faster |
| square | 3 elements | 251.0 | 145.5 | 1.73× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,950.0 | 1,130.0 | 1.73× faster |
| square | 1,024 elements | 412.5 | 239.0 | 1.73× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,590.0 | 920.0 | 1.73× faster |
| fmin.different | 1,024 elements | 419.5 | 242.5 | 1.73× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,600.0 | 6,700.0 | 1.73× faster |
| copysign | 3 elements | 258.0 | 149.0 | 1.73× faster |
| operator.xor | 1,024 elements | 519.0 | 299.2 | 1.73× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,350.0 | 4,230.0 | 1.74× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,300.0 | 6,500.0 | 1.74× faster |
| operator.right shift | 1,024 elements | 576.9 | 331.8 | 1.74× faster |
| divide | 3 elements | 237.5 | 136.5 | 1.74× faster |
| Output reuse: expm1 | 512 × 3, float64 | 5,840.0 | 3,355.0 | 1.74× faster |
| Output reuse: less | 512 × 3, float64 | 610.0 | 350.0 | 1.74× faster |
| atleast 2d | 1,024 elements | 400.5 | 229.5 | 1.75× faster |
| Array method: flatten | 1,024 elements | 344.2 | 197.2 | 1.75× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,336.5 | 2,478.6 | 1.75× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,400.0 | 800.0 | 1.75× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,500.0 | 2,000.0 | 1.75× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,500.0 | 2,000.0 | 1.75× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,500.0 | 2,000.0 | 1.75× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,500.0 | 2,000.0 | 1.75× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,600.0 | 1.75× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,600.0 | 1.75× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,600.0 | 1.75× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,050.0 | 600.0 | 1.75× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,050.0 | 600.0 | 1.75× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,100.0 | 1,200.0 | 1.75× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 420.0 | 240.0 | 1.75× faster |
| 3D vector addition | pre-existing rows | 266.2 | 152.1 | 1.75× faster |
| operator.left shift | 1,024 elements | 548.7 | 313.5 | 1.75× faster |
| fmin | 3 elements | 268.0 | 153.0 | 1.75× faster |
| Output reuse: logical not | 512 × 3, float64 | 990.0 | 565.0 | 1.75× faster |
| integer maximum | 1,024 elements, int64 | 420.9 | 240.1 | 1.75× faster |
| operator.divmod | 3 elements | 567.8 | 322.9 | 1.76× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,100.0 | 2,900.0 | 1.76× faster |
| integer subtract | 1,024 elements, int64 | 496.3 | 281.0 | 1.77× faster |
| prod | 1,024 elements | 2,421.0 | 1,370.5 | 1.77× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,300.0 | 3,000.0 | 1.77× faster |
| Output reuse: negative | 512 × 3, float64 | 530.0 | 300.0 | 1.77× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 12,200.0 | 6,900.0 | 1.77× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 1,300.0 | 1.77× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 1,300.0 | 1.77× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,250.0 | 2,400.0 | 1.77× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,900.0 | 2,200.0 | 1.77× faster |
| integer operator.not equal | 1,024 elements, int64 | 460.1 | 259.5 | 1.77× faster |
| integer divmod | 3 elements, int64 | 536.9 | 302.6 | 1.77× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 221.8 | 125.0 | 1.77× faster |
| array split | 1,024 elements | 4,494.0 | 2,530.5 | 1.78× faster |
| Arguments: sort descending | 512 × 3, float64 | 7,335.0 | 4,130.0 | 1.78× faster |
| 2D vector component-wise multiplication | pre-existing rows | 265.6 | 149.5 | 1.78× faster |
| sin out | 8 elements | 320.0 | 180.0 | 1.78× faster |
| 3D vector subtraction | pre-existing rows | 264.8 | 148.9 | 1.78× faster |
| atleast 2d | 3 elements | 404.0 | 227.0 | 1.78× faster |
| 3D vector component-wise multiplication | pre-existing rows | 266.8 | 149.8 | 1.78× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 10,000.0 | 5,600.0 | 1.79× faster |
| rint | 1,024 elements | 381.5 | 213.5 | 1.79× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 11,800.0 | 6,600.0 | 1.79× faster |
| 2D vector subtraction | pre-existing rows | 267.3 | 149.2 | 1.79× faster |
| integer operator.multiply | 1,024 elements, int64 | 641.0 | 357.4 | 1.79× faster |
| Output reuse: greater | 512 × 3, float64 | 610.0 | 340.0 | 1.79× faster |
| logical or | 1,024 elements | 795.0 | 443.1 | 1.79× faster |
| integer multiply | 1,024 elements, int64 | 666.7 | 371.5 | 1.79× faster |
| Output reuse: take | 8 × 3, float64 | 1,150.0 | 640.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 900.0 | 500.0 | 1.80× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,600.0 | 2,000.0 | 1.80× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 10,100.0 | 5,600.0 | 1.80× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 10,100.0 | 5,600.0 | 1.80× faster |
| diagonal | 32 × 32 | 512.0 | 283.5 | 1.81× faster |
| ceil | 1,024 elements | 370.7 | 204.9 | 1.81× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,800.0 | 2,100.0 | 1.81× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,800.0 | 2,100.0 | 1.81× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,800.0 | 2,100.0 | 1.81× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,350.0 | 2,400.0 | 1.81× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 1,600.0 | 1.81× faster |
| sqrt out | 8 elements | 290.0 | 160.0 | 1.81× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 1,600.0 | 1.81× faster |
| Arguments: tobytes order | 8 × 3, float64 | 290.0 | 160.0 | 1.81× faster |
| logical xor | 3 elements | 260.1 | 143.3 | 1.82× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 890.0 | 490.0 | 1.82× faster |
| expm1 | 1,024 elements | 3,854.5 | 2,120.5 | 1.82× faster |
| diagonal | 1 × 3 | 514.5 | 283.0 | 1.82× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,000.0 | 1,100.0 | 1.82× faster |
| Output reuse: concatenate | 8 × 3, float64 | 600.0 | 330.0 | 1.82× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,100.0 | 2,800.0 | 1.82× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 10,200.0 | 5,600.0 | 1.82× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 565.0 | 310.0 | 1.82× faster |
| ndim | 3 elements | 159.5 | 87.5 | 1.82× faster |
| ndim | 1,024 elements | 159.5 | 87.5 | 1.82× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,100.0 | 1,700.0 | 1.82× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,100.0 | 1,700.0 | 1.82× faster |
| Output reuse: ceil | 8 × 3, float64 | 310.0 | 170.0 | 1.82× faster |
| Output reuse: rint | 8 × 3, float64 | 310.0 | 170.0 | 1.82× faster |
| Output reuse: isinf | 8 × 3, float64 | 310.0 | 170.0 | 1.82× faster |
| Output reuse: signbit | 8 × 3, float64 | 310.0 | 170.0 | 1.82× faster |
| Arguments: take wrap | 8 × 3, float64 | 840.0 | 460.0 | 1.83× faster |
| unique: return counts | 512 elements | 7,510.0 | 4,110.0 | 1.83× faster |
| Output reuse: clip | 512 × 3, float64 | 1,810.0 | 990.0 | 1.83× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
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
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| in-place bitwise xor | 1,024 elements | 1,100.0 | 600.0 | 1.83× faster |
| exp | 3 elements | 237.5 | 129.5 | 1.83× faster |
| true divide | 3 elements | 236.2 | 128.2 | 1.84× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,950.0 | 1,600.0 | 1.84× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 535.0 | 290.0 | 1.84× faster |
| integer negative | 1,024 elements, int64 | 352.2 | 190.8 | 1.85× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,400.0 | 1,300.0 | 1.85× faster |
| integer operator.subtract | 1,024 elements, int64 | 547.0 | 296.1 | 1.85× faster |
| rint | 3 elements | 230.0 | 124.5 | 1.85× faster |
| Array protocol: unpickle | 3 int64 elements | 2,625.1 | 1,420.4 | 1.85× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 28,150.0 | 15,210.0 | 1.85× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,400.0 | 1.86× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,400.0 | 1.86× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,400.0 | 1.86× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,400.0 | 1.86× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,400.0 | 1.86× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,300.0 | 700.0 | 1.86× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| Arguments: astype dtype | 8 × 3, float64 | 260.0 | 140.0 | 1.86× faster |
| Output reuse: not equal | 512 × 3, float64 | 650.0 | 350.0 | 1.86× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 540.0 | 290.0 | 1.86× faster |
| log10 | 3 elements | 243.0 | 130.5 | 1.86× faster |
| Output reuse: tan | 8 × 3, float64 | 410.0 | 220.0 | 1.86× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 11,000.0 | 5,900.0 | 1.86× faster |
| copy | 1,024 elements | 458.0 | 245.5 | 1.87× faster |
| logical and | 1,024 elements | 795.1 | 426.1 | 1.87× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 635.0 | 340.0 | 1.87× faster |
| arctan | 3 elements | 238.5 | 127.5 | 1.87× faster |
| log | 3 elements | 241.5 | 129.0 | 1.87× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 1,600.0 | 1.88× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,500.0 | 5,600.0 | 1.88× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,500.0 | 5,600.0 | 1.88× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,600.0 | 1.88× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,600.0 | 1.88× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,250.0 | 1,200.0 | 1.88× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,250.0 | 1,200.0 | 1.88× faster |
| Output reuse: sinh | 8 × 3, float64 | 450.0 | 240.0 | 1.88× faster |
| bincount | 1,024 elements | 1,250.0 | 666.5 | 1.88× faster |
| log2 | 3 elements | 241.0 | 128.5 | 1.88× faster |
| arcsin | 3 elements | 245.0 | 130.5 | 1.88× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,900.0 | 5,800.0 | 1.88× faster |
| integer divide | 1,024 elements, int64 | 1,257.4 | 668.5 | 1.88× faster |
| Output reuse: cos | 8 × 3, float64 | 395.0 | 210.0 | 1.88× faster |
| expm1 | 3 elements | 245.5 | 130.5 | 1.88× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,200.0 | 1,700.0 | 1.88× faster |
| Output reuse: abs | 8 × 3, float64 | 320.0 | 170.0 | 1.88× faster |
| Output reuse: sqrt | 8 × 3, float64 | 320.0 | 170.0 | 1.88× faster |
| Output reuse: floor | 8 × 3, float64 | 320.0 | 170.0 | 1.88× faster |
| Output reuse: isnan | 8 × 3, float64 | 320.0 | 170.0 | 1.88× faster |
| Output reuse: isfinite | 8 × 3, float64 | 320.0 | 170.0 | 1.88× faster |
| log1p | 3 elements | 246.0 | 130.5 | 1.89× faster |
| integer true divide | 1,024 elements, int64 | 1,263.6 | 670.2 | 1.89× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,000.0 | 2,650.0 | 1.89× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,700.0 | 900.0 | 1.89× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,300.0 | 2,800.0 | 1.89× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,300.0 | 2,800.0 | 1.89× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 530.0 | 280.0 | 1.89× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,600.0 | 1,900.0 | 1.89× faster |
| maximum | 3 elements | 245.7 | 129.6 | 1.90× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,200.0 | 5,900.0 | 1.90× faster |
| floor | 3 elements | 227.3 | 119.7 | 1.90× faster |
| where(condition): 1d | 512 elements | 1,140.0 | 600.0 | 1.90× faster |
| arctan2 | 3 elements | 255.9 | 134.6 | 1.90× faster |
| floor | 1,024 elements | 387.9 | 204.0 | 1.90× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,650.0 | 5,600.0 | 1.90× faster |
| frombuffer | 3 elements | 224.5 | 118.0 | 1.90× faster |
| negative | 1,024 elements | 375.1 | 196.9 | 1.91× faster |
| Output reuse: power | 8 × 3, float64 | 610.0 | 320.0 | 1.91× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 30,494.9 | 15,990.0 | 1.91× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,100.0 | 1.91× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,100.0 | 1,100.0 | 1.91× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,100.0 | 1.91× faster |
| in-place bitwise or | 1,024 elements | 1,050.0 | 550.0 | 1.91× faster |
| Output reuse: fmax | 512 × 3, float64 | 840.0 | 440.0 | 1.91× faster |
| Output reuse: fmin | 512 × 3, float64 | 840.0 | 440.0 | 1.91× faster |
| split | 1,024 elements | 5,036.0 | 2,637.0 | 1.91× faster |
| Array method: astype | 3 elements | 230.7 | 120.7 | 1.91× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,250.0 | 1,700.0 | 1.91× faster |
| logical not | 1,024 elements | 671.8 | 351.1 | 1.91× faster |
| arange | 3 elements | 288.8 | 150.8 | 1.92× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,900.0 | 3,600.0 | 1.92× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 1,200.0 | 1.92× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 1,200.0 | 1.92× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,400.0 | 1,250.0 | 1.92× faster |
| copy | 3 elements | 300.5 | 156.5 | 1.92× faster |
| frombuffer | 1,024 elements | 225.5 | 117.0 | 1.93× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,400.0 | 1.93× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,450.0 | 1.93× faster |
| log10 | 1,024 elements | 5,262.0 | 2,723.5 | 1.93× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,400.0 | 5,899.5 | 1.93× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,295.0 | 670.0 | 1.93× faster |
| Output reuse: vecdot | 8 × 3, float64 | 580.0 | 300.0 | 1.93× faster |
| unique with inverse indices | 512 elements, float64, reversed | 12,200.0 | 6,300.0 | 1.94× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,100.0 | 1,600.0 | 1.94× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 3,100.0 | 1,600.0 | 1.94× faster |
| Output reuse: invert | 8 × 3, int64 | 310.0 | 160.0 | 1.94× faster |
| integer pow | 1,024 elements, int64 | 1,492.9 | 769.9 | 1.94× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 12,050.0 | 6,200.0 | 1.94× faster |
| integer operator.power | 1,024 elements, int64 | 1,499.4 | 771.1 | 1.94× faster |
| abs | 1,024 elements | 363.5 | 186.9 | 1.94× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,300.0 | 5,800.0 | 1.95× faster |
| squeeze | 1 × 16 × 64 | 231.0 | 118.5 | 1.95× faster |
| integer less equal | 3 elements, int64 | 243.7 | 124.9 | 1.95× faster |
| Output reuse: arccos | 8 × 3, float64 | 410.0 | 210.0 | 1.95× faster |
| Output reuse: greater equal | 512 × 3, float64 | 645.0 | 330.0 | 1.95× faster |
| hypot | 3 elements | 242.9 | 124.2 | 1.96× faster |
| random.uniform | 1,024 elements | 4,866.5 | 2,485.5 | 1.96× faster |
| sinh | 3 elements | 250.0 | 127.5 | 1.96× faster |
| arcsinh | 3 elements | 253.0 | 129.0 | 1.96× faster |
| array split | 3 elements | 3,855.5 | 1,963.0 | 1.96× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,500.0 | 2,800.0 | 1.96× faster |
| Output reuse: floor divide | 8 × 3, float64 | 550.0 | 280.0 | 1.96× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 369.5 | 188.0 | 1.97× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 2,950.0 | 1,500.0 | 1.97× faster |
| Array method: min | 1,024 elements | 460.1 | 233.9 | 1.97× faster |
| isfinite | 1,024 elements | 428.5 | 217.5 | 1.97× faster |
| interp.periodic | 1,024 elements | 24,885.0 | 12,630.0 | 1.97× faster |
| Output reuse: positive | 8 × 3, float64 | 335.0 | 170.0 | 1.97× faster |
| greater | 3 elements | 249.0 | 126.1 | 1.97× faster |
| Output reuse: right shift | 512 × 3, int64 | 830.0 | 420.0 | 1.98× faster |
| Arguments: argsort descending | 512 × 3, float64 | 8,350.0 | 4,220.0 | 1.98× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 9,300.0 | 4,700.0 | 1.98× faster |
| Output reuse: tan | 512 × 3, float64 | 6,120.0 | 3,090.0 | 1.98× faster |
| logical and | 3 elements | 251.0 | 126.6 | 1.98× faster |
| column stack | 1,024 elements | 1,767.0 | 890.0 | 1.99× faster |
| Output reuse: exp | 512 × 3, float64 | 4,610.0 | 2,320.0 | 1.99× faster |
| bitwise or | 3 elements | 240.1 | 120.6 | 1.99× faster |
| integer pow | 3 elements, int64 | 238.3 | 119.5 | 1.99× faster |
| ceil | 3 elements | 219.5 | 109.9 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,199.5 | 1,600.0 | 2.00× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,800.0 | 3,400.0 | 2.00× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,600.0 | 2,300.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,300.0 | 1,650.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,200.0 | 1,600.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,500.0 | 2.00× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,040.0 | 520.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,300.0 | 650.0 | 2.00× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,200.0 | 1,600.0 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,000.0 | 500.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 550.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| less equal | 3 elements | 248.4 | 124.2 | 2.00× faster |
| in-place floor divide | 1,024 elements | 1,800.0 | 900.0 | 2.00× faster |
| in-place bitwise and | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise or | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise xor | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place left shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place right shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| Output reuse: sin | 8 × 3, float64 | 420.0 | 210.0 | 2.00× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 480.0 | 240.0 | 2.00× faster |
| Output reuse: fabs | 8 × 3, float64 | 320.0 | 160.0 | 2.00× faster |
| Output reuse: invert | 512 × 3, int64 | 600.0 | 300.0 | 2.00× faster |
| signbit | 3 elements | 249.0 | 124.5 | 2.00× faster |
| logical or | 3 elements | 262.3 | 131.0 | 2.00× faster |
| bitwise xor | 3 elements | 252.3 | 125.8 | 2.01× faster |
| linalg.norm | 1,024 elements | 1,267.0 | 631.2 | 2.01× faster |
| integer operator.add | 1,024 elements, int64 | 503.5 | 250.7 | 2.01× faster |
| Array method: max | 1,024 elements | 467.4 | 232.6 | 2.01× faster |
| integer operator.negative | 1,024 elements, int64 | 376.7 | 187.3 | 2.01× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 30,720.0 | 15,240.0 | 2.02× faster |
| minimum | 3 elements | 254.5 | 126.2 | 2.02× faster |
| integer not equal | 3 elements, int64 | 240.7 | 119.3 | 2.02× faster |
| trunc | 3 elements | 285.5 | 141.5 | 2.02× faster |
| isfinite | 3 elements | 254.5 | 126.0 | 2.02× faster |
| bitwise and | 3 elements | 241.5 | 119.5 | 2.02× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 9,500.0 | 4,700.0 | 2.02× faster |
| Output reuse: left shift | 512 × 3, int64 | 830.0 | 410.0 | 2.02× faster |
| Output reuse: log10 | 512 × 3, float64 | 7,570.0 | 3,730.0 | 2.03× faster |
| equal | 3 elements | 260.4 | 128.3 | 2.03× faster |
| fmin.different | 3 elements | 239.5 | 118.0 | 2.03× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 670.0 | 330.0 | 2.03× faster |
| integer add | 1,024 elements, int64 | 481.8 | 237.3 | 2.03× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,286.0 | 632.7 | 2.03× faster |
| integer power | 1,024 elements, int64 | 1,564.9 | 769.7 | 2.03× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,200.0 | 6,000.0 | 2.03× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,000.0 | 5,900.0 | 2.03× faster |
| integer greater equal | 3 elements, int64 | 243.4 | 119.6 | 2.04× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,850.0 | 1,400.0 | 2.04× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,850.0 | 1,400.0 | 2.04× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,850.0 | 1,400.0 | 2.04× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,850.0 | 1,400.0 | 2.04× faster |
| integer floor divide | 3 elements, int64 | 257.8 | 126.6 | 2.04× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 5,450.0 | 2.04× faster |
| absolute | 1,024 elements | 381.4 | 187.1 | 2.04× faster |
| integer equal | 3 elements, int64 | 246.2 | 120.6 | 2.04× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,450.0 | 1,200.0 | 2.04× faster |
| integer subtract | 3 elements, int64 | 244.0 | 119.5 | 2.04× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 900.0 | 440.0 | 2.05× faster |
| Output reuse: cos | 512 × 3, float64 | 5,810.0 | 2,840.0 | 2.05× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 32,810.0 | 15,995.0 | 2.05× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 11,900.0 | 5,800.0 | 2.05× faster |
| normalize | 1,024 elements | 1,986.4 | 968.1 | 2.05× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,900.0 | 1,900.0 | 2.05× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,900.0 | 1,900.0 | 2.05× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,800.0 | 2.06× faster |
| Output reuse: remainder | 8 × 3, float64 | 555.0 | 270.0 | 2.06× faster |
| isnan | 3 elements | 256.5 | 124.5 | 2.06× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,395.0 | 1,160.0 | 2.06× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,100.0 | 1,500.0 | 2.07× faster |
| isscalar | 3 elements | 538.5 | 260.5 | 2.07× faster |
| integer mod | 3 elements, int64 | 242.4 | 117.2 | 2.07× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,000.0 | 5,800.0 | 2.07× faster |
| sin | 3 elements | 227.4 | 109.9 | 2.07× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 890.0 | 430.0 | 2.07× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,800.0 | 2,800.0 | 2.07× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,900.0 | 1,400.0 | 2.07× faster |
| isinf | 3 elements | 258.0 | 124.5 | 2.07× faster |
| integer greater | 3 elements, int64 | 255.1 | 123.0 | 2.07× faster |
| Output reuse: logical and | 512 × 3, float64 | 1,930.0 | 930.0 | 2.08× faster |
| invert | 3 elements | 214.4 | 103.3 | 2.08× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,250.0 | 5,900.0 | 2.08× faster |
| isscalar | 1,024 elements | 535.0 | 257.5 | 2.08× faster |
| left shift | 3 elements | 246.7 | 118.5 | 2.08× faster |
| 2D vector component-wise division | pre-existing rows | 259.7 | 124.7 | 2.08× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,250.0 | 600.0 | 2.08× faster |
| 3D vector component-wise division | pre-existing rows | 262.8 | 126.1 | 2.08× faster |
| Array protocol: pickle | 3 int64 elements | 4,082.8 | 1,958.3 | 2.08× faster |
| integer remainder | 3 elements, int64 | 255.5 | 122.5 | 2.09× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 11,700.0 | 5,600.0 | 2.09× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,850.0 | 2,800.0 | 2.09× faster |
| integer power | 3 elements, int64 | 248.8 | 119.0 | 2.09× faster |
| split | 3 elements | 4,360.0 | 2,082.5 | 2.09× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,350.0 | 1,600.0 | 2.09× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,445.0 | 690.0 | 2.09× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,400.0 | 2,100.0 | 2.10× faster |
| integer add | 3 elements, int64 | 242.1 | 115.4 | 2.10× faster |
| not equal | 3 elements | 259.6 | 123.7 | 2.10× faster |
| less | 3 elements | 257.8 | 122.8 | 2.10× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,050.0 | 500.0 | 2.10× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,050.0 | 500.0 | 2.10× faster |
| in-place right shift | 1,024 elements | 1,050.0 | 500.0 | 2.10× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 420.0 | 200.0 | 2.10× faster |
| greater equal | 3 elements | 260.7 | 124.1 | 2.10× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 2,950.0 | 1,400.0 | 2.11× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,800.0 | 1,800.0 | 2.11× faster |
| Output reuse: sin | 512 × 3, float64 | 6,185.0 | 2,925.0 | 2.11× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,750.0 | 1,300.0 | 2.12× faster |
| tan | 3 elements | 228.6 | 108.0 | 2.12× faster |
| empty like | 1,024 elements | 249.0 | 117.5 | 2.12× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,060.0 | 500.0 | 2.12× faster |
| Output reuse: left shift | 8 × 3, int64 | 530.0 | 250.0 | 2.12× faster |
| Output reuse: right shift | 8 × 3, int64 | 530.0 | 250.0 | 2.12× faster |
| integer less | 3 elements, int64 | 259.9 | 122.5 | 2.12× faster |
| cos | 3 elements | 220.5 | 103.8 | 2.12× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,400.0 | 1,600.0 | 2.12× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,700.0 | 5,500.0 | 2.13× faster |
| right shift | 3 elements | 254.4 | 119.5 | 2.13× faster |
| positive | 3 elements | 222.1 | 104.3 | 2.13× faster |
| arccos | 3 elements | 220.4 | 103.4 | 2.13× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,200.0 | 1,500.0 | 2.13× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,200.0 | 1,500.0 | 2.13× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,400.0 | 2.14× faster |
| tan | 1,024 elements | 4,375.6 | 2,039.4 | 2.15× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,400.0 | 2,050.0 | 2.15× faster |
| size | 3 elements | 196.5 | 91.5 | 2.15× faster |
| logical not | 3 elements | 220.1 | 102.4 | 2.15× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,950.0 | 2,300.0 | 2.15× faster |
| bitwise not | 3 elements | 213.4 | 99.1 | 2.15× faster |
| Output reuse: take | 512 × 3, float64 | 2,175.0 | 1,010.0 | 2.15× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,800.0 | 1,300.0 | 2.15× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,595.0 | 740.0 | 2.16× faster |
| bitwise invert | 3 elements | 224.9 | 104.3 | 2.16× faster |
| integer maximum | 3 elements, int64 | 238.8 | 110.7 | 2.16× faster |
| size | 1,024 elements | 198.0 | 91.5 | 2.16× faster |
| integer negative | 3 elements, int64 | 215.3 | 99.4 | 2.17× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,300.0 | 600.0 | 2.17× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,300.0 | 600.0 | 2.17× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,300.0 | 600.0 | 2.17× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,300.0 | 600.0 | 2.17× faster |
| 3D vector absolute value | pre-existing rows | 219.1 | 100.9 | 2.17× faster |
| integer operator.power | 3 elements, int64 | 260.3 | 119.7 | 2.17× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,700.0 | 1,700.0 | 2.18× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,800.0 | 4,500.0 | 2.18× faster |
| operator.left shift | 3 elements | 274.0 | 125.8 | 2.18× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,050.0 | 1,400.0 | 2.18× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,800.0 | 2,200.0 | 2.18× faster |
| empty like | 3 elements | 256.0 | 117.0 | 2.19× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,850.0 | 1,300.0 | 2.19× faster |
| sign | 3 elements | 227.6 | 103.8 | 2.19× faster |
| integer positive | 3 elements, int64 | 217.5 | 99.1 | 2.19× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,300.0 | 1,500.0 | 2.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| in-place bitwise and | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| in-place left shift | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| operator.floordiv | 3 elements | 265.1 | 120.4 | 2.20× faster |
| integer positive | 1,024 elements, int64 | 454.4 | 205.1 | 2.22× faster |
| integer operator.not equal | 3 elements, int64 | 266.5 | 120.2 | 2.22× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,020.0 | 460.0 | 2.22× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,000.0 | 1,350.0 | 2.22× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,000.0 | 450.0 | 2.22× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,000.0 | 450.0 | 2.22× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 400.0 | 180.0 | 2.22× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,800.0 | 4,400.0 | 2.23× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,700.0 | 5,700.0 | 2.23× faster |
| integer operator.greater | 3 elements, int64 | 266.2 | 119.4 | 2.23× faster |
| sqrt | 3 elements | 210.6 | 94.3 | 2.23× faster |
| integer operator.less | 3 elements, int64 | 267.8 | 119.9 | 2.23× faster |
| integer operator.equal | 3 elements, int64 | 267.2 | 119.6 | 2.23× faster |
| integer absolute | 3 elements, int64 | 215.0 | 96.1 | 2.24× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,100.0 | 5,400.0 | 2.24× faster |
| operator.xor | 3 elements | 287.6 | 128.3 | 2.24× faster |
| integer operator.bitwise or | 3 elements, int64 | 267.7 | 119.4 | 2.24× faster |
| integer operator.bitwise and | 3 elements, int64 | 282.0 | 125.7 | 2.24× faster |
| integer multiply | 3 elements, int64 | 268.2 | 119.4 | 2.25× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,500.0 | 2,000.0 | 2.25× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| Output reuse: multiply | 8 × 3, float64 | 450.0 | 200.0 | 2.25× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,400.0 | 5,500.0 | 2.25× faster |
| column stack | 3 elements | 1,181.5 | 523.5 | 2.26× faster |
| copysign | 1,024 elements | 703.5 | 311.5 | 2.26× faster |
| integer abs | 3 elements, int64 | 215.8 | 95.4 | 2.26× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,400.0 | 1,500.0 | 2.27× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,500.0 | 2.27× faster |
| operator.right shift | 3 elements | 267.8 | 117.9 | 2.27× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,000.0 | 4,400.0 | 2.27× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,000.0 | 4,400.0 | 2.27× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,550.0 | 2,000.0 | 2.27× faster |
| integer minimum | 3 elements, int64 | 251.4 | 110.5 | 2.28× faster |
| integer operator.greater equal | 3 elements, int64 | 277.9 | 121.9 | 2.28× faster |
| integer operator.remainder | 3 elements, int64 | 264.7 | 115.9 | 2.28× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,400.0 | 2.29× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,200.0 | 1,400.0 | 2.29× faster |
| 2D vector absolute value | pre-existing rows | 227.8 | 99.6 | 2.29× faster |
| integer operator.negative | 3 elements, int64 | 234.3 | 102.4 | 2.29× faster |
| integer absolute | 1,024 elements, int64 | 433.1 | 188.9 | 2.29× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,900.0 | 1,700.0 | 2.29× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,900.0 | 1,700.0 | 2.29× faster |
| integer operator.less equal | 3 elements, int64 | 275.6 | 119.9 | 2.30× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 11,500.0 | 5,000.0 | 2.30× faster |
| Output reuse: add | 8 × 3, float64 | 460.0 | 200.0 | 2.30× faster |
| Output reuse: divide | 8 × 3, float64 | 460.0 | 200.0 | 2.30× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 13,400.0 | 5,800.0 | 2.31× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,790.0 | 1,205.0 | 2.32× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 440.0 | 190.0 | 2.32× faster |
| abs | 3 elements | 220.6 | 95.2 | 2.32× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 11,600.0 | 5,000.0 | 2.32× faster |
| sin | 1,024 elements | 3,924.3 | 1,690.8 | 2.32× faster |
| absolute | 3 elements | 219.7 | 94.6 | 2.32× faster |
| vstack | 1,024 elements | 1,737.0 | 747.5 | 2.32× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,000.0 | 4,300.0 | 2.33× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,400.0 | 600.0 | 2.33× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,100.0 | 900.0 | 2.33× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,100.0 | 900.0 | 2.33× faster |
| integer abs | 1,024 elements, int64 | 440.5 | 188.4 | 2.34× faster |
| arcsinh | 1,024 elements | 6,868.5 | 2,937.0 | 2.34× faster |
| bitwise not | 1,024 elements | 439.9 | 188.0 | 2.34× faster |
| Output reuse: subtract | 8 × 3, float64 | 470.0 | 200.0 | 2.35× faster |
| Output reuse: stack | 512 × 3, float64 | 4,990.0 | 2,120.0 | 2.35× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,400.0 | 2.36× faster |
| integer operator.subtract | 3 elements, int64 | 265.4 | 112.4 | 2.36× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 9,700.0 | 4,100.0 | 2.37× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,500.0 | 1,900.0 | 2.37× faster |
| integer operator.absolute | 3 elements, int64 | 232.7 | 98.2 | 2.37× faster |
| unravel index | 3 elements | 506.5 | 213.5 | 2.37× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,800.0 | 1,600.0 | 2.38× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,800.0 | 1,600.0 | 2.38× faster |
| integer operator.invert | 3 elements, int64 | 231.3 | 97.3 | 2.38× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,450.0 | 1,450.0 | 2.38× faster |
| bitwise invert | 1,024 elements | 449.9 | 189.0 | 2.38× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,100.0 | 1,300.0 | 2.38× faster |
| integer operator.positive | 1,024 elements, int64 | 471.7 | 197.6 | 2.39× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,690.0 | 3,220.0 | 2.39× faster |
| Array method: min | 3 elements | 365.9 | 153.1 | 2.39× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,530.0 | 640.0 | 2.39× faster |
| integer operator.add | 3 elements, int64 | 272.9 | 114.1 | 2.39× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,200.0 | 500.0 | 2.40× faster |
| result type | 1,024 elements | 166.2 | 69.2 | 2.40× faster |
| result type | 3 elements | 167.0 | 69.2 | 2.41× faster |
| 2D vector unary plus | pre-existing rows | 236.5 | 97.9 | 2.42× faster |
| negative | 3 elements | 226.2 | 93.6 | 2.42× faster |
| Output reuse: fmax | 8 × 3, float64 | 460.0 | 190.0 | 2.42× faster |
| Output reuse: fmin | 8 × 3, float64 | 460.0 | 190.0 | 2.42× faster |
| Arguments: tobytes order | 512 × 3, float64 | 800.0 | 330.0 | 2.42× faster |
| 3D vector unary plus | pre-existing rows | 238.4 | 98.3 | 2.43× faster |
| diag | 32 elements | 964.0 | 397.0 | 2.43× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 700.0 | 2.43× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,400.0 | 2.43× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,400.0 | 2.43× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,400.0 | 2.43× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,400.0 | 2.43× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 1,700.0 | 700.0 | 2.43× faster |
| Output reuse: hypot | 8 × 3, float64 | 535.0 | 220.0 | 2.43× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,020.0 | 830.0 | 2.43× faster |
| searchsorted | 1,024 elements | 9,164.5 | 3,764.0 | 2.43× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 9,500.0 | 3,900.0 | 2.44× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,900.0 | 1,600.0 | 2.44× faster |
| integer operator.positive | 3 elements, int64 | 237.1 | 97.2 | 2.44× faster |
| repeat | 1,024 elements | 1,857.0 | 760.5 | 2.44× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,200.0 | 900.0 | 2.44× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,100.0 | 450.0 | 2.44× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,100.0 | 450.0 | 2.44× faster |
| invert | 1,024 elements | 466.6 | 190.8 | 2.45× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,700.0 | 1,100.0 | 2.45× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,430.0 | 990.0 | 2.45× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 13,550.0 | 5,500.0 | 2.46× faster |
| integer operator.multiply | 3 elements, int64 | 288.4 | 117.0 | 2.46× faster |
| Output reuse: round | 8 × 3, float64 | 790.0 | 320.0 | 2.47× faster |
| Array method: max | 3 elements | 362.8 | 146.9 | 2.47× faster |
| Array method: prod | 3 elements | 455.0 | 184.0 | 2.47× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 470.0 | 190.0 | 2.47× faster |
| Output reuse: minimum | 8 × 3, float64 | 470.0 | 190.0 | 2.47× faster |
| unravel index | 1,024 elements | 1,788.0 | 722.5 | 2.47× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,610.0 | 650.0 | 2.48× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,290.0 | 520.0 | 2.48× faster |
| nonzero | 3 elements | 411.0 | 165.5 | 2.48× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,200.0 | 4,100.0 | 2.49× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,200.0 | 4,900.0 | 2.49× faster |
| integer operator.invert | 1,024 elements, int64 | 460.6 | 184.9 | 2.49× faster |
| array equiv | 1,024 elements | 1,335.5 | 535.5 | 2.49× faster |
| integer operator.absolute | 1,024 elements, int64 | 459.9 | 184.0 | 2.50× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 4,000.0 | 1,600.0 | 2.50× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 4,000.0 | 1,600.0 | 2.50× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,000.0 | 2,400.0 | 2.50× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,500.0 | 1,000.0 | 2.50× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,000.0 | 4,000.0 | 2.50× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,250.0 | 4,900.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 750.0 | 300.0 | 2.50× faster |
| bool | scalar 3 | 182.0 | 72.5 | 2.51× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,050.0 | 4,000.0 | 2.51× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,110.0 | 440.0 | 2.52× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,100.0 | 4,000.0 | 2.52× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,400.0 | 950.0 | 2.53× faster |
| Output reuse: maximum | 8 × 3, float64 | 480.0 | 190.0 | 2.53× faster |
| Output reuse: copysign | 8 × 3, float64 | 455.0 | 180.0 | 2.53× faster |
| vstack | 3 elements | 1,314.0 | 518.5 | 2.53× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,300.0 | 1,300.0 | 2.54× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,300.0 | 1,300.0 | 2.54× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,100.0 | 2.55× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,120.0 | 440.0 | 2.55× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,120.0 | 440.0 | 2.55× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,860.0 | 730.0 | 2.55× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 7,150.0 | 2,800.0 | 2.55× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 900.0 | 2.56× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 900.0 | 2.56× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,300.0 | 900.0 | 2.56× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,300.0 | 900.0 | 2.56× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 2,050.0 | 800.0 | 2.56× faster |
| where(condition): 2d | 512 × 2 | 4,135.0 | 1,610.0 | 2.57× faster |
| bool | scalar 1,024 | 187.5 | 73.0 | 2.57× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,800.0 | 700.0 | 2.57× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 700.0 | 2.57× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,800.0 | 700.0 | 2.57× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,600.0 | 4,900.0 | 2.57× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,400.0 | 2.57× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,400.0 | 2.57× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,400.0 | 2.57× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,800.0 | 700.0 | 2.57× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,650.0 | 4,900.0 | 2.58× faster |
| 2D vector negation | pre-existing rows | 237.3 | 91.6 | 2.59× faster |
| diag | 3 elements | 753.5 | 290.0 | 2.60× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,170.0 | 835.0 | 2.60× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,600.0 | 1,000.0 | 2.60× faster |
| shape | 3 elements | 181.0 | 69.5 | 2.60× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,120.0 | 430.0 | 2.60× faster |
| 3D vector negation | pre-existing rows | 241.5 | 92.7 | 2.61× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 10,700.0 | 4,100.0 | 2.61× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,200.0 | 3,900.0 | 2.62× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,300.0 | 2.62× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,450.0 | 1,700.0 | 2.62× faster |
| shape | 1,024 elements | 182.0 | 69.5 | 2.62× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,645.0 | 1,390.0 | 2.62× faster |
| reshape | 1,024 elements | 506.5 | 193.0 | 2.62× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 4,200.0 | 1,600.0 | 2.62× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 800.0 | 2.62× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,100.0 | 800.0 | 2.62× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,050.0 | 400.0 | 2.62× faster |
| sinh | 1,024 elements | 6,429.5 | 2,446.5 | 2.63× faster |
| cos | 1,024 elements | 4,381.6 | 1,659.5 | 2.64× faster |
| Array method: any | 3 elements | 711.5 | 269.0 | 2.64× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,770.0 | 1,425.0 | 2.65× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,170.0 | 820.0 | 2.65× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 10,540.0 | 3,980.0 | 2.65× faster |
| variable-count repeat | 512 elements, float64, reversed | 10,600.0 | 4,000.0 | 2.65× faster |
| around.decimals | 3 elements | 1,655.5 | 624.5 | 2.65× faster |
| full | 1,024 elements | 775.5 | 292.5 | 2.65× faster |
| array equal | 1,024 elements | 1,182.5 | 445.5 | 2.65× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,260.0 | 850.0 | 2.66× faster |
| ones | 1,024 elements | 818.4 | 307.6 | 2.66× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,000.0 | 2,250.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,400.0 | 900.0 | 2.67× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,050.0 | 2.67× faster |
| Arguments: index range | 512 × 3, float64 | 17,060.0 | 6,370.0 | 2.68× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,100.0 | 410.0 | 2.68× faster |
| transpose | 16 × 64 | 313.0 | 116.5 | 2.69× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,855.0 | 690.0 | 2.69× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,700.0 | 1,000.0 | 2.70× faster |
| Output reuse: equal | 8 × 3, float64 | 460.0 | 170.0 | 2.71× faster |
| variable-count repeat | 512 elements, int64, reversed | 11,100.0 | 4,100.0 | 2.71× faster |
| eye | 32 × 32 | 1,080.0 | 398.5 | 2.71× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| eye | 2 × 2 | 780.5 | 287.0 | 2.72× faster |
| Arguments: reshape copy | 8 × 3, float64 | 790.0 | 290.0 | 2.72× faster |
| round.decimals | 3 elements | 1,671.0 | 612.5 | 2.73× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 3,960.0 | 1,450.0 | 2.73× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,100.0 | 1,500.0 | 2.73× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,260.0 | 460.0 | 2.74× faster |
| transpose | 1 × 3 | 310.5 | 113.0 | 2.75× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,200.0 | 800.0 | 2.75× faster |
| divmod | 3 elements | 573.2 | 207.9 | 2.76× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 10,500.0 | 3,800.0 | 2.76× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 10,500.0 | 3,800.0 | 2.76× faster |
| Output reuse: not equal | 8 × 3, float64 | 470.0 | 170.0 | 2.76× faster |
| Output reuse: less | 8 × 3, float64 | 470.0 | 170.0 | 2.76× faster |
| Output reuse: less equal | 8 × 3, float64 | 470.0 | 170.0 | 2.76× faster |
| Output reuse: greater equal | 8 × 3, float64 | 470.0 | 170.0 | 2.76× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 13,050.0 | 4,700.0 | 2.78× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,500.0 | 900.0 | 2.78× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,500.0 | 900.0 | 2.78× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,500.0 | 900.0 | 2.78× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,500.0 | 4,500.0 | 2.78× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 308.5 | 111.0 | 2.78× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,950.0 | 700.0 | 2.79× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,950.0 | 700.0 | 2.79× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,950.0 | 700.0 | 2.79× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,550.0 | 4,500.0 | 2.79× faster |
| array equiv | 3 elements | 1,078.0 | 386.0 | 2.79× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 10,700.0 | 3,800.0 | 2.82× faster |
| full like | 1,024 elements | 907.0 | 322.0 | 2.82× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,700.0 | 4,500.0 | 2.82× faster |
| Output reuse: greater | 8 × 3, float64 | 480.0 | 170.0 | 2.82× faster |
| Arguments: unique equal nan | 512 elements | 7,315.0 | 2,590.0 | 2.82× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,550.0 | 900.0 | 2.83× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,300.0 | 5,400.0 | 2.83× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,400.0 | 2,250.0 | 2.84× faster |
| stack | 1,024 elements | 1,780.1 | 625.0 | 2.85× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,850.0 | 1,000.0 | 2.85× faster |
| outer | 1,024 elements | 6,540.5 | 2,292.0 | 2.85× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| all | 1,024 elements | 1,274.8 | 445.7 | 2.86× faster |
| Arguments: interp period | 512 elements | 9,530.0 | 3,330.0 | 2.86× faster |
| Output reuse: positive | 512 × 3, float64 | 860.0 | 300.0 | 2.87× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,200.0 | 5,300.0 | 2.87× faster |
| nanmax | 1,024 elements, finite/NaN | 1,770.5 | 616.0 | 2.87× faster |
| nonzero | 1,024 elements | 2,287.5 | 795.5 | 2.88× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,350.0 | 2,200.0 | 2.89× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,350.0 | 2,200.0 | 2.89× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 900.0 | 2.89× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,255.0 | 780.0 | 2.89× faster |
| Output reuse: sum | 512 × 3, float64 | 4,985.0 | 1,720.0 | 2.90× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 1,000.0 | 2.90× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,400.0 | 2,200.0 | 2.91× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,950.0 | 1,700.0 | 2.91× faster |
| Output reuse: stack | 8 × 3, float64 | 1,750.0 | 600.0 | 2.92× faster |
| count nonzero | 3 elements | 227.5 | 78.0 | 2.92× faster |
| diff | 1,024 elements | 1,631.5 | 559.0 | 2.92× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 15,200.0 | 5,200.0 | 2.92× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,500.0 | 5,300.0 | 2.92× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,050.0 | 700.0 | 2.93× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,050.0 | 700.0 | 2.93× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 385.5 | 131.6 | 2.93× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,450.0 | 2,200.0 | 2.93× faster |
| Array protocol: iter | 3 int64 elements | 439.5 | 149.8 | 2.93× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,850.0 | 5,400.0 | 2.94× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,350.0 | 800.0 | 2.94× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,500.0 | 850.0 | 2.94× faster |
| Output reuse: sinh | 512 × 3, float64 | 9,750.0 | 3,300.0 | 2.95× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,800.0 | 2,300.0 | 2.96× faster |
| intp | scalar 1,024 | 216.0 | 73.0 | 2.96× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,850.0 | 1,300.0 | 2.96× faster |
| sort | 3 elements, non-monotonic | 571.5 | 192.5 | 2.97× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 15,500.0 | 5,200.0 | 2.98× faster |
| nanmin | 1,024 elements, finite/NaN | 1,831.0 | 614.0 | 2.98× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,820.0 | 610.0 | 2.98× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,900.0 | 1,300.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,900.0 | 2,300.0 | 3.00× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,900.0 | 2,300.0 | 3.00× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,700.0 | 900.0 | 3.00× faster |
| trace | 32 × 32 | 771.0 | 257.0 | 3.00× faster |
| Output reuse: std | 512 × 3, float64 | 14,815.0 | 4,895.0 | 3.03× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,150.0 | 4,000.0 | 3.04× faster |
| squared distance | 1,024 elements | 1,307.0 | 430.1 | 3.04× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,400.0 | 2,100.0 | 3.05× faster |
| intp | scalar 3 | 221.0 | 72.5 | 3.05× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,750.0 | 900.0 | 3.06× faster |
| reshape | 3 elements | 533.5 | 174.5 | 3.06× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,750.0 | 2,200.0 | 3.07× faster |
| int64 | scalar 3 | 222.5 | 72.5 | 3.07× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,400.0 | 3.07× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,400.0 | 3.07× faster |
| fliplr | 1,024 elements | 272.0 | 88.5 | 3.07× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 650.0 | 3.08× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,000.0 | 1,300.0 | 3.08× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| flatnonzero | 1,024 elements | 2,637.5 | 857.0 | 3.08× faster |
| array equal | 3 elements | 906.5 | 294.0 | 3.08× faster |
| isneginf | 1,024 elements | 1,145.0 | 370.5 | 3.09× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,400.0 | 1,100.0 | 3.09× faster |
| Arguments: std correction | 512 × 3, float64 | 14,775.0 | 4,775.0 | 3.09× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,610.0 | 520.0 | 3.10× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 12,400.0 | 4,000.0 | 3.10× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,140.0 | 690.0 | 3.10× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,200.0 | 4,900.0 | 3.10× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,149.5 | 2,300.0 | 3.11× faster |
| Array method: sum | 1,024 elements | 552.1 | 177.6 | 3.11× faster |
| Output reuse: clip | 8 × 3, float64 | 1,495.0 | 480.0 | 3.11× faster |
| int64 | scalar 1,024 | 223.0 | 71.5 | 3.12× faster |
| Array protocol: iter | 1,024 int64 elements | 21,770.0 | 6,976.9 | 3.12× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,400.0 | 2,050.0 | 3.12× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,450.0 | 1,100.0 | 3.14× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,450.0 | 1,100.0 | 3.14× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,900.0 | 2,200.0 | 3.14× faster |
| trace | 1 × 3 | 765.5 | 244.0 | 3.14× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,200.0 | 700.0 | 3.14× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 4,400.0 | 1,400.0 | 3.14× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 4,400.0 | 1,400.0 | 3.14× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,140.0 | 680.0 | 3.15× faster |
| Arguments: full like shape | 8 × 3, float64 | 850.0 | 270.0 | 3.15× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,300.0 | 2,000.0 | 3.15× faster |
| Arguments: index range | 8 × 3, float64 | 1,450.0 | 460.0 | 3.15× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,050.0 | 650.0 | 3.15× faster |
| stack | 3 elements | 1,326.0 | 420.1 | 3.16× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,800.0 | 2,150.0 | 3.16× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,900.0 | 600.0 | 3.17× faster |
| Arguments: std ddof | 512 × 3, float64 | 14,955.0 | 4,720.0 | 3.17× faster |
| Array protocol: reversed | 1,024 int64 elements | 22,718.0 | 7,166.3 | 3.17× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,300.0 | 2,300.0 | 3.17× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 850.0 | 3.18× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,750.0 | 550.0 | 3.18× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,700.0 | 2,100.0 | 3.19× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,700.0 | 2,100.0 | 3.19× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,000.0 | 4,700.0 | 3.19× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 16,300.0 | 5,100.0 | 3.20× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,400.0 | 2,000.0 | 3.20× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,400.0 | 2,000.0 | 3.20× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,400.0 | 2,000.0 | 3.20× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,920.0 | 600.0 | 3.20× faster |
| random.randint | 1,024 elements | 8,799.5 | 2,748.5 | 3.20× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,500.0 | 1,399.5 | 3.22× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,400.0 | 2,300.0 | 3.22× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,900.0 | 900.0 | 3.22× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 900.0 | 3.22× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 900.0 | 3.22× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,800.0 | 4,900.0 | 3.22× faster |
| Array protocol: repr | 1,024 int64 elements | 17,685.5 | 5,450.0 | 3.25× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 513.4 | 158.0 | 3.25× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,950.0 | 600.0 | 3.25× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,900.0 | 1,200.0 | 3.25× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,250.0 | 1,000.0 | 3.25× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,130.0 | 655.0 | 3.25× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,050.0 | 630.0 | 3.25× faster |
| frombuffer.offset | 1,024 elements | 420.0 | 129.0 | 3.26× faster |
| frombuffer.offset | 3 elements | 420.5 | 129.0 | 3.26× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,350.0 | 2,250.0 | 3.27× faster |
| matmul | 3 elements | 472.6 | 144.6 | 3.27× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,200.0 | 2,200.0 | 3.27× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,050.0 | 320.0 | 3.28× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,050.0 | 320.0 | 3.28× faster |
| fliplr | 3 elements | 290.5 | 88.5 | 3.28× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,900.0 | 2,100.0 | 3.29× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,250.0 | 380.0 | 3.29× faster |
| broadcast arrays | 3 elements | 907.0 | 275.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,000.0 | 3.30× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,790.0 | 540.0 | 3.31× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,300.0 | 1,900.0 | 3.32× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 630.0 | 190.0 | 3.32× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,300.0 | 2,200.0 | 3.32× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 502.2 | 151.3 | 3.32× faster |
| flatnonzero | 3 elements | 759.5 | 228.0 | 3.33× faster |
| Array method: any | 1,024 elements | 878.0 | 263.5 | 3.33× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,999.5 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,000.0 | 1,200.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,000.0 | 900.0 | 3.33× faster |
| broadcast arrays | 1,024 elements | 921.0 | 275.5 | 3.34× faster |
| positive | 1,024 elements | 637.9 | 190.7 | 3.35× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 515.3 | 153.7 | 3.35× faster |
| Arguments: std dtype | 512 × 3, float64 | 15,820.0 | 4,710.0 | 3.36× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,050.0 | 610.0 | 3.36× faster |
| cumprod | 1,024 elements | 4,455.2 | 1,320.1 | 3.37× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 800.0 | 3.38× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 650.0 | 3.38× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 508.6 | 149.9 | 3.39× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,400.0 | 1,000.0 | 3.40× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,110.0 | 620.0 | 3.40× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,150.0 | 2,100.0 | 3.40× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,050.0 | 600.0 | 3.42× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,050.0 | 600.0 | 3.42× faster |
| 2D vector addition | indexed row, tuple as left operand | 509.9 | 149.2 | 3.42× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,500.0 | 1,900.0 | 3.42× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,400.0 | 700.0 | 3.43× faster |
| 3D vector addition | indexed row, tuple as right operand | 535.4 | 155.5 | 3.44× faster |
| ix  | 1,024 elements | 1,667.1 | 484.1 | 3.44× faster |
| linspace: dtype=float64 | 512 samples | 3,485.0 | 1,010.0 | 3.45× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 534.5 | 154.9 | 3.45× faster |
| Array method: sum | 3 elements | 368.4 | 106.7 | 3.45× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 550.0 | 3.45× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 550.0 | 3.45× faster |
| random.rand | 3 elements | 434.5 | 125.5 | 3.46× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,835.0 | 530.0 | 3.46× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,300.0 | 2,100.0 | 3.48× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 800.0 | 230.0 | 3.48× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 524.2 | 150.5 | 3.48× faster |
| moveaxis | 16 × 64 | 2,038.0 | 585.0 | 3.48× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 524.2 | 150.2 | 3.49× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 800.0 | 3.50× faster |
| argmax | 1,024 elements | 1,088.5 | 311.0 | 3.50× faster |
| vecdot | 3 elements | 402.5 | 115.0 | 3.50× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 518.3 | 148.0 | 3.50× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 528.4 | 150.4 | 3.51× faster |
| 3D vector addition | indexed row, tuple as left operand | 527.1 | 150.0 | 3.51× faster |
| linspace: dtype=int64 | 512 samples | 4,185.0 | 1,190.0 | 3.52× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,000.0 | 850.0 | 3.53× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 4,600.0 | 1,300.0 | 3.54× faster |
| moveaxis | 1 × 3 | 2,084.5 | 588.5 | 3.54× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,550.0 | 1,000.0 | 3.55× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,550.0 | 1,000.0 | 3.55× faster |
| diff | 3 elements | 1,400.5 | 394.5 | 3.55× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| 2D vector addition | indexed row, tuple as right operand | 520.0 | 145.9 | 3.56× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 518.2 | 145.3 | 3.57× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,500.0 | 700.0 | 3.57× faster |
| arccos | 1,024 elements | 4,331.4 | 1,212.4 | 3.57× faster |
| meshgrid | two 32-element vectors | 7,833.5 | 2,192.0 | 3.57× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,790.0 | 500.0 | 3.58× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 529.1 | 147.2 | 3.59× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D vector subtraction | existing row, tuple as left operand | 424.7 | 117.9 | 3.60× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,885.0 | 800.0 | 3.61× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,800.0 | 1,050.0 | 3.62× faster |
| Output reuse: mean | 512 × 3, float64 | 6,230.0 | 1,720.0 | 3.62× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,900.0 | 800.0 | 3.62× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 550.0 | 3.64× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 550.0 | 3.64× faster |
| ravel multi index | 3 elements | 612.5 | 168.0 | 3.65× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,650.0 | 1,000.0 | 3.65× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,120.0 | 580.0 | 3.66× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 549.0 | 149.9 | 3.66× faster |
| where | 3 elements | 556.4 | 151.9 | 3.66× faster |
| integer operator.matmul | 3 elements, int64 | 455.4 | 124.2 | 3.67× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,300.0 | 900.0 | 3.67× faster |
| Arguments: ones like shape | 8 × 3, float64 | 880.0 | 240.0 | 3.67× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,130.0 | 580.0 | 3.67× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,620.0 | 1,530.0 | 3.67× faster |
| Output reuse: argmax | 8 × 3, float64 | 810.0 | 220.0 | 3.68× faster |
| ones like | 1,024 elements | 1,097.5 | 297.0 | 3.70× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,489.9 | 2,025.0 | 3.70× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,700.0 | 1,000.0 | 3.70× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,260.0 | 340.0 | 3.71× faster |
| where | 1,024 elements | 1,134.0 | 305.9 | 3.71× faster |
| linspace: dtype=bool | 512 samples | 3,600.0 | 970.0 | 3.71× faster |
| Arguments: searchsorted right | 512 elements | 780.0 | 210.0 | 3.71× faster |
| linspace: retstep=True | 512 samples | 3,235.0 | 870.0 | 3.72× faster |
| Arguments: searchsorted right | 8 elements | 745.0 | 200.0 | 3.73× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,695.0 | 1,260.0 | 3.73× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 4,100.0 | 1,100.0 | 3.73× faster |
| ix  | 3 elements | 1,772.9 | 474.9 | 3.73× faster |
| radians | 1,024 elements | 1,191.3 | 318.1 | 3.75× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 900.0 | 240.0 | 3.75× faster |
| Output reuse: argmin | 8 × 3, float64 | 830.0 | 220.0 | 3.77× faster |
| broadcast shapes | 1,024 elements | 894.0 | 236.5 | 3.78× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 417.0 | 110.3 | 3.78× faster |
| 3D vector subtraction | existing row, tuple as left operand | 446.9 | 117.9 | 3.79× faster |
| hstack | 1,024 elements | 1,407.3 | 371.2 | 3.79× faster |
| Output reuse: radians | 512 × 3, float64 | 1,745.0 | 460.0 | 3.79× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,745.0 | 1,250.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,965.0 | 1,305.0 | 3.80× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 425.6 | 111.8 | 3.81× faster |
| distance | 1,024 elements | 1,833.1 | 481.3 | 3.81× faster |
| Arguments: clip bounds | 512 × 3, float64 | 1,910.0 | 500.0 | 3.82× faster |
| rollaxis | 1 × 3 | 505.5 | 132.0 | 3.83× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,840.0 | 480.0 | 3.83× faster |
| broadcast shapes | 3 elements | 907.0 | 236.5 | 3.84× faster |
| take | 3 elements | 669.5 | 174.0 | 3.85× faster |
| 2D vector addition | existing row, tuple as left operand | 436.2 | 113.3 | 3.85× faster |
| integer true divide | 3 elements, int64 | 561.0 | 145.5 | 3.86× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| Output reuse: nanmax | 512 × 3, float64 | 8,980.0 | 2,310.0 | 3.89× faster |
| Output reuse: var | 512 × 3, float64 | 14,240.0 | 3,660.0 | 3.89× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 434.6 | 111.6 | 3.89× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 448.0 | 114.9 | 3.90× faster |
| rollaxis | 16 × 64 | 513.0 | 131.5 | 3.90× faster |
| 3D vector addition | existing row, tuple as left operand | 457.1 | 117.1 | 3.90× faster |
| Arguments: array split axis | 8 × 3, float64 | 4,015.0 | 1,025.0 | 3.92× faster |
| 3D vector addition | existing row, tuple as right operand | 451.0 | 114.8 | 3.93× faster |
| deg2rad | 1,024 elements | 1,246.8 | 317.1 | 3.93× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,310.0 | 1,350.0 | 3.93× faster |
| integer operator.true divide | 3 elements, int64 | 550.5 | 139.9 | 3.93× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,150.0 | 800.0 | 3.94× faster |
| isposinf | 1,024 elements | 1,465.5 | 371.5 | 3.94× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,340.0 | 1,350.0 | 3.96× faster |
| 2D vector addition | existing row, tuple as right operand | 432.1 | 109.2 | 3.96× faster |
| matmul | 1,024 elements | 887.5 | 223.8 | 3.97× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 12,300.0 | 3,100.0 | 3.97× faster |
| 2D vector subtraction | existing row, tuple as right operand | 459.5 | 115.8 | 3.97× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,000.0 | 1,000.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,600.0 | 900.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 900.0 | 4.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,600.0 | 900.0 | 4.00× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 12,400.0 | 3,100.0 | 4.00× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 437.8 | 109.4 | 4.00× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 12,700.0 | 3,150.0 | 4.03× faster |
| integer divide | 3 elements, int64 | 551.1 | 136.3 | 4.04× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,780.0 | 440.0 | 4.05× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 435.6 | 107.6 | 4.05× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,440.0 | 355.0 | 4.06× faster |
| identity | 32 × 32 | 1,694.0 | 417.0 | 4.06× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 12,600.0 | 3,100.0 | 4.06× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,510.0 | 370.0 | 4.08× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,050.0 | 500.0 | 4.10× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,100.0 | 1,000.0 | 4.10× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,830.0 | 690.0 | 4.10× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,900.0 | 950.0 | 4.11× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,700.0 | 900.0 | 4.11× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,700.0 | 900.0 | 4.11× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,700.0 | 900.0 | 4.11× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,440.0 | 350.0 | 4.11× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 442.0 | 107.4 | 4.12× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 16,500.0 | 4,000.0 | 4.12× faster |
| expand dims | 3 elements | 1,192.5 | 289.0 | 4.13× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 454.5 | 109.6 | 4.15× faster |
| Arguments: array split axis | 512 × 3, float64 | 4,025.0 | 970.0 | 4.15× faster |
| broadcast to | 3 elements | 1,598.0 | 384.5 | 4.16× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,500.0 | 600.0 | 4.17× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,500.0 | 600.0 | 4.17× faster |
| broadcast to | 1,024 elements | 1,600.5 | 384.0 | 4.17× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,420.0 | 580.0 | 4.17× faster |
| expand dims | 1,024 elements | 1,207.0 | 288.0 | 4.19× faster |
| zeros like: dtype=bool | 8 elements | 800.0 | 190.0 | 4.21× faster |
| Arguments: var correction | 512 × 3, float64 | 14,255.0 | 3,385.0 | 4.21× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,800.0 | 900.0 | 4.22× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,800.0 | 900.0 | 4.22× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,800.0 | 900.0 | 4.22× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,800.0 | 900.0 | 4.22× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,800.0 | 900.0 | 4.22× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,280.0 | 540.0 | 4.22× faster |
| Array method: all | 3 elements | 647.7 | 153.0 | 4.23× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 31,010.0 | 7,325.0 | 4.23× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 29,304.9 | 6,920.0 | 4.23× faster |
| array | 1,024 elements | 19,561.0 | 4,590.7 | 4.26× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 3,000.0 | 700.0 | 4.29× faster |
| full | 3 elements | 512.5 | 119.5 | 4.29× faster |
| 3D vector subtraction | existing row, tuple as right operand | 473.3 | 110.3 | 4.29× faster |
| full like | 3 elements | 650.5 | 151.5 | 4.29× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,890.0 | 440.0 | 4.30× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,480.0 | 810.0 | 4.30× faster |
| Arguments: var ddof | 512 × 3, float64 | 14,530.0 | 3,380.0 | 4.30× faster |
| ptp | 1,024 elements | 1,718.5 | 399.5 | 4.30× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 16,999.5 | 3,950.0 | 4.30× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,600.0 | 600.0 | 4.33× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,900.0 | 900.0 | 4.33× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,900.0 | 900.0 | 4.33× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 19,300.0 | 4,450.0 | 4.34× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 19,100.0 | 4,400.0 | 4.34× faster |
| unique: return index | 512 elements | 8,590.0 | 1,970.0 | 4.36× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,200.0 | 500.0 | 4.40× faster |
| round | 1,024 elements | 842.2 | 191.2 | 4.40× faster |
| clip | 1,024 elements | 1,608.0 | 364.6 | 4.41× faster |
| cumsum | 1,024 elements | 4,728.0 | 1,064.5 | 4.44× faster |
| Output reuse: amax | 512 × 3, float64 | 8,930.0 | 2,010.0 | 4.44× faster |
| zeros like: dtype=int | 8 elements | 800.0 | 180.0 | 4.44× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,900.0 | 1,100.0 | 4.45× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,470.0 | 330.0 | 4.45× faster |
| linspace: endpoint=False | 512 samples | 3,030.0 | 680.0 | 4.46× faster |
| operator.matmul | 3 elements | 441.5 | 98.5 | 4.48× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,360.0 | 970.0 | 4.49× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,600.0 | 800.0 | 4.50× faster |
| zeros like: dtype=float | 8 elements | 810.0 | 180.0 | 4.50× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,670.0 | 370.0 | 4.51× faster |
| zeros like: dtype=bool | 512 elements | 860.0 | 190.0 | 4.53× faster |
| meshgrid | two 3-element vectors | 7,171.5 | 1,583.5 | 4.53× faster |
| around | 1,024 elements | 927.0 | 204.5 | 4.53× faster |
| Arguments: var dtype | 512 × 3, float64 | 15,110.0 | 3,330.0 | 4.54× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 28,635.0 | 6,230.0 | 4.60× faster |
| 2D vector cross product | pre-existing rows | 333.6 | 72.5 | 4.60× faster |
| repeat | 3 elements | 644.0 | 139.5 | 4.62× faster |
| unique with inverse indices | 512 elements, int64, reversed | 11,100.0 | 2,400.0 | 4.62× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,700.0 | 800.0 | 4.62× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,700.0 | 800.0 | 4.62× faster |
| argwhere | 1,024 elements | 3,639.8 | 781.0 | 4.66× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 27,750.0 | 5,940.0 | 4.67× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 11,700.0 | 2,500.0 | 4.68× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,610.0 | 980.0 | 4.70× faster |
| identity | 2 × 2 | 1,480.0 | 314.0 | 4.71× faster |
| Output reuse: prod | 512 × 3, float64 | 4,530.0 | 960.0 | 4.72× faster |
| operator.matmul | 1,024 elements | 869.0 | 184.0 | 4.72× faster |
| rad2deg | 1,024 elements | 1,189.9 | 251.6 | 4.73× faster |
| interp.unordered | 3 elements | 559.0 | 118.0 | 4.74× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,420.0 | 510.0 | 4.75× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,800.0 | 800.0 | 4.75× faster |
| degrees | 1,024 elements | 1,182.3 | 248.8 | 4.75× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,770.0 | 370.0 | 4.78× faster |
| interp | 3 elements | 550.5 | 114.0 | 4.83× faster |
| Array method: mean | 1,024 elements | 1,594.0 | 330.0 | 4.83× faster |
| zeros like: dtype=float | 512 elements | 970.0 | 200.0 | 4.85× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,290.0 | 470.0 | 4.87× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,900.0 | 800.0 | 4.88× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,340.0 | 480.0 | 4.88× faster |
| 3D vector dot product | pre-existing rows | 372.4 | 76.0 | 4.90× faster |
| dot | 3 elements | 379.1 | 77.2 | 4.91× faster |
| zeros like: dtype=int | 512 elements | 960.0 | 195.0 | 4.92× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,700.0 | 750.0 | 4.93× faster |
| inner | 3 elements | 457.5 | 92.0 | 4.97× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,435.0 | 690.0 | 4.98× faster |
| hstack | 3 elements | 886.7 | 175.4 | 5.06× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,770.0 | 350.0 | 5.06× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,990.0 | 590.0 | 5.07× faster |
| inner | 1,024 elements | 894.0 | 175.5 | 5.09× faster |
| 2D vector dot product | pre-existing rows | 373.4 | 73.2 | 5.10× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,600.0 | 700.0 | 5.14× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,750.0 | 340.0 | 5.15× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 20,700.0 | 4,000.0 | 5.17× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,040.0 | 200.0 | 5.20× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,550.0 | 490.0 | 5.20× faster |
| Output reuse: logical or | 8 × 3, float64 | 990.0 | 190.0 | 5.21× faster |
| std | 1,024 elements | 5,950.0 | 1,140.0 | 5.22× faster |
| Output reuse: isneginf | 8 × 3, float64 | 890.0 | 170.0 | 5.24× faster |
| dot | 1,024 elements | 835.0 | 159.4 | 5.24× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,050.0 | 200.0 | 5.25× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,890.0 | 360.0 | 5.25× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,000.0 | 1,710.0 | 5.26× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 21,100.0 | 4,000.0 | 5.28× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,030.0 | 195.0 | 5.28× faster |
| linalg.det | 32 × 32 | 6,624.9 | 1,252.1 | 5.29× faster |
| amin | 1,024 elements | 1,082.5 | 204.3 | 5.30× faster |
| Array method: mean | 3 elements | 1,407.5 | 264.0 | 5.33× faster |
| determinant | 32 × 32 | 6,334.4 | 1,180.5 | 5.37× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,940.0 | 920.0 | 5.37× faster |
| squared length | 1,024 elements | 829.9 | 154.0 | 5.39× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,295.0 | 240.0 | 5.40× faster |
| argmin | 1,024 elements | 1,059.5 | 191.0 | 5.55× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,830.0 | 510.0 | 5.55× faster |
| amax | 1,024 elements | 1,135.7 | 203.7 | 5.58× faster |
| diagflat | 32 elements | 2,536.0 | 453.5 | 5.59× faster |
| squared length | 3 elements | 417.1 | 73.4 | 5.68× faster |
| 3D vector squared length | pre-existing rows | 400.4 | 70.3 | 5.70× faster |
| Arguments: unique options | 512 elements | 16,570.0 | 2,890.0 | 5.73× faster |
| ravel multi index | 1,024 elements | 3,684.5 | 640.0 | 5.76× faster |
| Output reuse: nansum | 512 × 3, float64 | 7,280.0 | 1,260.0 | 5.78× faster |
| Array protocol: contains | 1,024 int64 elements | 1,179.5 | 203.9 | 5.78× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,725.0 | 1,330.0 | 5.81× faster |
| ones | 3 elements | 563.5 | 96.8 | 5.82× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,955.0 | 335.0 | 5.84× faster |
| isclose | 1,024 elements | 10,385.0 | 1,777.0 | 5.84× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,810.0 | 480.0 | 5.85× faster |
| unique: return index, return counts, return inverse | 512 elements | 17,995.0 | 3,060.0 | 5.88× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 10,120.0 | 1,720.0 | 5.88× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 10,385.0 | 1,765.0 | 5.88× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 10,120.0 | 1,715.0 | 5.90× faster |
| 2D vector squared length | pre-existing rows | 412.9 | 69.1 | 5.98× faster |
| Output reuse: sum | 8 × 3, float64 | 1,375.0 | 230.0 | 5.98× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,080.0 | 180.0 | 6.00× faster |
| zeros like | 1,024 elements | 926.4 | 153.9 | 6.02× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,830.0 | 470.0 | 6.02× faster |
| Output reuse: prod | 8 × 3, float64 | 1,325.0 | 220.0 | 6.02× faster |
| unique: return index | 8 elements | 2,730.0 | 450.0 | 6.07× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,050.0 | 500.0 | 6.10× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,870.0 | 470.0 | 6.11× faster |
| argmax | 3 elements | 765.5 | 124.5 | 6.15× faster |
| Output reuse: amax | 8 × 3, float64 | 1,450.0 | 235.0 | 6.17× faster |
| linspace: dtype=int64 | 8 samples | 3,465.0 | 560.0 | 6.19× faster |
| around | 3 elements | 738.0 | 118.5 | 6.23× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,700.0 | 270.0 | 6.30× faster |
| Output reuse: amin | 512 × 3, float64 | 8,950.0 | 1,420.0 | 6.30× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 25,700.0 | 4,050.0 | 6.35× faster |
| argmin | 3 elements | 781.5 | 123.0 | 6.35× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,200.0 | 500.0 | 6.40× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,280.0 | 200.0 | 6.40× faster |
| sum | 1,024 elements | 1,115.9 | 173.6 | 6.43× faster |
| Output reuse: any | 8 × 3, float64 | 1,415.0 | 220.0 | 6.43× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 7,100.0 | 1,100.0 | 6.45× faster |
| linspace | 1,024 elements | 3,245.8 | 500.1 | 6.49× faster |
| outer | 3 elements | 1,096.0 | 168.5 | 6.50× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 14,445.0 | 2,220.0 | 6.51× faster |
| Output reuse: amin | 8 × 3, float64 | 1,470.0 | 225.0 | 6.53× faster |
| diagflat | 3 elements | 2,307.0 | 352.0 | 6.55× faster |
| linspace: dtype=float64 | 8 samples | 3,030.0 | 460.0 | 6.59× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 27,900.0 | 4,230.0 | 6.60× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,060.0 | 160.0 | 6.62× faster |
| searchsorted | 3 elements | 639.5 | 96.5 | 6.63× faster |
| Output reuse: all | 8 × 3, float64 | 1,400.0 | 210.0 | 6.67× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,435.0 | 810.0 | 6.71× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,505.0 | 4,065.0 | 6.77× faster |
| ptp | 3 elements | 1,443.0 | 213.0 | 6.77× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,800.0 | 1,000.0 | 6.80× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,090.0 | 160.0 | 6.81× faster |
| random.uniform | 3 elements | 1,176.0 | 172.5 | 6.82× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 7,500.0 | 1,100.0 | 6.82× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,600.0 | 1,100.0 | 6.91× faster |
| argsort | 3 elements, non-monotonic | 911.0 | 131.5 | 6.93× faster |
| tile | 1,024 elements | 2,269.5 | 327.0 | 6.94× faster |
| linspace: dtype=bool | 8 samples | 3,065.0 | 440.0 | 6.97× faster |
| ones like | 3 elements | 861.0 | 123.5 | 6.97× faster |
| zeros like | 3 elements | 677.8 | 97.1 | 6.98× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,700.0 | 1,100.0 | 7.00× faster |
| allclose | 1,024 elements | 11,632.5 | 1,661.0 | 7.00× faster |
| isneginf | 3 elements | 865.0 | 122.5 | 7.06× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,100.0 | 1,000.0 | 7.10× faster |
| any | 3 elements | 1,252.0 | 175.5 | 7.13× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,290.0 | 180.0 | 7.17× faster |
| linspace: retstep=True | 8 samples | 2,800.0 | 390.0 | 7.18× faster |
| Arguments: interp period | 8 elements | 5,830.0 | 810.0 | 7.20× faster |
| linspace: array endpoints, axis=1 | 512 samples | 12,390.0 | 1,720.0 | 7.20× faster |
| linspace: endpoint=False | 8 samples | 2,595.0 | 360.0 | 7.21× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,300.0 | 1,000.0 | 7.30× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,960.0 | 3,660.0 | 7.37× faster |
| round | 3 elements | 703.8 | 95.3 | 7.39× faster |
| prod | 3 elements | 997.0 | 135.0 | 7.39× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,330.0 | 180.0 | 7.39× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,860.0 | 250.0 | 7.44× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,750.0 | 900.0 | 7.50× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,850.0 | 900.0 | 7.61× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,900.0 | 900.0 | 7.67× faster |
| cumsum | 3 elements | 1,085.5 | 141.5 | 7.67× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,900.0 | 3,620.0 | 7.71× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,390.0 | 180.0 | 7.72× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,110.0 | 3,500.0 | 7.75× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,860.0 | 240.0 | 7.75× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 27,190.0 | 3,480.0 | 7.81× faster |
| interp.unordered | 1,024 elements | 42,124.0 | 5,387.0 | 7.82× faster |
| nansum | 1,024 elements, finite/NaN | 4,640.0 | 592.0 | 7.84× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 27,585.0 | 3,450.0 | 8.00× faster |
| amax | 3 elements | 920.0 | 114.6 | 8.03× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,300.0 | 900.0 | 8.11× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,300.0 | 900.0 | 8.11× faster |
| squared distance | 3 elements | 632.4 | 76.9 | 8.22× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,815.0 | 220.0 | 8.25× faster |
| cumprod | 3 elements | 999.0 | 120.6 | 8.28× faster |
| roll | 1,024 elements | 4,832.0 | 581.5 | 8.31× faster |
| indices | 2 × 2 | 1,729.5 | 206.0 | 8.40× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 6,300.0 | 750.0 | 8.40× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,750.0 | 800.0 | 8.44× faster |
| 3D vector squared distance | pre-existing rows | 621.6 | 73.6 | 8.45× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,800.0 | 800.0 | 8.50× faster |
| 2D vector squared distance | pre-existing rows | 630.1 | 74.1 | 8.50× faster |
| any | 1,024 elements | 1,502.5 | 176.5 | 8.51× faster |
| amin | 3 elements | 969.8 | 113.2 | 8.57× faster |
| interp.periodic | 3 elements | 5,672.0 | 655.5 | 8.65× faster |
| sum | 3 elements | 962.2 | 109.6 | 8.78× faster |
| isposinf | 3 elements | 1,086.5 | 123.5 | 8.80× faster |
| mean | 1,024 elements | 2,042.5 | 230.0 | 8.88× faster |
| clip | 3 elements | 1,364.4 | 152.8 | 8.93× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,975.0 | 220.0 | 8.98× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,200.0 | 800.0 | 9.00× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,320.0 | 255.0 | 9.10× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,400.0 | 700.0 | 9.14× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,400.0 | 700.0 | 9.14× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,400.0 | 700.0 | 9.14× faster |
| Output reuse: logical or | 512 × 3, float64 | 1,920.0 | 210.0 | 9.14× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,400.0 | 800.0 | 9.25× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,315.0 | 250.0 | 9.26× faster |
| 2D vector distance | pre-existing rows | 1,038.9 | 111.2 | 9.34× faster |
| fabs | 1,024 elements | 2,275.5 | 241.0 | 9.44× faster |
| cross | 1,024 × 3 | 16,955.0 | 1,788.0 | 9.48× faster |
| Output reuse: any | 512 × 3, float64 | 4,900.0 | 515.0 | 9.51× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 6,700.0 | 700.0 | 9.57× faster |
| linalg.norm | 3 elements | 758.9 | 78.7 | 9.64× faster |
| 3D vector distance | pre-existing rows | 1,057.1 | 109.1 | 9.69× faster |
| all | 3 elements | 1,106.8 | 114.2 | 9.69× faster |
| unique with inverse indices | 8 elements, float64, reversed | 6,800.0 | 700.0 | 9.71× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,660.0 | 170.0 | 9.76× faster |
| 3D vector length (norm) | pre-existing rows | 787.8 | 80.0 | 9.85× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 8,595.0 | 870.0 | 9.88× faster |
| distance | 3 elements | 1,105.4 | 110.2 | 10.03× faster |
| 2D vector length (norm) | pre-existing rows | 810.7 | 80.1 | 10.12× faster |
| Output reuse: mean | 8 × 3, float64 | 2,490.0 | 240.0 | 10.38× faster |
| unique with inverse indices | 8 elements, int64, reversed | 6,250.0 | 600.0 | 10.42× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 19,694.5 | 1,883.5 | 10.46× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,400.0 | 600.0 | 10.67× faster |
| mean | 3 elements | 1,767.0 | 164.5 | 10.74× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 2,000.0 | 180.0 | 11.11× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,230.0 | 290.0 | 11.14× faster |
| determinant | 3 × 3 | 1,551.2 | 136.8 | 11.34× faster |
| sort | 1,024 elements, non-monotonic, repeated | 18,733.5 | 1,639.5 | 11.43× faster |
| linalg.det | 3 × 3 | 1,494.0 | 130.2 | 11.47× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 7,100.0 | 600.0 | 11.83× faster |
| random.randint | 3 elements | 2,753.0 | 225.0 | 12.24× faster |
| linspace | 3 elements | 2,638.2 | 212.4 | 12.42× faster |
| unique: return counts | 8 elements | 5,025.0 | 400.0 | 12.56× faster |
| nansum | 3 elements, finite/NaN | 2,915.0 | 232.0 | 12.56× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,910.0 | 230.0 | 12.65× faster |
| Arguments: unique equal nan | 8 elements | 4,940.0 | 390.0 | 12.67× faster |
| Output reuse: all | 512 × 3, float64 | 6,105.0 | 480.0 | 12.72× faster |
| normalize | 3 elements | 1,166.5 | 91.0 | 12.82× faster |
| Output reuse: var | 8 × 3, float64 | 5,545.0 | 430.0 | 12.90× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 27,390.0 | 2,110.0 | 12.98× faster |
| Output reuse: std | 8 × 3, float64 | 5,850.0 | 450.0 | 13.00× faster |
| mean method: out | 512 × 4 × 3, float64 | 27,495.0 | 2,110.0 | 13.03× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 29,310.0 | 2,180.0 | 13.44× faster |
| roll | 3 elements | 4,510.0 | 334.5 | 13.48× faster |
| argwhere | 3 elements | 1,651.0 | 122.0 | 13.53× faster |
| linspace: array endpoints, axis=1 | 8 samples | 7,890.0 | 580.0 | 13.60× faster |
| mean function: out | 512 × 4 × 3, float64 | 29,265.0 | 2,120.0 | 13.80× faster |
| tile | 3 elements | 1,928.5 | 138.5 | 13.92× faster |
| 3D vector normalization | pre-existing rows | 1,274.8 | 90.7 | 14.06× faster |
| 2D vector normalization | pre-existing rows | 1,287.3 | 91.0 | 14.15× faster |
| unique: return index, return counts, return inverse | 8 elements | 9,370.0 | 660.0 | 14.20× faster |
| nanmax | 3 elements, finite/NaN | 1,656.5 | 111.0 | 14.92× faster |
| Arguments: unique options | 8 elements | 8,845.0 | 590.0 | 14.99× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,700.0 | 370.0 | 15.41× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,590.0 | 360.0 | 15.53× faster |
| Array protocol: contains | 3 int64 elements | 1,006.0 | 64.6 | 15.57× faster |
| nanmin | 3 elements, finite/NaN | 1,679.0 | 107.5 | 15.62× faster |
| Arguments: std correction | 8 × 3, float64 | 5,650.0 | 360.0 | 15.69× faster |
| Arguments: var correction | 8 × 3, float64 | 5,380.0 | 340.0 | 15.82× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,875.0 | 370.0 | 15.88× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 25,360.0 | 1,590.0 | 15.95× faster |
| sum method: out | 512 × 4 × 3, float64 | 26,240.0 | 1,610.0 | 16.30× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,690.0 | 340.0 | 16.74× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 28,075.0 | 1,665.0 | 16.86× faster |
| sum function: out | 512 × 4 × 3, float64 | 27,900.0 | 1,640.0 | 17.01× faster |
| Output reuse: ptp | 512 × 3, float64 | 16,195.0 | 810.0 | 19.99× faster |
| unique | 3 elements | 4,900.0 | 233.1 | 21.02× faster |
| std | 3 elements | 5,228.5 | 218.0 | 23.98× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 19,560.0 | 670.0 | 29.19× faster |
| unique: axis=0, return index | 8 × 2 | 16,785.0 | 540.0 | 31.08× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 150,214.9 | 4,820.0 | 31.16× faster |
| isclose | 3 elements | 8,435.5 | 267.0 | 31.59× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 21,984.9 | 690.0 | 31.86× faster |
| unique: axis=0, return counts | 512 × 2 | 136,589.9 | 4,235.0 | 32.25× faster |
| unique: axis=0, return counts | 8 × 2 | 18,055.0 | 525.0 | 34.39× faster |
| unique: axis=0, return index | 512 × 2 | 148,259.9 | 3,870.0 | 38.31× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 193,644.9 | 5,020.0 | 38.57× faster |
| allclose | 3 elements | 9,594.0 | 151.0 | 63.54× faster |
| 3D vector cross product | pre-existing rows | 10,916.5 | 100.0 | 109.17× faster |
| Array protocol: repr | 3 int64 elements | 12,961.5 | 106.6 | 121.59× faster |
| cross | 3 elements | 11,488.0 | 93.9 | 122.34× faster |
| coplanar | 4 points | 13,812.5 | 51.0 | 270.83× faster |
| coplanar | 1,024 points | 690,808.0 | 1,006.0 | 686.69× faster |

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
