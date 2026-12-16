# nvarray full benchmark (aarch64, linux)

**2026-12-16 09:09 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1992/1997**
Median nvarray vs NumPy: **2.78× faster** · Average nvarray vs NumPy: **4.31× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| ascontiguousarray **NumPy wins** | 3 elements | 67.0 | 70.5 | 1.05× slower |
| asarray **NumPy wins** | 3 elements | 65.5 | 68.5 | 1.05× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 66.5 | 69.5 | 1.05× slower |
| asarray **NumPy wins** | 1,024 elements | 67.0 | 68.0 | 1.01× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 56.3 | 56.4 | 1.00× slower |
| Array protocol: len | 3 int64 elements | 56.4 | 56.3 | 1.00× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 87,154.6 | 83,346.6 | 1.05× faster |
| Array method: tolist | 1,024 elements | 16,548.1 | 15,655.1 | 1.06× faster |
| Array method: tolist | 3 elements | 134.9 | 127.1 | 1.06× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 74,065.0 | 69,378.0 | 1.07× faster |
| Arguments: array copy | 8 × 3, float64 | 150.0 | 140.0 | 1.07× faster |
| Array method: tobytes | 1,024 elements | 218.4 | 203.3 | 1.07× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 72,077.0 | 64,840.4 | 1.11× faster |
| Arguments: array copy | 512 × 3, float64 | 145.0 | 130.0 | 1.12× faster |
| Array method: transpose | 1,024 elements | 183.0 | 162.5 | 1.13× faster |
| Array method: tolist.rows | 3 × 3 float64 | 224.5 | 197.5 | 1.14× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 58,213.4 | 51,061.4 | 1.14× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,236.5 | 1,072.3 | 1.15× faster |
| Arguments: asarray copy | 8 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| Arguments: asarray copy | 512 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| Array method: tobytes | 3 elements | 102.5 | 88.5 | 1.16× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,426.1 | 1,226.8 | 1.16× faster |
| Array method: transpose | 3 elements | 190.0 | 162.0 | 1.17× faster |
| Array protocol: reversed | 3 int64 elements | 286.6 | 242.4 | 1.18× faster |
| Arguments: astype copy | 8 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| Arguments: astype copy | 512 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 156.0 | 125.0 | 1.25× faster |
| Array method: ravel | 3 elements | 114.1 | 91.2 | 1.25× faster |
| Array method: ravel | 1,024 elements | 114.4 | 90.7 | 1.26× faster |
| Array method: reshape | 1,024 elements | 187.7 | 148.4 | 1.26× faster |
| zeros | 1,024 elements | 218.9 | 167.6 | 1.31× faster |
| Array method: reshape | 3 elements | 179.4 | 134.6 | 1.33× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,200.0 | 900.0 | 1.33× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 800.0 | 1.38× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 550.0 | 400.0 | 1.38× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 13,195.0 | 9,580.0 | 1.38× faster |
| random.uniform | 1,024 elements | 5,068.5 | 3,676.0 | 1.38× faster |
| random.seed | seed value | 1,451.5 | 1,038.5 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 700.0 | 500.0 | 1.40× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,400.0 | 1,000.0 | 1.40× faster |
| Output reuse: sqrt | 512 × 3, float64 | 860.0 | 610.0 | 1.41× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 13,150.1 | 9,290.1 | 1.42× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 850.0 | 600.0 | 1.42× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 13,390.1 | 9,380.1 | 1.43× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,000.0 | 700.0 | 1.43× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,000.0 | 700.0 | 1.43× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,300.0 | 900.0 | 1.44× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 900.0 | 1.44× faster |
| nvarray | 3 elements | 143.6 | 99.1 | 1.45× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 800.0 | 550.0 | 1.45× faster |
| random.rand | 1,024 elements | 3,724.0 | 2,505.0 | 1.49× faster |
| nvarray | 1,024 elements | 227.5 | 152.6 | 1.49× faster |
| empty | 1,024 elements | 166.8 | 111.8 | 1.49× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 900.0 | 600.0 | 1.50× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,200.0 | 800.0 | 1.50× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,050.0 | 700.0 | 1.50× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,050.0 | 700.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 600.0 | 400.0 | 1.50× faster |
| in-place power | 3 elements | 600.0 | 400.0 | 1.50× faster |
| multiply | 1,024 elements | 476.4 | 315.7 | 1.51× faster |
| sqrt | 1,024 elements | 598.3 | 395.2 | 1.51× faster |
| float64 | scalar 3 | 129.5 | 85.5 | 1.51× faster |
| float64 | scalar 1,024 | 129.0 | 85.0 | 1.52× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,300.0 | 850.0 | 1.53× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,898.2 | 1,893.4 | 1.53× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,250.0 | 2,100.0 | 1.55× faster |
| empty | 3 elements | 137.1 | 88.5 | 1.55× faster |
| zeros | 3 elements | 144.5 | 93.2 | 1.55× faster |
| iterable | 1,024 elements | 111.5 | 71.5 | 1.56× faster |
| iterable | 3 elements | 112.0 | 71.5 | 1.57× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 2,100.0 | 1.57× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 700.0 | 1.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 700.0 | 1.57× faster |
| arctan | 1,024 elements | 3,432.0 | 2,176.0 | 1.58× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 14,600.0 | 9,200.0 | 1.59× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 800.0 | 500.0 | 1.60× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| sqrt out | 512 elements | 480.0 | 300.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 800.0 | 500.0 | 1.60× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,200.0 | 750.0 | 1.60× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 500.0 | 1.60× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,800.5 | 3,000.0 | 1.60× faster |
| Output reuse: isfinite | 512 × 3, float64 | 465.0 | 290.0 | 1.60× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 370.0 | 230.0 | 1.61× faster |
| Output reuse: multiply | 512 × 3, float64 | 660.0 | 410.0 | 1.61× faster |
| integer equal | 1,024 elements, int64 | 419.3 | 259.8 | 1.61× faster |
| integer greater equal | 1,024 elements, int64 | 419.5 | 259.2 | 1.62× faster |
| integer less equal | 1,024 elements, int64 | 420.2 | 259.1 | 1.62× faster |
| Output reuse: add | 512 × 3, float64 | 665.0 | 410.0 | 1.62× faster |
| isinf | 1,024 elements | 369.0 | 227.5 | 1.62× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,985.1 | 3,690.0 | 1.62× faster |
| floor divide | 1,024 elements | 4,867.4 | 3,000.9 | 1.62× faster |
| mod | 3 elements | 274.7 | 169.1 | 1.62× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,300.0 | 800.0 | 1.62× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 6,000.1 | 3,680.0 | 1.63× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,900.0 | 3,000.0 | 1.63× faster |
| Output reuse: isnan | 512 × 3, float64 | 490.0 | 300.0 | 1.63× faster |
| Output reuse: subtract | 512 × 3, float64 | 670.0 | 410.0 | 1.63× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 900.0 | 550.0 | 1.64× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 550.0 | 1.64× faster |
| Arguments: empty like shape | 8 × 3, float64 | 360.0 | 220.0 | 1.64× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,200.0 | 5,600.0 | 1.64× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,150.0 | 700.0 | 1.64× faster |
| integer operator.subtract | 1,024 elements, int64 | 513.8 | 312.0 | 1.65× faster |
| integer less | 1,024 elements, int64 | 423.5 | 257.0 | 1.65× faster |
| integer subtract | 1,024 elements, int64 | 501.8 | 304.3 | 1.65× faster |
| Output reuse: arctan | 512 × 3, float64 | 5,240.0 | 3,160.0 | 1.66× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 9,300.0 | 5,600.0 | 1.66× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,300.0 | 5,600.0 | 1.66× faster |
| radians | 3 elements | 231.7 | 139.5 | 1.66× faster |
| Array method: all | 1,024 elements | 820.1 | 493.3 | 1.66× faster |
| greater | 1,024 elements | 427.2 | 256.9 | 1.66× faster |
| equal | 1,024 elements | 430.3 | 258.5 | 1.66× faster |
| less | 1,024 elements | 427.5 | 256.8 | 1.66× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,000.0 | 600.0 | 1.67× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,000.0 | 600.0 | 1.67× faster |
| deg2rad | 3 elements | 233.0 | 139.7 | 1.67× faster |
| isnan | 1,024 elements | 371.5 | 222.0 | 1.67× faster |
| Array protocol: unpickle | 3 int64 elements | 2,674.9 | 1,597.7 | 1.67× faster |
| trunc | 3 elements | 246.5 | 147.0 | 1.68× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 9,900.0 | 5,900.0 | 1.68× faster |
| Output reuse: isinf | 512 × 3, float64 | 470.0 | 280.0 | 1.68× faster |
| less equal | 1,024 elements | 432.7 | 257.4 | 1.68× faster |
| remainder | 3 elements | 274.1 | 163.0 | 1.68× faster |
| arcsinh | 1,024 elements | 6,856.0 | 4,074.0 | 1.68× faster |
| integer multiply | 1,024 elements, int64 | 638.4 | 379.3 | 1.68× faster |
| sin out | 8 elements | 320.0 | 190.0 | 1.68× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,290.0 | 765.1 | 1.69× faster |
| integer greater | 1,024 elements, int64 | 440.2 | 260.3 | 1.69× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 650.0 | 1.69× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 650.0 | 1.69× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 650.0 | 1.69× faster |
| Output reuse: divmod | 8 × 3, float64 | 830.0 | 490.0 | 1.69× faster |
| bitwise and | 1,024 elements | 493.4 | 291.2 | 1.69× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 390.0 | 230.0 | 1.70× faster |
| Arguments: bincount weights | 512 elements | 950.0 | 560.0 | 1.70× faster |
| array | 3 elements | 246.5 | 145.2 | 1.70× faster |
| greater equal | 1,024 elements | 462.5 | 272.4 | 1.70× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 850.0 | 500.0 | 1.70× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,700.0 | 1,000.0 | 1.70× faster |
| Output reuse: radians | 8 × 3, float64 | 340.0 | 200.0 | 1.70× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,300.0 | 1,350.0 | 1.70× faster |
| integer operator.greater equal | 1,024 elements, int64 | 444.6 | 260.8 | 1.70× faster |
| fabs | 3 elements | 237.0 | 139.0 | 1.71× faster |
| integer operator.less | 1,024 elements, int64 | 439.9 | 257.9 | 1.71× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,000.0 | 5,250.5 | 1.71× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| integer operator.less equal | 1,024 elements, int64 | 464.6 | 270.9 | 1.72× faster |
| Array method: copy | 1,024 elements | 335.7 | 195.3 | 1.72× faster |
| integer operator.equal | 1,024 elements, int64 | 444.0 | 258.3 | 1.72× faster |
| indices | 32 × 32 | 2,462.0 | 1,427.0 | 1.73× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 380.0 | 220.0 | 1.73× faster |
| integer operator.multiply | 1,024 elements, int64 | 668.2 | 386.2 | 1.73× faster |
| Array method: copy | 3 elements | 182.1 | 105.0 | 1.73× faster |
| trunc | 1,024 elements | 389.5 | 224.5 | 1.73× faster |
| bitwise or | 1,024 elements | 498.8 | 287.4 | 1.74× faster |
| Array method: flatten | 1,024 elements | 363.8 | 209.4 | 1.74× faster |
| integer operator.greater | 1,024 elements, int64 | 461.1 | 265.4 | 1.74× faster |
| Output reuse: maximum | 512 × 3, float64 | 870.0 | 500.0 | 1.74× faster |
| operator.xor | 1,024 elements | 513.2 | 293.7 | 1.75× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,050.0 | 600.0 | 1.75× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,050.0 | 600.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,050.5 | 600.0 | 1.75× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 605.0 | 345.0 | 1.75× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 9,200.0 | 5,200.5 | 1.77× faster |
| empty like | 3 elements | 204.5 | 115.5 | 1.77× faster |
| integer not equal | 1,024 elements, int64 | 456.8 | 257.8 | 1.77× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 390.0 | 220.0 | 1.77× faster |
| concatenate | 1,024 elements | 698.5 | 393.5 | 1.78× faster |
| subtract | 1,024 elements | 452.9 | 255.1 | 1.78× faster |
| Output reuse: divide | 512 × 3, float64 | 730.1 | 410.0 | 1.78× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 231.0 | 129.6 | 1.78× faster |
| Array method: flatten | 3 elements | 188.6 | 105.7 | 1.78× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,602.3 | 2,578.7 | 1.78× faster |
| Output reuse: floor | 512 × 3, float64 | 500.0 | 280.0 | 1.79× faster |
| Output reuse: square | 512 × 3, float64 | 500.0 | 280.0 | 1.79× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 2,135.0 | 1,195.0 | 1.79× faster |
| Arguments: fromiter count | 8 Python integers | 590.0 | 330.0 | 1.79× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 541.7 | 302.7 | 1.79× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 900.0 | 500.0 | 1.80× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 500.0 | 1.80× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 500.0 | 1.80× faster |
| arcsinh | 3 elements | 254.0 | 141.0 | 1.80× faster |
| integer operator.not equal | 1,024 elements, int64 | 491.3 | 271.8 | 1.81× faster |
| Output reuse: tan | 512 × 3, float64 | 5,830.0 | 3,220.0 | 1.81× faster |
| degrees | 3 elements | 236.7 | 130.5 | 1.81× faster |
| not equal | 1,024 elements | 465.2 | 256.1 | 1.82× faster |
| bitwise xor | 1,024 elements | 520.8 | 286.6 | 1.82× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 550.0 | 1.82× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 550.0 | 1.82× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 550.0 | 1.82× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 550.0 | 1.82× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 550.0 | 1.82× faster |
| Output reuse: rint | 512 × 3, float64 | 500.0 | 275.0 | 1.82× faster |
| logical or | 1,024 elements | 820.1 | 451.0 | 1.82× faster |
| sinh | 3 elements | 253.0 | 139.0 | 1.82× faster |
| fromiter | 3 elements | 447.0 | 245.5 | 1.82× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 730.0 | 400.0 | 1.83× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,100.0 | 1,150.0 | 1.83× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,100.0 | 1,150.0 | 1.83× faster |
| exp | 1,024 elements | 3,159.5 | 1,725.5 | 1.83× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| in-place bitwise xor | 1,024 elements | 1,100.0 | 600.0 | 1.83× faster |
| Output reuse: degrees | 8 × 3, float64 | 330.0 | 180.0 | 1.83× faster |
| integer maximum | 1,024 elements, int64 | 467.0 | 254.6 | 1.83× faster |
| Arguments: empty like shape | 512 × 3, float64 | 395.0 | 215.0 | 1.84× faster |
| Output reuse: minimum | 512 × 3, float64 | 920.0 | 500.0 | 1.84× faster |
| expm1 | 3 elements | 237.5 | 129.0 | 1.84× faster |
| concatenate | 3 elements | 388.5 | 211.0 | 1.84× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 535.5 | 290.8 | 1.84× faster |
| logical and | 1,024 elements | 780.0 | 423.1 | 1.84× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 650.0 | 1.85× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,360.0 | 735.0 | 1.85× faster |
| rint | 1,024 elements | 391.5 | 211.5 | 1.85× faster |
| Output reuse: trunc | 512 × 3, float64 | 500.0 | 270.1 | 1.85× faster |
| Arguments: take clip | 512 × 3, float64 | 2,000.0 | 1,080.0 | 1.85× faster |
| Output reuse: ceil | 512 × 3, float64 | 500.0 | 270.0 | 1.85× faster |
| Output reuse: exp | 512 × 3, float64 | 4,620.0 | 2,490.0 | 1.86× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,900.0 | 2,100.0 | 1.86× faster |
| Output reuse: arctan | 8 × 3, float64 | 390.0 | 210.0 | 1.86× faster |
| fmin | 1,024 elements | 448.5 | 241.5 | 1.86× faster |
| rint | 3 elements | 234.5 | 126.0 | 1.86× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 372.5 | 200.0 | 1.86× faster |
| log1p | 3 elements | 244.0 | 131.0 | 1.86× faster |
| integer minimum | 1,024 elements, int64 | 445.6 | 239.2 | 1.86× faster |
| Arguments: bincount weights | 8 elements | 410.0 | 220.0 | 1.86× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,700.0 | 5,200.0 | 1.87× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 11,110.0 | 5,950.1 | 1.87× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 10,100.0 | 5,400.0 | 1.87× faster |
| ndim | 3 elements | 161.0 | 86.0 | 1.87× faster |
| arctan | 3 elements | 242.5 | 129.5 | 1.87× faster |
| divide | 3 elements | 254.1 | 135.6 | 1.87× faster |
| log10 | 3 elements | 245.5 | 131.0 | 1.87× faster |
| floor divide | 3 elements | 275.5 | 147.0 | 1.87× faster |
| sqrt out | 8 elements | 300.0 | 160.0 | 1.88× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 3,000.0 | 1,600.0 | 1.88× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,500.0 | 800.0 | 1.88× faster |
| Arguments: tobytes order | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| copy | 1,024 elements | 446.5 | 238.0 | 1.88× faster |
| divide | 1,024 elements | 503.4 | 268.3 | 1.88× faster |
| arcsin | 3 elements | 245.0 | 130.5 | 1.88× faster |
| integer add | 3 elements, int64 | 262.0 | 139.3 | 1.88× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 9,600.0 | 5,100.0 | 1.88× faster |
| where(condition): 1d | 8 elements | 320.0 | 170.0 | 1.88× faster |
| ndim | 1,024 elements | 161.0 | 85.5 | 1.88× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,700.0 | 5,150.0 | 1.88× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,450.0 | 1,300.0 | 1.88× faster |
| rad2deg | 3 elements | 234.1 | 124.0 | 1.89× faster |
| Output reuse: abs | 512 × 3, float64 | 510.0 | 270.0 | 1.89× faster |
| Output reuse: clip | 512 × 3, float64 | 1,855.1 | 980.0 | 1.89× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 910.1 | 480.0 | 1.90× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 950.0 | 500.0 | 1.90× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 950.0 | 500.0 | 1.90× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 950.0 | 500.0 | 1.90× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 950.0 | 500.0 | 1.90× faster |
| in-place power | 1,024 elements | 950.0 | 500.0 | 1.90× faster |
| Array method: min | 1,024 elements | 495.1 | 260.4 | 1.90× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,900.0 | 2,050.0 | 1.90× faster |
| true divide | 3 elements | 271.5 | 142.7 | 1.90× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,050.0 | 550.5 | 1.91× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,050.0 | 550.0 | 1.91× faster |
| Output reuse: log1p | 8 × 3, float64 | 420.0 | 220.0 | 1.91× faster |
| exp | 3 elements | 237.0 | 123.5 | 1.92× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 500.0 | 260.0 | 1.92× faster |
| unique: return counts | 512 elements | 7,830.1 | 4,070.0 | 1.92× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,200.0 | 2,700.0 | 1.93× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,200.0 | 2,700.0 | 1.93× faster |
| log2 | 3 elements | 238.0 | 123.5 | 1.93× faster |
| Arguments: astype dtype | 8 × 3, float64 | 270.0 | 140.1 | 1.93× faster |
| integer multiply | 3 elements, int64 | 262.4 | 135.8 | 1.93× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 870.0 | 450.0 | 1.93× faster |
| square | 1,024 elements | 386.0 | 199.5 | 1.93× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 15,100.0 | 7,800.0 | 1.94× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 1,600.0 | 1.94× faster |
| Output reuse: rint | 8 × 3, float64 | 310.0 | 160.0 | 1.94× faster |
| Output reuse: concatenate | 8 × 3, float64 | 640.1 | 330.0 | 1.94× faster |
| logical xor | 3 elements | 269.7 | 138.8 | 1.94× faster |
| log | 3 elements | 241.0 | 124.0 | 1.94× faster |
| integer subtract | 3 elements, int64 | 260.7 | 133.9 | 1.95× faster |
| frombuffer.writable | 3 elements | 185.0 | 95.0 | 1.95× faster |
| frombuffer.writable | 1,024 elements | 186.0 | 95.5 | 1.95× faster |
| true divide | 1,024 elements | 498.1 | 255.6 | 1.95× faster |
| arctan2 | 3 elements | 293.8 | 150.1 | 1.96× faster |
| operator.divmod | 3 elements | 614.7 | 314.0 | 1.96× faster |
| Output reuse: negative | 512 × 3, float64 | 530.0 | 270.0 | 1.96× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 12,400.0 | 6,300.0 | 1.97× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,150.0 | 1,600.0 | 1.97× faster |
| Output reuse: square | 8 × 3, float64 | 315.0 | 160.0 | 1.97× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 650.0 | 330.0 | 1.97× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 660.0 | 335.0 | 1.97× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,350.1 | 3,730.0 | 1.97× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,600.0 | 810.0 | 1.98× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 870.0 | 440.0 | 1.98× faster |
| logical or | 3 elements | 272.2 | 137.5 | 1.98× faster |
| log1p | 1,024 elements | 4,966.0 | 2,497.5 | 1.99× faster |
| integer divmod | 3 elements, int64 | 613.2 | 308.1 | 1.99× faster |
| expm1 | 1,024 elements | 3,841.5 | 1,928.0 | 1.99× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,600.0 | 800.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,400.0 | 1,700.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,200.0 | 1,600.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 550.0 | 2.00× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 550.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 550.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,100.0 | 550.0 | 2.00× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,260.0 | 630.0 | 2.00× faster |
| where(condition): 2d | 8 × 2 | 500.0 | 250.0 | 2.00× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,630.0 | 815.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,000.0 | 500.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| in-place floor divide | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place mod | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise and | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise or | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise or | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| in-place bitwise xor | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place left shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place right shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| Arguments: transpose axes | 8 × 3, float64 | 440.0 | 220.0 | 2.00× faster |
| Output reuse: sqrt | 8 × 3, float64 | 320.0 | 160.0 | 2.00× faster |
| Output reuse: cos | 8 × 3, float64 | 400.0 | 200.0 | 2.00× faster |
| Output reuse: logical not | 8 × 3, float64 | 320.0 | 160.0 | 2.00× faster |
| Output reuse: signbit | 512 × 3, float64 | 440.0 | 220.0 | 2.00× faster |
| Output reuse: less equal | 512 × 3, float64 | 660.0 | 330.0 | 2.00× faster |
| squeeze | 1 × 16 × 64 | 237.0 | 118.5 | 2.00× faster |
| fmin.different | 1,024 elements | 422.0 | 211.0 | 2.00× faster |
| sign | 1,024 elements | 718.6 | 358.8 | 2.00× faster |
| empty like | 1,024 elements | 232.5 | 116.0 | 2.00× faster |
| Array method: astype | 3 elements | 235.9 | 117.5 | 2.01× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 20,700.5 | 10,300.0 | 2.01× faster |
| integer negative | 1,024 elements, int64 | 379.9 | 189.0 | 2.01× faster |
| where(condition): 1d | 512 elements | 1,170.0 | 580.0 | 2.02× faster |
| fmax | 1,024 elements | 482.5 | 239.0 | 2.02× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 930.0 | 460.0 | 2.02× faster |
| integer power | 3 elements, int64 | 270.2 | 133.4 | 2.03× faster |
| Output reuse: equal | 512 × 3, float64 | 650.0 | 320.0 | 2.03× faster |
| copy | 3 elements | 297.0 | 146.0 | 2.03× faster |
| Output reuse: sign | 512 × 3, float64 | 1,020.0 | 500.0 | 2.04× faster |
| logical not | 1,024 elements | 729.5 | 356.4 | 2.05× faster |
| Output reuse: tan | 8 × 3, float64 | 410.0 | 200.0 | 2.05× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 820.0 | 400.0 | 2.05× faster |
| Output reuse: log2 | 8 × 3, float64 | 390.0 | 190.0 | 2.05× faster |
| Array protocol: pickle | 3 int64 elements | 4,331.4 | 2,106.0 | 2.06× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 720.1 | 350.0 | 2.06× faster |
| Array method: max | 1,024 elements | 496.6 | 240.9 | 2.06× faster |
| integer operator.add | 3 elements, int64 | 291.5 | 141.4 | 2.06× faster |
| Output reuse: sign | 8 × 3, float64 | 330.0 | 160.0 | 2.06× faster |
| Output reuse: positive | 8 × 3, float64 | 320.0 | 155.0 | 2.06× faster |
| column stack | 1,024 elements | 1,738.0 | 841.5 | 2.07× faster |
| integer operator.negative | 1,024 elements, int64 | 403.3 | 195.2 | 2.07× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,100.0 | 1,500.0 | 2.07× faster |
| Output reuse: abs | 8 × 3, float64 | 310.0 | 150.0 | 2.07× faster |
| Output reuse: signbit | 8 × 3, float64 | 310.0 | 150.0 | 2.07× faster |
| maximum | 1,024 elements | 458.9 | 222.0 | 2.07× faster |
| Output reuse: fmin | 512 × 3, float64 | 910.0 | 440.0 | 2.07× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 600.0 | 290.1 | 2.07× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,360.0 | 1,140.0 | 2.07× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 1,400.0 | 2.07× faster |
| integer pow | 3 elements, int64 | 258.4 | 124.7 | 2.07× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 830.0 | 400.0 | 2.08× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,700.0 | 1,300.0 | 2.08× faster |
| isscalar | 3 elements | 526.5 | 253.5 | 2.08× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 1,100.0 | 2.09× faster |
| Output reuse: fmax | 512 × 3, float64 | 920.0 | 440.0 | 2.09× faster |
| Output reuse: power | 512 × 3, float64 | 10,155.0 | 4,850.0 | 2.09× faster |
| isfinite | 1,024 elements | 354.0 | 169.0 | 2.09× faster |
| Arguments: transpose axes | 512 × 3, float64 | 440.0 | 210.0 | 2.10× faster |
| Output reuse: greater equal | 512 × 3, float64 | 660.0 | 315.0 | 2.10× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 10,700.0 | 5,100.0 | 2.10× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 10,700.0 | 5,100.0 | 2.10× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,070.0 | 510.0 | 2.10× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,050.5 | 500.0 | 2.10× faster |
| Output reuse: expm1 | 512 × 3, float64 | 5,860.0 | 2,785.0 | 2.10× faster |
| integer floor divide | 3 elements, int64 | 258.5 | 122.7 | 2.11× faster |
| signbit | 1,024 elements | 333.0 | 158.0 | 2.11× faster |
| hypot | 3 elements | 281.3 | 133.2 | 2.11× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,600.0 | 1,700.0 | 2.12× faster |
| square | 3 elements | 238.5 | 112.5 | 2.12× faster |
| right shift | 3 elements | 264.1 | 124.3 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,700.0 | 800.0 | 2.12× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 13,600.0 | 6,400.0 | 2.12× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 830.0 | 390.0 | 2.13× faster |
| signbit | 3 elements | 234.5 | 110.0 | 2.13× faster |
| integer maximum | 3 elements, int64 | 264.4 | 124.0 | 2.13× faster |
| Output reuse: negative | 8 × 3, float64 | 320.0 | 150.0 | 2.13× faster |
| Output reuse: trunc | 8 × 3, float64 | 320.0 | 150.0 | 2.13× faster |
| Output reuse: floor | 8 × 3, float64 | 320.0 | 150.0 | 2.13× faster |
| Output reuse: ceil | 8 × 3, float64 | 320.0 | 150.0 | 2.13× faster |
| Output reuse: isnan | 8 × 3, float64 | 320.0 | 150.0 | 2.13× faster |
| Output reuse: isfinite | 8 × 3, float64 | 320.0 | 150.0 | 2.13× faster |
| isscalar | 1,024 elements | 527.0 | 247.0 | 2.13× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 3,000.0 | 1,400.0 | 2.14× faster |
| bitwise or | 3 elements | 259.7 | 120.9 | 2.15× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 430.0 | 200.0 | 2.15× faster |
| add | 1,024 elements | 474.8 | 220.8 | 2.15× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,300.0 | 2.15× faster |
| left shift | 3 elements | 266.9 | 123.8 | 2.16× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,900.0 | 3,200.0 | 2.16× faster |
| Output reuse: expm1 | 8 × 3, float64 | 410.0 | 190.0 | 2.16× faster |
| Output reuse: arcsin | 8 × 3, float64 | 410.0 | 190.0 | 2.16× faster |
| Output reuse: sin | 8 × 3, float64 | 410.1 | 190.0 | 2.16× faster |
| ceil | 1,024 elements | 412.6 | 191.0 | 2.16× faster |
| Output reuse: less | 512 × 3, float64 | 670.0 | 310.0 | 2.16× faster |
| Output reuse: greater | 512 × 3, float64 | 670.0 | 310.0 | 2.16× faster |
| isfinite | 3 elements | 243.5 | 112.5 | 2.16× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,300.0 | 600.0 | 2.17× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,300.0 | 600.0 | 2.17× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,300.0 | 600.0 | 2.17× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,600.0 | 1,200.0 | 2.17× faster |
| Output reuse: log | 8 × 3, float64 | 390.0 | 180.0 | 2.17× faster |
| Output reuse: exp | 8 × 3, float64 | 390.0 | 180.0 | 2.17× faster |
| absolute | 1,024 elements | 393.9 | 180.6 | 2.18× faster |
| copysign | 1,024 elements | 704.5 | 323.0 | 2.18× faster |
| abs | 1,024 elements | 396.1 | 181.6 | 2.18× faster |
| minimum | 1,024 elements | 483.7 | 221.6 | 2.18× faster |
| floor | 1,024 elements | 392.8 | 179.8 | 2.18× faster |
| isinf | 3 elements | 242.5 | 111.0 | 2.18× faster |
| Output reuse: invert | 512 × 3, int64 | 590.0 | 270.0 | 2.19× faster |
| sin | 3 elements | 239.9 | 109.6 | 2.19× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 1,050.0 | 2.19× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,850.0 | 1,300.0 | 2.19× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,850.0 | 1,300.0 | 2.19× faster |
| Output reuse: floor divide | 8 × 3, float64 | 570.0 | 260.0 | 2.19× faster |
| cos | 3 elements | 251.1 | 114.3 | 2.20× faster |
| bitwise and | 3 elements | 263.9 | 120.1 | 2.20× faster |
| bitwise xor | 3 elements | 261.9 | 119.1 | 2.20× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| in-place bitwise and | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| in-place left shift | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| in-place right shift | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| integer minimum | 3 elements, int64 | 259.0 | 117.7 | 2.20× faster |
| Arguments: astype dtype | 512 × 3, float64 | 595.0 | 270.0 | 2.20× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 430.0 | 195.0 | 2.21× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,600.0 | 4,800.0 | 2.21× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,650.5 | 1,200.0 | 2.21× faster |
| greater equal | 3 elements | 270.5 | 122.4 | 2.21× faster |
| Output reuse: arccos | 8 × 3, float64 | 420.0 | 190.0 | 2.21× faster |
| integer not equal | 3 elements, int64 | 258.8 | 117.0 | 2.21× faster |
| integer mod | 3 elements, int64 | 258.9 | 117.0 | 2.21× faster |
| Output reuse: invert | 8 × 3, int64 | 310.0 | 140.0 | 2.21× faster |
| Array method: astype | 1,024 elements | 486.0 | 219.1 | 2.22× faster |
| Output reuse: not equal | 512 × 3, float64 | 710.0 | 320.0 | 2.22× faster |
| equal | 3 elements | 268.8 | 121.0 | 2.22× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,000.0 | 450.0 | 2.22× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,000.0 | 450.0 | 2.22× faster |
| arcsin | 1,024 elements | 4,083.5 | 1,835.5 | 2.22× faster |
| integer operator.multiply | 3 elements, int64 | 304.2 | 136.7 | 2.23× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,450.0 | 1,100.0 | 2.23× faster |
| tan | 3 elements | 238.2 | 106.9 | 2.23× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 13,400.0 | 6,000.0 | 2.23× faster |
| size | 3 elements | 201.0 | 90.0 | 2.23× faster |
| integer less | 3 elements, int64 | 261.9 | 117.1 | 2.24× faster |
| minimum | 3 elements | 271.8 | 121.5 | 2.24× faster |
| integer less equal | 3 elements, int64 | 262.1 | 117.1 | 2.24× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,300.0 | 4,600.0 | 2.24× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,250.0 | 2.24× faster |
| Output reuse: remainder | 8 × 3, float64 | 560.0 | 250.0 | 2.24× faster |
| integer greater equal | 3 elements, int64 | 262.0 | 116.8 | 2.24× faster |
| interp.periodic | 1,024 elements | 24,833.7 | 11,065.6 | 2.24× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,100.0 | 490.1 | 2.24× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 21,100.0 | 9,400.0 | 2.24× faster |
| arccos | 3 elements | 241.5 | 107.4 | 2.25× faster |
| left shift | 1,024 elements | 535.7 | 238.2 | 2.25× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 400.0 | 2.25× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 400.0 | 2.25× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| isnan | 3 elements | 251.0 | 111.5 | 2.25× faster |
| integer remainder | 3 elements, int64 | 263.0 | 116.8 | 2.25× faster |
| 3D vector component-wise division | pre-existing rows | 297.3 | 131.9 | 2.25× faster |
| right shift | 1,024 elements | 576.6 | 255.8 | 2.25× faster |
| size | 1,024 elements | 202.0 | 89.5 | 2.26× faster |
| Output reuse: fabs | 8 × 3, float64 | 340.0 | 150.0 | 2.27× faster |
| atleast 2d | 1,024 elements | 373.5 | 164.5 | 2.27× faster |
| integer greater | 3 elements, int64 | 263.9 | 116.1 | 2.27× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,320.0 | 1,020.0 | 2.27× faster |
| atleast 1d | 3 elements | 205.0 | 90.0 | 2.28× faster |
| integer operator.power | 3 elements, int64 | 284.9 | 124.9 | 2.28× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,650.5 | 1,600.0 | 2.28× faster |
| atleast 1d | 1,024 elements | 206.5 | 90.5 | 2.28× faster |
| integer add | 1,024 elements, int64 | 498.1 | 218.2 | 2.28× faster |
| integer equal | 3 elements, int64 | 272.8 | 119.4 | 2.28× faster |
| integer operator.subtract | 3 elements, int64 | 297.7 | 130.2 | 2.29× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,300.0 | 4,500.0 | 2.29× faster |
| Output reuse: cos | 512 × 3, float64 | 5,725.1 | 2,500.0 | 2.29× faster |
| logical and | 3 elements | 288.0 | 125.7 | 2.29× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 19,250.5 | 8,400.0 | 2.29× faster |
| column stack | 3 elements | 1,111.5 | 484.5 | 2.29× faster |
| unravel index | 1,024 elements | 1,796.5 | 781.5 | 2.30× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,150.0 | 500.0 | 2.30× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,150.0 | 500.0 | 2.30× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,150.0 | 500.0 | 2.30× faster |
| 2D vector component-wise division | pre-existing rows | 300.9 | 130.8 | 2.30× faster |
| copysign | 3 elements | 260.0 | 113.0 | 2.30× faster |
| less equal | 3 elements | 269.7 | 117.2 | 2.30× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,050.0 | 455.0 | 2.31× faster |
| atleast 2d | 3 elements | 381.0 | 165.0 | 2.31× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 11,100.0 | 4,800.0 | 2.31× faster |
| sign | 3 elements | 238.0 | 102.9 | 2.31× faster |
| integer positive | 3 elements, int64 | 234.9 | 101.5 | 2.31× faster |
| vstack | 1,024 elements | 1,650.5 | 712.5 | 2.32× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,600.0 | 1,550.5 | 2.32× faster |
| greater | 3 elements | 268.9 | 115.7 | 2.32× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,000.0 | 4,300.0 | 2.33× faster |
| invert | 3 elements | 231.6 | 99.5 | 2.33× faster |
| less | 3 elements | 269.6 | 115.6 | 2.33× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 7,000.0 | 3,000.0 | 2.33× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,610.0 | 690.0 | 2.33× faster |
| bincount | 3 elements | 255.5 | 109.5 | 2.33× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.5 | 1,200.0 | 2.33× faster |
| bitwise not | 3 elements | 246.1 | 105.3 | 2.34× faster |
| Output reuse: vecdot | 8 × 3, float64 | 690.0 | 295.1 | 2.34× faster |
| searchsorted | 1,024 elements | 9,743.6 | 4,166.5 | 2.34× faster |
| bitwise invert | 3 elements | 233.7 | 99.9 | 2.34× faster |
| Output reuse: log10 | 8 × 3, float64 | 445.0 | 190.0 | 2.34× faster |
| sqrt | 3 elements | 229.6 | 98.0 | 2.34× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,700.0 | 1,150.0 | 2.35× faster |
| Output reuse: sinh | 8 × 3, float64 | 470.0 | 200.0 | 2.35× faster |
| negative | 1,024 elements | 418.5 | 178.0 | 2.35× faster |
| operator.left shift | 1,024 elements | 564.1 | 239.4 | 2.36× faster |
| Output reuse: isinf | 8 × 3, float64 | 330.0 | 140.0 | 2.36× faster |
| integer operator.bitwise and | 3 elements, int64 | 300.1 | 127.3 | 2.36× faster |
| integer operator.add | 1,024 elements, int64 | 538.2 | 228.3 | 2.36× faster |
| operator.right shift | 1,024 elements | 602.9 | 255.6 | 2.36× faster |
| 3D vector absolute value | pre-existing rows | 236.0 | 99.9 | 2.36× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,300.0 | 550.0 | 2.36× faster |
| integer operator.greater equal | 3 elements, int64 | 281.9 | 119.1 | 2.37× faster |
| vstack | 3 elements | 1,260.5 | 532.0 | 2.37× faster |
| integer negative | 3 elements, int64 | 236.0 | 99.4 | 2.37× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,850.0 | 1,200.0 | 2.38× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,850.5 | 1,200.0 | 2.38× faster |
| integer abs | 3 elements, int64 | 235.5 | 99.0 | 2.38× faster |
| operator.floordiv | 3 elements | 292.6 | 123.0 | 2.38× faster |
| integer absolute | 3 elements, int64 | 236.3 | 99.0 | 2.39× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,450.1 | 2,700.0 | 2.39× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,350.0 | 1,400.0 | 2.39× faster |
| fmin | 3 elements | 268.0 | 112.0 | 2.39× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 500.0 | 2.40× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 500.0 | 2.40× faster |
| power | 1,024 elements | 6,847.0 | 2,848.3 | 2.40× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,100.0 | 4,200.0 | 2.40× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 19,001.0 | 7,900.0 | 2.41× faster |
| not equal | 3 elements | 280.6 | 116.6 | 2.41× faster |
| operator.right shift | 3 elements | 309.1 | 128.3 | 2.41× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,650.5 | 1,100.0 | 2.41× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,000.0 | 4,150.0 | 2.41× faster |
| 2D vector absolute value | pre-existing rows | 234.6 | 97.3 | 2.41× faster |
| array equiv | 1,024 elements | 1,231.0 | 510.5 | 2.41× faster |
| integer abs | 1,024 elements, int64 | 460.9 | 190.9 | 2.41× faster |
| diag | 32 elements | 943.0 | 390.5 | 2.41× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,900.0 | 1,200.0 | 2.42× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 2,950.0 | 1,220.0 | 2.42× faster |
| negative | 3 elements | 237.0 | 98.0 | 2.42× faster |
| maximum | 3 elements | 277.2 | 114.6 | 2.42× faster |
| pow | 1,024 elements | 6,851.4 | 2,832.0 | 2.42× faster |
| integer floor divide | 1,024 elements, int64 | 1,203.0 | 497.1 | 2.42× faster |
| fmax | 3 elements | 284.5 | 117.5 | 2.42× faster |
| integer operator.less | 3 elements, int64 | 282.9 | 116.8 | 2.42× faster |
| operator.divmod | 1,024 elements | 1,970.4 | 813.3 | 2.42× faster |
| integer operator.remainder | 3 elements, int64 | 282.6 | 116.5 | 2.43× faster |
| integer operator.bitwise or | 3 elements, int64 | 288.8 | 118.4 | 2.44× faster |
| nonzero | 3 elements | 413.5 | 169.5 | 2.44× faster |
| integer absolute | 1,024 elements, int64 | 469.7 | 192.4 | 2.44× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 10,500.0 | 4,300.0 | 2.44× faster |
| integer operator.less equal | 3 elements, int64 | 285.2 | 116.7 | 2.44× faster |
| integer operator.greater | 3 elements, int64 | 298.7 | 122.1 | 2.45× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,640.0 | 670.0 | 2.45× faster |
| operator.xor | 3 elements | 297.0 | 121.0 | 2.45× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,800.0 | 4,800.0 | 2.46× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,950.5 | 1,200.0 | 2.46× faster |
| integer operator.not equal | 3 elements, int64 | 287.0 | 116.6 | 2.46× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,100.0 | 4,500.0 | 2.47× faster |
| integer operator.equal | 3 elements, int64 | 292.0 | 118.3 | 2.47× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 850.0 | 2.47× faster |
| operator.left shift | 3 elements | 301.5 | 121.9 | 2.47× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 470.0 | 190.0 | 2.47× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 470.0 | 190.0 | 2.47× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 11,655.0 | 4,710.1 | 2.47× faster |
| logical not | 3 elements | 257.7 | 104.1 | 2.48× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,650.0 | 4,700.0 | 2.48× faster |
| integer positive | 1,024 elements, int64 | 481.0 | 193.9 | 2.48× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,550.1 | 2,640.0 | 2.48× faster |
| Arguments: tobytes order | 512 × 3, float64 | 820.0 | 330.0 | 2.48× faster |
| around.decimals | 3 elements | 1,575.0 | 633.5 | 2.49× faster |
| absolute | 3 elements | 239.7 | 96.4 | 2.49× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,700.0 | 3,900.0 | 2.49× faster |
| result type | 3 elements | 182.7 | 73.4 | 2.49× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,000.0 | 4,000.0 | 2.50× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 10,500.0 | 4,200.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,500.0 | 1,000.0 | 2.50× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,100.0 | 440.0 | 2.50× faster |
| operator.floordiv | 1,024 elements | 1,255.7 | 502.2 | 2.50× faster |
| unravel index | 3 elements | 530.5 | 212.0 | 2.50× faster |
| round.decimals | 3 elements | 1,579.0 | 630.5 | 2.50× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,130.0 | 450.0 | 2.51× faster |
| integer operator.positive | 1,024 elements, int64 | 502.4 | 200.0 | 2.51× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,800.0 | 3,900.0 | 2.51× faster |
| Arguments: unique equal nan | 512 elements | 7,145.1 | 2,840.1 | 2.52× faster |
| Output reuse: power | 8 × 3, float64 | 630.0 | 250.0 | 2.52× faster |
| Output reuse: divmod | 512 × 3, float64 | 7,485.0 | 2,970.0 | 2.52× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,850.5 | 4,300.0 | 2.52× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,850.5 | 4,300.0 | 2.52× faster |
| full | 1,024 elements | 707.0 | 280.0 | 2.52× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,390.1 | 550.0 | 2.53× faster |
| around.decimals | 1,024 elements | 2,180.5 | 862.0 | 2.53× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,580.0 | 1,415.1 | 2.53× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,620.0 | 640.0 | 2.53× faster |
| frombuffer | 3 elements | 220.5 | 87.0 | 2.53× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,300.0 | 1,300.0 | 2.54× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,300.0 | 1,300.0 | 2.54× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,300.0 | 1,300.0 | 2.54× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,300.0 | 1,300.0 | 2.54× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,300.0 | 1,300.0 | 2.54× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,050.0 | 1,200.0 | 2.54× faster |
| floor | 3 elements | 234.6 | 92.3 | 2.54× faster |
| frombuffer | 1,024 elements | 220.0 | 86.5 | 2.54× faster |
| positive | 3 elements | 245.6 | 96.5 | 2.55× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,100.0 | 2.55× faster |
| abs | 3 elements | 243.2 | 95.2 | 2.55× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| arccos | 1,024 elements | 4,674.2 | 1,828.7 | 2.56× faster |
| array equal | 1,024 elements | 1,069.5 | 418.0 | 2.56× faster |
| divmod | 1,024 elements | 5,524.8 | 2,159.0 | 2.56× faster |
| integer operator.invert | 3 elements, int64 | 252.6 | 98.6 | 2.56× faster |
| bool | scalar 1,024 | 193.5 | 75.5 | 2.56× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,150.5 | 3,950.0 | 2.57× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,800.0 | 700.0 | 2.57× faster |
| diag | 3 elements | 750.0 | 291.5 | 2.57× faster |
| Array method: prod | 3 elements | 457.0 | 177.5 | 2.57× faster |
| 3D vector unary plus | pre-existing rows | 264.8 | 102.7 | 2.58× faster |
| Output reuse: fmax | 8 × 3, float64 | 490.0 | 190.0 | 2.58× faster |
| Output reuse: fmin | 8 × 3, float64 | 490.0 | 190.0 | 2.58× faster |
| ceil | 3 elements | 249.2 | 96.6 | 2.58× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,265.0 | 490.0 | 2.58× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,100.0 | 1,200.0 | 2.58× faster |
| variable-count repeat | 512 elements, float64, reversed | 10,600.0 | 4,100.0 | 2.59× faster |
| integer operator.absolute | 1,024 elements, int64 | 483.3 | 186.7 | 2.59× faster |
| log2 | 1,024 elements | 3,602.0 | 1,391.0 | 2.59× faster |
| result type | 1,024 elements | 181.8 | 70.2 | 2.59× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,850.0 | 1,100.0 | 2.59× faster |
| integer operator.negative | 3 elements, int64 | 269.9 | 104.1 | 2.59× faster |
| bitwise not | 1,024 elements | 500.4 | 193.0 | 2.59× faster |
| round.decimals | 1,024 elements | 2,226.0 | 858.0 | 2.59× faster |
| Output reuse: log | 512 × 3, float64 | 5,300.1 | 2,040.0 | 2.60× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,000.0 | 2.60× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,300.0 | 500.0 | 2.60× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,300.0 | 500.0 | 2.60× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,300.0 | 500.0 | 2.60× faster |
| integer divmod | 1,024 elements, int64 | 2,044.8 | 786.4 | 2.60× faster |
| Output reuse: log2 | 512 × 3, float64 | 5,290.1 | 2,030.1 | 2.61× faster |
| bool | scalar 3 | 197.0 | 75.5 | 2.61× faster |
| where(condition): 2d | 512 × 2 | 4,190.0 | 1,605.0 | 2.61× faster |
| Output reuse: copysign | 8 × 3, float64 | 470.0 | 180.0 | 2.61× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,450.0 | 4,000.0 | 2.61× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,200.0 | 3,900.0 | 2.62× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,400.0 | 1,300.0 | 2.62× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,400.0 | 1,300.0 | 2.62× faster |
| power | 3 elements | 283.0 | 108.2 | 2.62× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,100.0 | 800.0 | 2.62× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 800.0 | 2.62× faster |
| pow | 3 elements | 282.5 | 107.6 | 2.63× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,250.5 | 3,900.0 | 2.63× faster |
| 2D vector unary plus | pre-existing rows | 266.1 | 101.1 | 2.63× faster |
| shape | 3 elements | 183.0 | 69.5 | 2.63× faster |
| invert | 1,024 elements | 470.9 | 178.5 | 2.64× faster |
| shape | 1,024 elements | 183.5 | 69.5 | 2.64× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,100.0 | 4,200.5 | 2.64× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,700.0 | 1,400.0 | 2.64× faster |
| Array method: min | 3 elements | 404.3 | 152.9 | 2.64× faster |
| log | 1,024 elements | 3,686.0 | 1,392.5 | 2.65× faster |
| Output reuse: floor divide | 512 × 3, float64 | 7,175.0 | 2,710.0 | 2.65× faster |
| Array method: max | 3 elements | 404.6 | 152.8 | 2.65× faster |
| variable-count repeat | 512 elements, int64, reversed | 10,600.0 | 4,000.5 | 2.65× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 286.5 | 108.0 | 2.65× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 770.0 | 290.0 | 2.66× faster |
| integer operator.positive | 3 elements, int64 | 270.0 | 101.5 | 2.66× faster |
| reshape | 3 elements | 520.5 | 195.5 | 2.66× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,225.0 | 460.0 | 2.66× faster |
| sinh | 1,024 elements | 6,421.5 | 2,410.5 | 2.66× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,400.0 | 900.0 | 2.67× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,400.0 | 900.0 | 2.67× faster |
| Output reuse: divide | 8 × 3, float64 | 480.0 | 180.0 | 2.67× faster |
| diagonal | 32 × 32 | 507.0 | 189.5 | 2.68× faster |
| Arguments: reshape copy | 8 × 3, float64 | 830.0 | 310.0 | 2.68× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,600.0 | 4,700.0 | 2.68× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,230.0 | 830.0 | 2.69× faster |
| add | 3 elements | 277.4 | 103.2 | 2.69× faster |
| Arguments: index range | 512 × 3, float64 | 17,105.2 | 6,360.1 | 2.69× faster |
| diagonal | 1 × 3 | 507.0 | 188.5 | 2.69× faster |
| integer operator.invert | 1,024 elements, int64 | 477.7 | 177.5 | 2.69× faster |
| transpose | 16 × 64 | 307.5 | 114.0 | 2.70× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,160.0 | 430.0 | 2.70× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,700.0 | 4,700.0 | 2.70× faster |
| integer operator.absolute | 3 elements, int64 | 263.6 | 97.4 | 2.71× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,250.0 | 1,200.0 | 2.71× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,250.0 | 1,200.0 | 2.71× faster |
| sin out | 512 elements | 2,250.0 | 830.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| Output reuse: hypot | 8 × 3, float64 | 570.0 | 210.0 | 2.71× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,400.0 | 1,250.0 | 2.72× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,700.0 | 4,300.0 | 2.72× faster |
| Output reuse: add | 8 × 3, float64 | 490.0 | 180.0 | 2.72× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,000.0 | 1,100.0 | 2.73× faster |
| eye | 2 × 2 | 742.0 | 272.0 | 2.73× faster |
| array equiv | 3 elements | 1,005.5 | 368.0 | 2.73× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 3,970.0 | 1,450.0 | 2.74× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,150.0 | 420.0 | 2.74× faster |
| eye | 32 × 32 | 1,006.5 | 367.5 | 2.74× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,890.0 | 690.0 | 2.74× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,330.0 | 850.0 | 2.74× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,250.0 | 4,100.0 | 2.74× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,400.0 | 4,150.5 | 2.75× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,100.0 | 400.0 | 2.75× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,100.0 | 400.0 | 2.75× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,200.0 | 800.0 | 2.75× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,200.0 | 800.0 | 2.75× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,900.0 | 690.0 | 2.75× faster |
| transpose | 1 × 3 | 314.0 | 114.0 | 2.75× faster |
| bitwise invert | 1,024 elements | 527.4 | 191.2 | 2.76× faster |
| arange | 3 elements | 326.7 | 118.3 | 2.76× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,300.5 | 4,450.0 | 2.76× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,240.0 | 810.0 | 2.77× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,450.5 | 4,500.0 | 2.77× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D vector negation | pre-existing rows | 257.3 | 92.9 | 2.77× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,200.0 | 4,400.5 | 2.77× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,100.0 | 2,200.0 | 2.77× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,500.0 | 900.0 | 2.78× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,500.0 | 900.0 | 2.78× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 900.0 | 2.78× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 900.0 | 2.78× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,500.0 | 900.0 | 2.78× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,000.0 | 1,800.0 | 2.78× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,000.0 | 1,800.0 | 2.78× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 13,200.0 | 4,750.5 | 2.78× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 12,100.0 | 4,350.0 | 2.78× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,950.0 | 700.0 | 2.79× faster |
| Output reuse: sin | 512 × 3, float64 | 6,220.0 | 2,230.0 | 2.79× faster |
| subtract | 3 elements | 260.7 | 93.4 | 2.79× faster |
| Output reuse: logical not | 512 × 3, float64 | 950.0 | 340.0 | 2.79× faster |
| outer | 1,024 elements | 6,396.5 | 2,288.0 | 2.80× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,400.0 | 500.0 | 2.80× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,400.0 | 500.0 | 2.80× faster |
| arctan2 | 1,024 elements | 8,450.5 | 3,014.5 | 2.80× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,500.0 | 4,100.0 | 2.80× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,500.0 | 4,100.0 | 2.80× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,150.0 | 410.0 | 2.80× faster |
| multiply | 3 elements | 261.1 | 93.0 | 2.81× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,650.0 | 1,300.0 | 2.81× faster |
| full like | 1,024 elements | 856.0 | 304.5 | 2.81× faster |
| Array method: any | 3 elements | 739.5 | 262.5 | 2.82× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,800.0 | 1,700.0 | 2.82× faster |
| Output reuse: subtract | 8 × 3, float64 | 480.0 | 170.0 | 2.82× faster |
| Output reuse: multiply | 8 × 3, float64 | 480.0 | 170.0 | 2.82× faster |
| Output reuse: maximum | 8 × 3, float64 | 480.0 | 170.0 | 2.82× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,900.0 | 4,200.0 | 2.83× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,400.0 | 1,200.0 | 2.83× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 7,100.0 | 2,500.0 | 2.84× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 950.0 | 2.84× faster |
| flip | 3 elements | 345.5 | 121.5 | 2.84× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,195.0 | 420.0 | 2.85× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,700.0 | 1,300.0 | 2.85× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,250.0 | 4,300.0 | 2.85× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,070.0 | 725.0 | 2.86× faster |
| count nonzero | 3 elements | 228.5 | 80.0 | 2.86× faster |
| random.randint | 1,024 elements | 8,769.6 | 3,070.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,000.0 | 700.0 | 2.86× faster |
| ones | 1,024 elements | 844.1 | 294.4 | 2.87× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,150.5 | 750.0 | 2.87× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,600.0 | 2,300.0 | 2.87× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,200.5 | 4,250.0 | 2.87× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,600.0 | 1,600.0 | 2.88× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,560.0 | 890.0 | 2.88× faster |
| sort | 3 elements, non-monotonic | 561.0 | 195.0 | 2.88× faster |
| Output reuse: minimum | 8 × 3, float64 | 490.1 | 170.0 | 2.88× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,600.0 | 900.0 | 2.89× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,600.0 | 900.0 | 2.89× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 900.0 | 2.89× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,600.5 | 900.0 | 2.89× faster |
| Output reuse: sinh | 512 × 3, float64 | 10,290.1 | 3,560.0 | 2.89× faster |
| stack | 1,024 elements | 1,883.4 | 651.0 | 2.89× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 16,500.0 | 5,700.5 | 2.89× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,000.0 | 2.90× faster |
| flip | 1,024 elements | 349.5 | 120.5 | 2.90× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,900.0 | 4,100.0 | 2.90× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,900.5 | 4,100.0 | 2.90× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,200.0 | 4,200.0 | 2.90× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,700.0 | 2,650.0 | 2.91× faster |
| 2D vector addition | pre-existing rows | 288.3 | 98.9 | 2.92× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 7,000.0 | 2,400.0 | 2.92× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 7,450.5 | 2,550.5 | 2.92× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,800.0 | 1,300.0 | 2.92× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,800.0 | 1,300.0 | 2.92× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,050.0 | 700.5 | 2.93× faster |
| logical xor | 1,024 elements | 923.9 | 315.7 | 2.93× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,000.0 | 4,100.0 | 2.93× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,050.0 | 700.0 | 2.93× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,050.0 | 700.0 | 2.93× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,050.0 | 700.0 | 2.93× faster |
| Arguments: take clip | 8 × 3, float64 | 820.0 | 280.0 | 2.93× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,965.0 | 1,010.0 | 2.94× faster |
| Output reuse: sum | 512 × 3, float64 | 5,060.1 | 1,720.0 | 2.94× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,650.0 | 900.0 | 2.94× faster |
| nanmax | 1,024 elements, finite/NaN | 1,810.5 | 614.5 | 2.95× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 13,000.0 | 4,400.5 | 2.95× faster |
| squeeze | 1 × 3 | 229.5 | 77.5 | 2.96× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 7,700.0 | 2,600.0 | 2.96× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,000.0 | 1,350.0 | 2.96× faster |
| fmin.different | 3 elements | 240.0 | 81.0 | 2.96× faster |
| Output reuse: left shift | 512 × 3, int64 | 830.0 | 280.0 | 2.96× faster |
| Output reuse: right shift | 512 × 3, int64 | 830.0 | 280.0 | 2.96× faster |
| normalize | 1,024 elements | 2,028.2 | 683.1 | 2.97× faster |
| integer pow | 1,024 elements, int64 | 1,505.2 | 506.5 | 2.97× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,200.0 | 4,100.0 | 2.98× faster |
| trace | 32 × 32 | 763.0 | 255.0 | 2.99× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,900.0 | 1,300.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,000.0 | 2,000.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,100.0 | 700.0 | 3.00× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,400.0 | 800.0 | 3.00× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,600.0 | 1,200.0 | 3.00× faster |
| in-place floor divide | 1,024 elements | 1,800.0 | 600.0 | 3.00× faster |
| nanmin | 1,024 elements, finite/NaN | 1,842.0 | 614.0 | 3.00× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.5 | 1,000.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,800.5 | 600.0 | 3.00× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 405.8 | 135.2 | 3.00× faster |
| int64 | scalar 3 | 222.5 | 74.0 | 3.01× faster |
| all | 1,024 elements | 1,348.2 | 447.9 | 3.01× faster |
| Output reuse: clip | 8 × 3, float64 | 1,450.0 | 480.0 | 3.02× faster |
| integer power | 1,024 elements, int64 | 1,590.6 | 526.3 | 3.02× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,300.0 | 760.0 | 3.03× faster |
| int64 | scalar 1,024 | 222.5 | 73.5 | 3.03× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,500.0 | 5,100.0 | 3.04× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 7,000.0 | 2,300.0 | 3.04× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,700.0 | 2,200.0 | 3.05× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,700.0 | 2,200.0 | 3.05× faster |
| intp | scalar 3 | 224.0 | 73.5 | 3.05× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,135.0 | 700.0 | 3.05× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,750.0 | 900.0 | 3.06× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,750.0 | 900.0 | 3.06× faster |
| 3D vector negation | pre-existing rows | 285.7 | 93.5 | 3.06× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,950.5 | 2,600.0 | 3.06× faster |
| intp | scalar 1,024 | 228.0 | 74.5 | 3.06× faster |
| Output reuse: equal | 8 × 3, float64 | 490.0 | 160.0 | 3.06× faster |
| Output reuse: not equal | 8 × 3, float64 | 490.0 | 160.0 | 3.06× faster |
| Output reuse: less | 8 × 3, float64 | 490.0 | 160.0 | 3.06× faster |
| Output reuse: less equal | 8 × 3, float64 | 490.0 | 160.0 | 3.06× faster |
| Output reuse: greater | 8 × 3, float64 | 490.0 | 160.0 | 3.06× faster |
| array equal | 3 elements | 842.5 | 274.5 | 3.07× faster |
| Arguments: take wrap | 8 × 3, float64 | 830.0 | 270.0 | 3.07× faster |
| Arguments: interp period | 512 elements | 9,870.1 | 3,210.0 | 3.07× faster |
| divmod | 3 elements | 618.2 | 201.0 | 3.08× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,000.0 | 1,300.0 | 3.08× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 650.0 | 3.08× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,850.0 | 600.0 | 3.08× faster |
| fliplr | 3 elements | 277.5 | 90.0 | 3.08× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 1,850.5 | 600.0 | 3.08× faster |
| Output reuse: std | 512 × 3, float64 | 15,140.2 | 4,900.0 | 3.09× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,400.0 | 1,100.0 | 3.09× faster |
| frombuffer.offset | 3 elements | 411.5 | 133.0 | 3.09× faster |
| trace | 1 × 3 | 757.0 | 244.0 | 3.10× faster |
| take | 1,024 elements | 1,380.0 | 444.0 | 3.11× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 900.0 | 3.11× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,800.0 | 900.0 | 3.11× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,170.1 | 695.0 | 3.12× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,300.5 | 4,900.0 | 3.12× faster |
| frombuffer.offset | 1,024 elements | 415.5 | 133.0 | 3.12× faster |
| fliplr | 1,024 elements | 276.5 | 88.5 | 3.12× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,500.0 | 2,400.0 | 3.12× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 5,000.0 | 1,600.0 | 3.12× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 5,000.0 | 1,600.0 | 3.12× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,001.0 | 4,800.0 | 3.13× faster |
| integer operator.power | 1,024 elements, int64 | 1,546.0 | 494.2 | 3.13× faster |
| Output reuse: greater equal | 8 × 3, float64 | 485.0 | 155.0 | 3.13× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 7,200.0 | 2,300.0 | 3.13× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 7,200.0 | 2,300.0 | 3.13× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 7,200.0 | 2,300.0 | 3.13× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,200.0 | 700.0 | 3.14× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,200.0 | 700.0 | 3.14× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,600.5 | 2,100.0 | 3.14× faster |
| isneginf | 1,024 elements | 1,093.0 | 347.0 | 3.15× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,300.0 | 2,000.0 | 3.15× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,800.0 | 5,000.0 | 3.16× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,900.0 | 600.0 | 3.17× faster |
| 3D vector component-wise multiplication | pre-existing rows | 289.5 | 91.4 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.5 | 600.0 | 3.17× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,700.0 | 850.5 | 3.17× faster |
| Array method: sum | 1,024 elements | 568.0 | 178.9 | 3.17× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 850.0 | 3.18× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 13,200.0 | 4,150.5 | 3.18× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,500.0 | 1,100.0 | 3.18× faster |
| Arguments: std dtype | 512 × 3, float64 | 15,085.1 | 4,740.0 | 3.18× faster |
| arange | 1,024 elements | 657.4 | 206.5 | 3.18× faster |
| 3D vector addition | pre-existing rows | 304.2 | 95.5 | 3.19× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,300.0 | 4,800.0 | 3.19× faster |
| Arguments: std correction | 512 × 3, float64 | 15,055.1 | 4,720.1 | 3.19× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,700.0 | 2,100.0 | 3.19× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,700.0 | 2,100.0 | 3.19× faster |
| count nonzero | 1,024 elements | 509.0 | 159.5 | 3.19× faster |
| reshape | 1,024 elements | 694.0 | 217.0 | 3.20× faster |
| flatnonzero | 3 elements | 755.0 | 235.5 | 3.21× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,100.0 | 4,700.0 | 3.21× faster |
| 2D vector subtraction | pre-existing rows | 302.7 | 93.9 | 3.22× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,450.0 | 2,000.0 | 3.23× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,000.0 | 4,650.0 | 3.23× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,100.0 | 650.0 | 3.23× faster |
| argmax | 1,024 elements | 1,102.5 | 341.0 | 3.23× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,800.0 | 2,100.0 | 3.24× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,800.0 | 2,100.0 | 3.24× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,450.5 | 2,300.0 | 3.24× faster |
| positive | 1,024 elements | 628.4 | 193.9 | 3.24× faster |
| Array protocol: repr | 1,024 int64 elements | 17,897.6 | 5,515.6 | 3.24× faster |
| Array protocol: iter | 3 int64 elements | 476.4 | 146.8 | 3.25× faster |
| stack | 3 elements | 1,353.6 | 417.1 | 3.25× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,965.0 | 605.0 | 3.25× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,950.0 | 600.0 | 3.25× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,950.0 | 600.0 | 3.25× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,950.0 | 600.0 | 3.25× faster |
| Output reuse: positive | 512 × 3, float64 | 910.0 | 280.0 | 3.25× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 620.0 | 190.0 | 3.26× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,200.0 | 2,200.0 | 3.27× faster |
| integer remainder | 1,024 elements, int64 | 1,694.3 | 516.3 | 3.28× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,499.8 | 456.0 | 3.29× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,300.0 | 1,000.0 | 3.30× faster |
| Arguments: index range | 8 × 3, float64 | 1,520.0 | 460.0 | 3.30× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 16,550.5 | 5,000.0 | 3.31× faster |
| identity | 32 × 32 | 1,371.0 | 414.0 | 3.31× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 530.0 | 160.0 | 3.31× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,650.0 | 1,100.0 | 3.32× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,000.0 | 1,200.0 | 3.33× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,000.0 | 1,200.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 900.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,500.0 | 1,050.0 | 3.33× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 900.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,000.0 | 1,200.0 | 3.33× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,100.0 | 330.0 | 3.33× faster |
| diff | 1,024 elements | 1,596.5 | 477.5 | 3.34× faster |
| broadcast arrays | 1,024 elements | 922.0 | 275.5 | 3.35× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,350.0 | 1,000.0 | 3.35× faster |
| 2D vector component-wise multiplication | pre-existing rows | 304.2 | 90.8 | 3.35× faster |
| Arguments: full like shape | 8 × 3, float64 | 905.1 | 270.0 | 3.35× faster |
| Output reuse: log10 | 512 × 3, float64 | 7,600.1 | 2,265.0 | 3.36× faster |
| broadcast arrays | 3 elements | 925.0 | 275.5 | 3.36× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,150.0 | 640.0 | 3.36× faster |
| random.rand | 3 elements | 438.5 | 130.5 | 3.36× faster |
| Arguments: std ddof | 512 × 3, float64 | 16,010.1 | 4,760.0 | 3.36× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,700.0 | 1,100.0 | 3.36× faster |
| Array method: prod | 1,024 elements | 1,660.0 | 493.0 | 3.37× faster |
| ix  | 1,024 elements | 1,730.3 | 513.8 | 3.37× faster |
| remainder | 1,024 elements | 4,896.4 | 1,452.6 | 3.37× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,250.0 | 2,150.0 | 3.37× faster |
| integer mod | 1,024 elements, int64 | 1,635.0 | 484.6 | 3.37× faster |
| Output reuse: remainder | 512 × 3, float64 | 7,120.0 | 2,110.0 | 3.37× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 800.0 | 3.38× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 800.0 | 3.38× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 800.0 | 3.38× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 800.0 | 3.38× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 540.0 | 160.0 | 3.38× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 540.0 | 160.0 | 3.38× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,230.0 | 660.0 | 3.38× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,300.0 | 2,150.0 | 3.40× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 500.0 | 3.40× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,400.5 | 1,000.0 | 3.40× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 533.9 | 157.0 | 3.40× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,500.0 | 2,200.0 | 3.41× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,750.0 | 1,100.0 | 3.41× faster |
| cumprod | 1,024 elements | 4,510.0 | 1,322.0 | 3.41× faster |
| moveaxis | 16 × 64 | 2,021.5 | 592.0 | 3.41× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,050.0 | 600.0 | 3.42× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,100.0 | 1,200.0 | 3.42× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,200.0 | 3.42× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,050.5 | 600.0 | 3.42× faster |
| matmul | 3 elements | 490.7 | 143.5 | 3.42× faster |
| moveaxis | 1 × 3 | 2,020.5 | 590.0 | 3.42× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,600.0 | 1,050.0 | 3.43× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 556.6 | 162.1 | 3.43× faster |
| meshgrid | two 32-element vectors | 8,243.1 | 2,396.5 | 3.44× faster |
| ix  | 3 elements | 1,706.9 | 495.9 | 3.44× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 900.0 | 3.44× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,100.0 | 900.0 | 3.44× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,100.0 | 900.0 | 3.44× faster |
| linspace: dtype=float64 | 512 samples | 3,445.0 | 1,000.0 | 3.45× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,140.0 | 330.0 | 3.45× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,400.0 | 1,850.0 | 3.46× faster |
| Output reuse: round | 512 × 3, float64 | 970.0 | 280.0 | 3.46× faster |
| Array method: any | 1,024 elements | 880.0 | 254.0 | 3.46× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 550.3 | 158.6 | 3.47× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,300.0 | 950.0 | 3.47× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,600.0 | 1,900.0 | 3.47× faster |
| diff | 3 elements | 1,372.5 | 394.0 | 3.48× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,684.3 | 483.2 | 3.49× faster |
| log10 | 1,024 elements | 5,248.0 | 1,501.0 | 3.50× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,150.0 | 900.0 | 3.50× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,850.0 | 1,100.0 | 3.50× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,100.0 | 600.0 | 3.50× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,140.0 | 610.0 | 3.51× faster |
| Output reuse: mean | 512 × 3, float64 | 6,045.0 | 1,720.0 | 3.51× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,865.0 | 530.1 | 3.52× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,905.0 | 540.0 | 3.53× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 576.5 | 163.2 | 3.53× faster |
| Output reuse: argmax | 8 × 3, float64 | 780.0 | 220.0 | 3.55× faster |
| 2D vector addition | indexed row, tuple as left operand | 561.1 | 158.0 | 3.55× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,030.0 | 290.0 | 3.55× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,400.0 | 1,800.0 | 3.56× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 890.0 | 250.0 | 3.56× faster |
| Output reuse: left shift | 8 × 3, int64 | 570.0 | 160.0 | 3.56× faster |
| 3D vector subtraction | pre-existing rows | 323.2 | 90.6 | 3.57× faster |
| ones like | 1,024 elements | 1,023.5 | 286.5 | 3.57× faster |
| mod | 1,024 elements | 4,924.8 | 1,374.4 | 3.58× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,150.5 | 600.0 | 3.58× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 573.7 | 159.8 | 3.59× faster |
| 2D vector addition | indexed row, tuple as right operand | 562.8 | 156.7 | 3.59× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 16,200.0 | 4,500.5 | 3.60× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 500.0 | 3.60× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,800.0 | 500.0 | 3.60× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,800.0 | 500.0 | 3.60× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 500.0 | 3.60× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,800.0 | 500.0 | 3.60× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 1,000.0 | 3.60× faster |
| vecdot | 3 elements | 424.0 | 117.5 | 3.61× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 549.6 | 152.2 | 3.61× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 567.5 | 156.9 | 3.62× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,375.0 | 380.0 | 3.62× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 2,010.0 | 555.0 | 3.62× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 800.0 | 3.62× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 800.0 | 3.62× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 800.0 | 3.62× faster |
| 3D vector addition | indexed row, tuple as left operand | 580.7 | 159.9 | 3.63× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 4,000.0 | 1,100.0 | 3.64× faster |
| Output reuse: argmin | 8 × 3, float64 | 800.0 | 220.0 | 3.64× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,100.0 | 850.0 | 3.65× faster |
| broadcast shapes | 1,024 elements | 901.0 | 247.0 | 3.65× faster |
| Array method: sum | 3 elements | 396.6 | 108.3 | 3.66× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 600.0 | 3.67× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,200.0 | 600.0 | 3.67× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,200.0 | 600.0 | 3.67× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,200.0 | 600.0 | 3.67× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,200.0 | 600.0 | 3.67× faster |
| take | 3 elements | 665.0 | 181.0 | 3.67× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,600.0 | 1,250.0 | 3.68× faster |
| 3D vector addition | indexed row, tuple as right operand | 577.1 | 156.8 | 3.68× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,750.0 | 475.0 | 3.68× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 577.2 | 156.6 | 3.69× faster |
| Output reuse: right shift | 8 × 3, int64 | 590.0 | 160.0 | 3.69× faster |
| hstack | 1,024 elements | 1,362.6 | 368.4 | 3.70× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,850.0 | 500.0 | 3.70× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,850.0 | 500.0 | 3.70× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,850.0 | 500.0 | 3.70× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 4,450.0 | 1,200.0 | 3.71× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,600.0 | 700.0 | 3.71× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 559.0 | 150.3 | 3.72× faster |
| Arguments: ones like shape | 8 × 3, float64 | 930.0 | 250.0 | 3.72× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,350.0 | 900.0 | 3.72× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,080.1 | 290.0 | 3.72× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 4,100.0 | 1,100.0 | 3.73× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,100.0 | 3.73× faster |
| fromiter | 1,024 elements | 13,438.1 | 3,602.5 | 3.73× faster |
| Arguments: fromiter count | 512 Python integers | 7,505.0 | 2,010.1 | 3.73× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,550.0 | 950.0 | 3.74× faster |
| identity | 2 × 2 | 1,100.5 | 294.5 | 3.74× faster |
| Arguments: clip bounds | 512 × 3, float64 | 1,870.0 | 500.0 | 3.74× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 559.6 | 149.6 | 3.74× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,310.1 | 350.0 | 3.74× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,000.0 | 800.0 | 3.75× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,000.0 | 800.0 | 3.75× faster |
| integer true divide | 3 elements, int64 | 572.1 | 152.5 | 3.75× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,215.0 | 590.0 | 3.75× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,140.0 | 570.0 | 3.75× faster |
| where | 3 elements | 532.3 | 141.3 | 3.77× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,400.0 | 900.0 | 3.78× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,400.0 | 900.0 | 3.78× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 900.0 | 3.78× faster |
| squared distance | 1,024 elements | 1,304.9 | 345.2 | 3.78× faster |
| Output reuse: stack | 8 × 3, float64 | 2,120.0 | 560.0 | 3.79× faster |
| integer divide | 3 elements, int64 | 552.6 | 145.8 | 3.79× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,800.0 | 1,000.0 | 3.80× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,800.5 | 1,000.0 | 3.80× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 576.0 | 151.3 | 3.81× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,200.0 | 1,100.0 | 3.82× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,100.0 | 3.82× faster |
| Arguments: searchsorted right | 512 elements | 840.0 | 220.0 | 3.82× faster |
| Output reuse: hypot | 512 × 3, float64 | 5,310.1 | 1,390.0 | 3.82× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,180.0 | 570.1 | 3.82× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,600.0 | 1,200.0 | 3.83× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 600.0 | 3.83× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,300.0 | 600.0 | 3.83× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,980.1 | 1,560.0 | 3.83× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,880.1 | 1,270.0 | 3.84× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,770.0 | 460.0 | 3.85× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,850.0 | 1,000.0 | 3.85× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,850.0 | 1,000.0 | 3.85× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,540.0 | 400.0 | 3.85× faster |
| Arguments: searchsorted right | 8 elements | 770.0 | 200.0 | 3.85× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,500.0 | 900.0 | 3.89× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,700.0 | 950.0 | 3.89× faster |
| deg2rad | 1,024 elements | 1,201.6 | 308.2 | 3.90× faster |
| rollaxis | 1 × 3 | 505.0 | 129.5 | 3.90× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,900.0 | 1,000.0 | 3.90× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,950.0 | 500.0 | 3.90× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,950.0 | 500.0 | 3.90× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,950.0 | 500.0 | 3.90× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,950.0 | 500.0 | 3.90× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,950.0 | 500.0 | 3.90× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,150.0 | 1,320.0 | 3.90× faster |
| radians | 1,024 elements | 1,200.8 | 307.6 | 3.90× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 573.1 | 146.7 | 3.91× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 4,300.0 | 1,100.0 | 3.91× faster |
| integer operator.true divide | 3 elements, int64 | 574.7 | 146.9 | 3.91× faster |
| rollaxis | 16 × 64 | 507.0 | 129.5 | 3.92× faster |
| Output reuse: nanmax | 512 × 3, float64 | 9,045.0 | 2,310.0 | 3.92× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,700.0 | 1,200.0 | 3.92× faster |
| linspace: dtype=bool | 512 samples | 3,770.0 | 960.0 | 3.93× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,070.0 | 1,800.0 | 3.93× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 5,500.0 | 1,400.0 | 3.93× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 825.0 | 210.0 | 3.93× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,150.5 | 800.0 | 3.94× faster |
| linspace: dtype=int64 | 512 samples | 4,200.0 | 1,065.0 | 3.94× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,550.0 | 900.0 | 3.94× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,550.0 | 900.0 | 3.94× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,720.0 | 435.0 | 3.95× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,390.0 | 350.0 | 3.97× faster |
| isposinf | 1,024 elements | 1,379.0 | 347.0 | 3.97× faster |
| linspace: retstep=True | 512 samples | 3,265.0 | 820.0 | 3.98× faster |
| broadcast shapes | 3 elements | 927.0 | 232.0 | 4.00× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,600.0 | 900.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,800.0 | 1,200.0 | 4.00× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,400.0 | 600.0 | 4.00× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,400.0 | 600.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,400.0 | 600.0 | 4.00× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,600.0 | 900.0 | 4.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 4,400.0 | 1,100.0 | 4.00× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,600.0 | 1,400.0 | 4.00× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,600.0 | 1,400.0 | 4.00× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,600.0 | 900.0 | 4.00× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,400.0 | 350.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.5 | 500.0 | 4.00× faster |
| integer operator.matmul | 3 elements, int64 | 537.1 | 134.0 | 4.01× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 479.1 | 119.0 | 4.03× faster |
| Output reuse: cumprod | 512 × 3, float64 | 5,060.0 | 1,255.0 | 4.03× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 4,050.0 | 1,000.0 | 4.05× faster |
| repeat | 1,024 elements | 1,855.5 | 456.5 | 4.06× faster |
| expand dims | 1,024 elements | 1,185.0 | 291.5 | 4.07× faster |
| Output reuse: radians | 512 × 3, float64 | 1,790.0 | 440.0 | 4.07× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 11,800.0 | 2,900.0 | 4.07× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,900.0 | 1,200.0 | 4.08× faster |
| Output reuse: var | 512 × 3, float64 | 14,495.1 | 3,540.0 | 4.09× faster |
| expand dims | 3 elements | 1,203.0 | 293.5 | 4.10× faster |
| rad2deg | 1,024 elements | 1,205.6 | 293.9 | 4.10× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,900.0 | 950.0 | 4.11× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 11,700.0 | 2,850.0 | 4.11× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,700.0 | 900.0 | 4.11× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,140.1 | 1,250.0 | 4.11× faster |
| where | 1,024 elements | 1,170.7 | 284.3 | 4.12× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 499.5 | 121.1 | 4.12× faster |
| matmul | 1,024 elements | 913.6 | 220.5 | 4.14× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 29,015.2 | 6,990.1 | 4.15× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 5,400.0 | 1,300.0 | 4.15× faster |
| linalg.norm | 1,024 elements | 1,305.1 | 314.1 | 4.16× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,200.0 | 1,250.0 | 4.16× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,500.0 | 600.0 | 4.17× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,500.0 | 600.0 | 4.17× faster |
| integer true divide | 1,024 elements, int64 | 1,255.2 | 301.1 | 4.17× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,850.0 | 1,400.0 | 4.18× faster |
| Array method: all | 3 elements | 657.4 | 157.0 | 4.19× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 493.5 | 117.8 | 4.19× faster |
| 3D vector addition | existing row, tuple as left operand | 505.7 | 120.5 | 4.20× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,100.0 | 500.0 | 4.20× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 29,190.2 | 6,950.0 | 4.20× faster |
| ptp | 1,024 elements | 1,598.0 | 380.0 | 4.21× faster |
| ravel multi index | 3 elements | 705.0 | 167.5 | 4.21× faster |
| 2D vector addition | existing row, tuple as left operand | 505.8 | 120.1 | 4.21× faster |
| 3D vector subtraction | existing row, tuple as right operand | 493.9 | 117.2 | 4.21× faster |
| broadcast to | 1,024 elements | 1,632.0 | 387.0 | 4.22× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 9,700.0 | 2,300.0 | 4.22× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,800.0 | 900.0 | 4.22× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,500.0 | 1,300.0 | 4.23× faster |
| Output reuse: amax | 512 × 3, float64 | 8,510.1 | 2,010.0 | 4.23× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,600.0 | 850.0 | 4.24× faster |
| broadcast to | 3 elements | 1,635.5 | 386.0 | 4.24× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,780.0 | 420.0 | 4.24× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,830.0 | 430.0 | 4.26× faster |
| full | 3 elements | 479.5 | 112.5 | 4.26× faster |
| Arguments: array split axis | 8 × 3, float64 | 4,050.0 | 950.0 | 4.26× faster |
| Arguments: var correction | 512 × 3, float64 | 14,550.1 | 3,410.0 | 4.27× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,700.0 | 1,100.0 | 4.27× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,440.0 | 570.0 | 4.28× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 12,000.0 | 2,800.0 | 4.29× faster |
| 2D vector subtraction | existing row, tuple as right operand | 486.7 | 113.3 | 4.30× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,150.0 | 500.0 | 4.30× faster |
| array split | 1,024 elements | 4,419.0 | 1,027.5 | 4.30× faster |
| operator.matmul | 3 elements | 432.5 | 100.5 | 4.30× faster |
| 3D vector subtraction | existing row, tuple as left operand | 519.7 | 120.7 | 4.31× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,880.0 | 900.1 | 4.31× faster |
| meshgrid | two 3-element vectors | 7,693.0 | 1,784.5 | 4.31× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 525.2 | 121.7 | 4.32× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 9,500.0 | 2,200.0 | 4.32× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 12,100.0 | 2,800.0 | 4.32× faster |
| integer divide | 1,024 elements, int64 | 1,322.0 | 305.9 | 4.32× faster |
| degrees | 1,024 elements | 1,266.8 | 292.9 | 4.33× faster |
| Arguments: var dtype | 512 × 3, float64 | 14,525.1 | 3,355.1 | 4.33× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,600.0 | 600.0 | 4.33× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,900.0 | 900.0 | 4.33× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,900.0 | 900.0 | 4.33× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,600.0 | 600.0 | 4.33× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,600.0 | 600.0 | 4.33× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,400.0 | 550.0 | 4.36× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 525.2 | 120.2 | 4.37× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,250.0 | 1,200.0 | 4.38× faster |
| around | 1,024 elements | 907.0 | 207.0 | 4.38× faster |
| cumsum | 1,024 elements | 4,450.0 | 1,014.5 | 4.39× faster |
| 2D vector subtraction | existing row, tuple as left operand | 502.7 | 114.4 | 4.39× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,200.0 | 500.0 | 4.40× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 500.0 | 4.40× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,530.0 | 575.0 | 4.40× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,200.0 | 500.0 | 4.40× faster |
| in-place mod | 1,024 elements | 2,200.0 | 500.0 | 4.40× faster |
| unique: return index | 512 elements | 9,250.1 | 2,100.1 | 4.40× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,314.5 | 297.7 | 4.42× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 26,275.2 | 5,950.0 | 4.42× faster |
| full like | 3 elements | 632.0 | 143.0 | 4.42× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 510.1 | 115.2 | 4.43× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 3,100.0 | 700.0 | 4.43× faster |
| 2D vector addition | existing row, tuple as right operand | 494.9 | 111.7 | 4.43× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,000.0 | 900.0 | 4.44× faster |
| array split | 3 elements | 3,855.5 | 862.0 | 4.47× faster |
| Output reuse: prod | 512 × 3, float64 | 4,305.0 | 960.0 | 4.48× faster |
| Arguments: var ddof | 512 × 3, float64 | 15,460.1 | 3,445.0 | 4.49× faster |
| clip | 1,024 elements | 1,672.9 | 371.8 | 4.50× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,600.0 | 800.0 | 4.50× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,600.0 | 800.0 | 4.50× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,530.0 | 340.0 | 4.50× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,150.5 | 700.0 | 4.50× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 504.1 | 112.0 | 4.50× faster |
| split | 1,024 elements | 4,956.5 | 1,097.5 | 4.52× faster |
| interp.unordered | 3 elements | 553.5 | 122.5 | 4.52× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 498.7 | 110.3 | 4.52× faster |
| zeros like: dtype=bool | 8 elements | 860.0 | 190.0 | 4.53× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 3,085.0 | 680.0 | 4.54× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,275.0 | 280.0 | 4.55× faster |
| hypot | 1,024 elements | 4,434.8 | 973.5 | 4.56× faster |
| vecdot | 1,024 elements | 885.5 | 194.0 | 4.56× faster |
| round | 1,024 elements | 857.5 | 187.3 | 4.58× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 27,255.2 | 5,930.0 | 4.60× faster |
| Arguments: array split axis | 512 × 3, float64 | 4,460.0 | 970.0 | 4.60× faster |
| split | 3 elements | 4,391.5 | 951.5 | 4.62× faster |
| interp | 3 elements | 552.0 | 119.5 | 4.62× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,700.0 | 800.0 | 4.62× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,700.0 | 800.0 | 4.62× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,700.0 | 800.0 | 4.62× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,640.0 | 1,000.0 | 4.64× faster |
| repeat | 3 elements | 656.0 | 141.0 | 4.65× faster |
| unique with inverse indices | 512 elements, int64, reversed | 11,200.0 | 2,400.0 | 4.67× faster |
| zeros like: dtype=int | 8 elements | 840.0 | 180.0 | 4.67× faster |
| Output reuse: stack | 512 × 3, float64 | 4,820.0 | 1,030.0 | 4.68× faster |
| operator.matmul | 1,024 elements | 870.5 | 186.0 | 4.68× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,690.0 | 360.0 | 4.69× faster |
| 3D vector addition | existing row, tuple as right operand | 529.9 | 112.2 | 4.72× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 11,350.0 | 2,400.0 | 4.73× faster |
| linspace: endpoint=False | 512 samples | 3,035.0 | 640.0 | 4.74× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,580.0 | 540.0 | 4.78× faster |
| zeros like: dtype=float | 8 elements | 860.0 | 180.0 | 4.78× faster |
| interp | 1,024 elements | 3,322.5 | 695.0 | 4.78× faster |
| inner | 3 elements | 454.0 | 94.5 | 4.80× faster |
| zeros like: dtype=bool | 512 elements | 920.0 | 190.0 | 4.84× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 6,300.0 | 1,300.0 | 4.85× faster |
| prod | 1,024 elements | 2,190.5 | 452.0 | 4.85× faster |
| Output reuse: take | 512 × 3, float64 | 2,060.0 | 425.0 | 4.85× faster |
| array | 1,024 elements | 18,544.1 | 3,815.0 | 4.86× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 9,500.0 | 1,950.0 | 4.87× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,900.0 | 800.0 | 4.88× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,100.0 | 1,250.0 | 4.88× faster |
| 2D vector dot product | pre-existing rows | 381.3 | 78.0 | 4.89× faster |
| distance | 1,024 elements | 1,783.7 | 364.4 | 4.89× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 9,350.5 | 1,900.0 | 4.92× faster |
| zeros like: dtype=float | 512 elements | 1,040.0 | 210.0 | 4.95× faster |
| 3D vector dot product | pre-existing rows | 378.6 | 76.4 | 4.96× faster |
| Array method: mean | 1,024 elements | 1,579.0 | 318.5 | 4.96× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,000.0 | 800.0 | 5.00× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 500.0 | 5.00× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,400.0 | 480.0 | 5.00× faster |
| argwhere | 1,024 elements | 3,716.3 | 740.4 | 5.02× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,045.0 | 1,800.0 | 5.02× faster |
| inner | 1,024 elements | 891.0 | 177.0 | 5.03× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,770.0 | 940.0 | 5.07× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,100.0 | 1,200.0 | 5.08× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 11,700.0 | 2,300.0 | 5.09× faster |
| Output reuse: logical and | 512 × 3, float64 | 1,960.0 | 385.0 | 5.09× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,990.0 | 980.0 | 5.09× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,450.0 | 480.0 | 5.10× faster |
| bincount | 1,024 elements | 1,322.5 | 258.5 | 5.12× faster |
| Output reuse: round | 8 × 3, float64 | 770.0 | 150.0 | 5.13× faster |
| zeros like: dtype=int | 512 elements | 1,030.0 | 200.0 | 5.15× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,350.1 | 650.0 | 5.15× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 9,300.5 | 1,800.0 | 5.17× faster |
| Array protocol: reversed | 1,024 int64 elements | 27,401.2 | 5,294.2 | 5.18× faster |
| flatnonzero | 1,024 elements | 2,653.0 | 511.5 | 5.19× faster |
| nonzero | 1,024 elements | 2,287.5 | 441.0 | 5.19× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,200.0 | 800.0 | 5.25× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,625.0 | 500.0 | 5.25× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,785.0 | 340.0 | 5.25× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,100.0 | 2,300.0 | 5.26× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 3,060.1 | 580.0 | 5.28× faster |
| determinant | 32 × 32 | 6,339.6 | 1,195.6 | 5.30× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,810.0 | 340.1 | 5.32× faster |
| squared length | 1,024 elements | 852.0 | 159.5 | 5.34× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,150.0 | 215.0 | 5.35× faster |
| dot | 3 elements | 400.5 | 74.8 | 5.35× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,930.0 | 360.0 | 5.36× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,300.0 | 800.0 | 5.38× faster |
| Array protocol: iter | 1,024 int64 elements | 26,837.7 | 4,987.2 | 5.38× faster |
| linalg.det | 32 × 32 | 6,470.6 | 1,201.1 | 5.39× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 500.0 | 5.40× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 500.0 | 5.40× faster |
| dot | 1,024 elements | 816.7 | 150.9 | 5.41× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 5,010.0 | 925.0 | 5.42× faster |
| amax | 1,024 elements | 1,132.9 | 209.0 | 5.42× faster |
| amin | 1,024 elements | 1,134.0 | 209.2 | 5.42× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,800.0 | 700.0 | 5.43× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,800.0 | 700.0 | 5.43× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,800.0 | 700.0 | 5.43× faster |
| 2D vector cross product | pre-existing rows | 400.5 | 72.9 | 5.49× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,300.0 | 600.0 | 5.50× faster |
| diagflat | 32 elements | 2,497.0 | 453.0 | 5.51× faster |
| isclose | 1,024 elements | 10,180.1 | 1,839.0 | 5.54× faster |
| Output reuse: sum | 8 × 3, float64 | 1,330.0 | 240.0 | 5.54× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,985.0 | 1,260.0 | 5.54× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,780.0 | 500.0 | 5.56× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,335.0 | 240.0 | 5.56× faster |
| 3D vector squared length | pre-existing rows | 412.6 | 73.9 | 5.58× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,500.0 | 1,700.0 | 5.59× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,500.0 | 800.0 | 5.62× faster |
| hstack | 3 elements | 939.5 | 166.6 | 5.64× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,855.0 | 670.0 | 5.75× faster |
| ravel multi index | 1,024 elements | 3,731.0 | 642.0 | 5.81× faster |
| Arguments: unique options | 512 elements | 16,905.1 | 2,900.0 | 5.83× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,050.0 | 180.0 | 5.83× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,640.0 | 280.0 | 5.86× faster |
| 2D vector squared length | pre-existing rows | 426.1 | 72.7 | 5.86× faster |
| Array method: mean | 3 elements | 1,427.5 | 243.5 | 5.86× faster |
| Output reuse: prod | 8 × 3, float64 | 1,290.0 | 220.0 | 5.86× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,700.0 | 800.0 | 5.88× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,300.0 | 220.0 | 5.91× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 11,550.0 | 1,950.0 | 5.92× faster |
| Output reuse: all | 8 × 3, float64 | 1,310.1 | 220.0 | 5.96× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 10,485.1 | 1,760.0 | 5.96× faster |
| unique: return index, return counts, return inverse | 512 elements | 18,340.1 | 3,070.1 | 5.97× faster |
| squared length | 3 elements | 436.7 | 72.8 | 6.00× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,800.0 | 800.0 | 6.00× faster |
| Output reuse: isneginf | 8 × 3, float64 | 900.0 | 150.0 | 6.00× faster |
| argmin | 1,024 elements | 1,178.0 | 196.0 | 6.01× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 10,285.1 | 1,710.0 | 6.01× faster |
| Output reuse: amin | 512 × 3, float64 | 8,505.1 | 1,410.0 | 6.03× faster |
| Output reuse: amax | 8 × 3, float64 | 1,420.0 | 235.0 | 6.04× faster |
| around | 3 elements | 733.5 | 121.0 | 6.06× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 10,260.1 | 1,690.0 | 6.07× faster |
| Output reuse: amin | 8 × 3, float64 | 1,400.0 | 230.0 | 6.09× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,925.0 | 480.1 | 6.09× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,970.0 | 480.0 | 6.19× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,115.0 | 180.0 | 6.19× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 11,800.0 | 1,900.0 | 6.21× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,220.1 | 840.0 | 6.21× faster |
| argmax | 3 elements | 811.5 | 130.5 | 6.22× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,805.0 | 450.0 | 6.23× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,750.0 | 600.0 | 6.25× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,750.5 | 600.0 | 6.25× faster |
| Arguments: sort descending | 512 × 3, float64 | 7,020.1 | 1,120.0 | 6.27× faster |
| Array protocol: contains | 1,024 int64 elements | 1,383.7 | 220.2 | 6.28× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,830.0 | 450.0 | 6.29× faster |
| ones like | 3 elements | 764.5 | 121.5 | 6.29× faster |
| random.uniform | 3 elements | 1,122.5 | 177.5 | 6.32× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 11,400.0 | 1,800.0 | 6.33× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,140.0 | 180.0 | 6.33× faster |
| outer | 3 elements | 1,088.0 | 171.5 | 6.34× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,780.0 | 280.0 | 6.36× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,200.0 | 1,900.0 | 6.42× faster |
| unique: return index | 8 elements | 3,090.0 | 480.0 | 6.44× faster |
| ones | 3 elements | 633.6 | 98.3 | 6.45× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,305.0 | 1,130.0 | 6.46× faster |
| zeros like | 1,024 elements | 975.1 | 150.7 | 6.47× faster |
| Output reuse: any | 8 × 3, float64 | 1,360.0 | 210.0 | 6.48× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,900.0 | 600.0 | 6.50× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,900.0 | 600.0 | 6.50× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,900.0 | 600.0 | 6.50× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,900.0 | 600.0 | 6.50× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,105.1 | 170.0 | 6.50× faster |
| argmin | 3 elements | 837.5 | 128.5 | 6.52× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 1,700.0 | 6.53× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,110.0 | 170.0 | 6.53× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 15,645.1 | 2,380.0 | 6.57× faster |
| diagflat | 3 elements | 2,350.0 | 356.0 | 6.60× faster |
| sum | 1,024 elements | 1,216.8 | 184.2 | 6.61× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 11,900.0 | 1,800.0 | 6.61× faster |
| Output reuse: take | 8 × 3, float64 | 1,230.0 | 185.0 | 6.65× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,000.0 | 600.0 | 6.67× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 28,235.2 | 4,190.0 | 6.74× faster |
| searchsorted | 3 elements | 684.0 | 101.5 | 6.74× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,350.0 | 200.0 | 6.75× faster |
| linspace | 1,024 elements | 3,320.3 | 491.5 | 6.76× faster |
| unique with inverse indices | 512 elements, float64, reversed | 12,250.5 | 1,800.0 | 6.81× faster |
| argsort | 3 elements, non-monotonic | 899.0 | 131.5 | 6.84× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 11,700.0 | 1,700.0 | 6.88× faster |
| allclose | 1,024 elements | 12,409.6 | 1,794.5 | 6.92× faster |
| tile | 1,024 elements | 2,284.5 | 329.5 | 6.93× faster |
| ptp | 3 elements | 1,378.5 | 198.5 | 6.94× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 7,000.0 | 1,000.0 | 7.00× faster |
| linspace: dtype=float64 | 8 samples | 3,020.1 | 430.0 | 7.02× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 7,050.5 | 1,000.0 | 7.05× faster |
| linspace: dtype=int64 | 8 samples | 3,460.0 | 490.0 | 7.06× faster |
| Arguments: argsort descending | 512 × 3, float64 | 7,980.1 | 1,125.1 | 7.09× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,690.2 | 3,620.0 | 7.10× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 7,100.0 | 1,000.0 | 7.10× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 7,100.0 | 1,000.0 | 7.10× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 25,705.2 | 3,600.1 | 7.14× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,500.0 | 1,050.0 | 7.14× faster |
| round | 3 elements | 699.1 | 97.6 | 7.16× faster |
| any | 3 elements | 1,207.5 | 168.5 | 7.17× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 12,350.0 | 1,700.0 | 7.26× faster |
| cumsum | 3 elements | 999.0 | 136.5 | 7.32× faster |
| linspace: dtype=bool | 8 samples | 3,225.1 | 440.0 | 7.33× faster |
| Arguments: interp period | 8 elements | 6,110.0 | 830.0 | 7.36× faster |
| linspace: retstep=True | 8 samples | 2,825.0 | 380.0 | 7.43× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,340.0 | 180.0 | 7.44× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,665.2 | 3,580.0 | 7.45× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,450.5 | 1,000.0 | 7.45× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 26,555.2 | 3,560.0 | 7.46× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 28,630.2 | 3,835.0 | 7.47× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,500.0 | 1,000.0 | 7.50× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,500.0 | 1,000.0 | 7.50× faster |
| isneginf | 3 elements | 829.5 | 110.5 | 7.51× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,390.0 | 450.0 | 7.53× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 28,760.2 | 3,815.1 | 7.54× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,815.0 | 240.0 | 7.56× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,800.0 | 500.0 | 7.60× faster |
| linspace: endpoint=False | 8 samples | 2,595.0 | 340.0 | 7.63× faster |
| zeros like | 3 elements | 726.2 | 95.1 | 7.64× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,455.0 | 190.0 | 7.66× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,675.2 | 3,610.0 | 7.67× faster |
| nansum | 1,024 elements, finite/NaN | 4,357.0 | 564.0 | 7.73× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,820.0 | 235.0 | 7.74× faster |
| prod | 3 elements | 983.0 | 125.5 | 7.83× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 6,300.0 | 800.0 | 7.88× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,420.0 | 180.0 | 7.89× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,200.0 | 900.0 | 8.00× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,130.0 | 140.0 | 8.07× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,300.0 | 900.0 | 8.11× faster |
| amax | 3 elements | 945.6 | 116.2 | 8.14× faster |
| cumprod | 3 elements | 986.9 | 120.5 | 8.19× faster |
| indices | 2 × 2 | 1,801.5 | 219.5 | 8.21× faster |
| any | 1,024 elements | 1,399.5 | 168.5 | 8.31× faster |
| amin | 3 elements | 951.9 | 114.2 | 8.34× faster |
| interp.periodic | 3 elements | 5,584.5 | 667.0 | 8.37× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,700.0 | 800.0 | 8.38× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,700.0 | 800.0 | 8.38× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,700.5 | 800.0 | 8.38× faster |
| mean | 1,024 elements | 1,850.5 | 219.0 | 8.45× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,860.0 | 220.0 | 8.45× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 13,690.1 | 1,615.0 | 8.48× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,800.0 | 800.0 | 8.50× faster |
| Output reuse: vecdot | 512 × 3, float64 | 9,550.0 | 1,100.0 | 8.68× faster |
| var | 1,024 elements | 5,792.0 | 662.5 | 8.74× faster |
| sum | 3 elements | 1,022.4 | 116.9 | 8.75× faster |
| interp.unordered | 1,024 elements | 48,494.3 | 5,532.0 | 8.77× faster |
| 3D vector squared distance | pre-existing rows | 671.1 | 76.0 | 8.83× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,250.5 | 700.0 | 8.93× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,965.0 | 220.0 | 8.93× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,200.0 | 800.0 | 9.00× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,950.0 | 215.0 | 9.07× faster |
| cross | 1,024 × 3 | 16,397.1 | 1,802.0 | 9.10× faster |
| squared distance | 3 elements | 667.4 | 73.2 | 9.12× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,300.0 | 800.0 | 9.12× faster |
| roll | 1,024 elements | 4,615.5 | 501.5 | 9.20× faster |
| isposinf | 3 elements | 1,007.0 | 108.5 | 9.28× faster |
| fabs | 1,024 elements | 2,120.5 | 226.0 | 9.38× faster |
| 2D vector squared distance | pre-existing rows | 691.7 | 73.6 | 9.40× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,600.0 | 700.0 | 9.43× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,460.0 | 260.0 | 9.46× faster |
| clip | 3 elements | 1,371.6 | 144.9 | 9.47× faster |
| Output reuse: any | 512 × 3, float64 | 4,920.0 | 515.0 | 9.55× faster |
| 2D vector length (norm) | pre-existing rows | 787.9 | 81.8 | 9.63× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,300.0 | 650.0 | 9.69× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,760.0 | 180.0 | 9.78× faster |
| sin | 1,024 elements | 3,942.0 | 402.3 | 9.80× faster |
| 3D vector length (norm) | pre-existing rows | 787.9 | 80.4 | 9.80× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,465.1 | 250.0 | 9.86× faster |
| 3D vector distance | pre-existing rows | 1,089.0 | 109.8 | 9.92× faster |
| std | 1,024 elements | 6,707.5 | 674.0 | 9.95× faster |
| linalg.norm | 3 elements | 839.5 | 83.7 | 10.03× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 7,150.0 | 700.0 | 10.21× faster |
| distance | 3 elements | 1,081.1 | 105.2 | 10.28× faster |
| Output reuse: logical or | 512 × 3, float64 | 1,970.0 | 190.0 | 10.37× faster |
| nansum | 3 elements, finite/NaN | 2,316.0 | 223.0 | 10.39× faster |
| tan | 1,024 elements | 4,388.4 | 422.4 | 10.39× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 8,740.0 | 840.0 | 10.40× faster |
| 2D vector distance | pre-existing rows | 1,092.4 | 104.6 | 10.44× faster |
| all | 3 elements | 1,221.1 | 114.8 | 10.64× faster |
| unique with inverse indices | 8 elements, int64, reversed | 6,400.0 | 600.0 | 10.67× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 19,620.1 | 1,838.0 | 10.67× faster |
| mean | 3 elements | 1,666.0 | 154.5 | 10.78× faster |
| cos | 1,024 elements | 4,451.6 | 411.0 | 10.83× faster |
| linspace: array endpoints, axis=1 | 512 samples | 12,480.1 | 1,150.0 | 10.85× faster |
| Output reuse: mean | 8 × 3, float64 | 2,515.0 | 230.0 | 10.93× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,600.0 | 600.0 | 11.00× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,080.0 | 280.0 | 11.00× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 2,115.0 | 190.0 | 11.13× faster |
| sort | 1,024 elements, non-monotonic, repeated | 18,771.1 | 1,682.0 | 11.16× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 6,750.0 | 600.0 | 11.25× faster |
| unique with inverse indices | 8 elements, float64, reversed | 7,150.0 | 600.0 | 11.92× faster |
| determinant | 3 × 3 | 1,583.7 | 131.8 | 12.02× faster |
| random.randint | 3 elements | 2,806.0 | 231.0 | 12.15× faster |
| Output reuse: all | 512 × 3, float64 | 5,855.0 | 480.0 | 12.20× faster |
| Output reuse: var | 8 × 3, float64 | 5,495.0 | 450.0 | 12.21× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,810.0 | 230.0 | 12.22× faster |
| Output reuse: std | 8 × 3, float64 | 5,760.0 | 470.0 | 12.26× faster |
| linalg.det | 3 × 3 | 1,656.5 | 131.7 | 12.58× faster |
| unique: return counts | 8 elements | 5,580.0 | 430.0 | 12.98× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 28,200.2 | 2,160.0 | 13.06× faster |
| linspace | 3 elements | 2,604.6 | 198.2 | 13.14× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 27,730.2 | 2,110.0 | 13.14× faster |
| mean method: out | 512 × 4 × 3, float64 | 27,680.2 | 2,100.0 | 13.18× faster |
| normalize | 3 elements | 1,206.7 | 91.5 | 13.19× faster |
| Arguments: unique equal nan | 8 elements | 5,150.0 | 390.0 | 13.21× faster |
| argwhere | 3 elements | 1,643.0 | 124.2 | 13.23× faster |
| 3D vector normalization | pre-existing rows | 1,258.2 | 92.9 | 13.54× faster |
| tile | 3 elements | 1,975.0 | 145.5 | 13.57× faster |
| 2D vector normalization | pre-existing rows | 1,246.6 | 91.7 | 13.59× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 29,070.2 | 2,130.0 | 13.65× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 28,495.2 | 2,080.0 | 13.70× faster |
| mean function: out | 512 × 4 × 3, float64 | 28,605.2 | 2,080.0 | 13.75× faster |
| roll | 3 elements | 4,353.0 | 315.5 | 13.80× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 30,565.2 | 2,170.0 | 14.09× faster |
| linspace: array endpoints, axis=1 | 8 samples | 8,100.0 | 570.0 | 14.21× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,890.0 | 550.1 | 14.34× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 30,870.2 | 2,130.0 | 14.49× faster |
| unique: return index, return counts, return inverse | 8 elements | 9,590.1 | 660.0 | 14.53× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,690.0 | 390.0 | 14.59× faster |
| Array protocol: contains | 3 int64 elements | 1,095.7 | 72.6 | 15.09× faster |
| Arguments: var correction | 8 × 3, float64 | 5,640.1 | 370.0 | 15.24× faster |
| nanmax | 3 elements, finite/NaN | 1,699.0 | 111.0 | 15.31× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,975.0 | 390.0 | 15.32× faster |
| Arguments: unique options | 8 elements | 9,205.1 | 590.0 | 15.60× faster |
| nanmin | 3 elements, finite/NaN | 1,687.5 | 108.0 | 15.62× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 25,850.2 | 1,620.0 | 15.96× faster |
| sum method: out | 512 × 4 × 3, float64 | 26,260.2 | 1,610.0 | 16.31× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,860.1 | 350.0 | 16.74× faster |
| Arguments: std correction | 8 × 3, float64 | 5,885.1 | 350.0 | 16.81× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,595.0 | 330.0 | 16.95× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 26,770.2 | 1,575.0 | 17.00× faster |
| sum function: out | 512 × 4 × 3, float64 | 26,700.2 | 1,570.0 | 17.01× faster |
| unique | 1,024 elements | 8,403.4 | 473.2 | 17.76× faster |
| Output reuse: ptp | 512 × 3, float64 | 16,290.1 | 815.0 | 19.99× faster |
| unique | 3 elements | 5,301.0 | 228.4 | 23.21× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 20,025.2 | 690.0 | 29.02× faster |
| isclose | 3 elements | 8,362.6 | 269.5 | 31.03× faster |
| unique: axis=0, return index | 8 × 2 | 17,225.1 | 550.0 | 31.32× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 22,425.2 | 710.0 | 31.58× faster |
| unique: axis=0, return counts | 512 × 2 | 137,040.9 | 4,260.0 | 32.17× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 148,096.0 | 4,590.0 | 32.26× faster |
| std | 3 elements | 5,416.5 | 164.5 | 32.93× faster |
| unique: axis=0, return counts | 8 × 2 | 18,685.2 | 530.0 | 35.26× faster |
| unique: axis=0, return index | 512 × 2 | 142,116.1 | 3,885.0 | 36.58× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 196,616.4 | 5,025.0 | 39.13× faster |
| var | 3 elements | 4,843.5 | 120.0 | 40.36× faster |
| allclose | 3 elements | 9,507.1 | 152.5 | 62.34× faster |
| cross | 3 elements | 11,244.1 | 101.6 | 110.67× faster |
| 3D vector cross product | pre-existing rows | 11,107.1 | 96.3 | 115.34× faster |
| Array protocol: repr | 3 int64 elements | 13,979.1 | 111.7 | 125.15× faster |
| coplanar | 4 points | 14,135.1 | 54.5 | 259.36× faster |
| coplanar | 1,024 points | 687,532.0 | 977.5 | 703.36× faster |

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
