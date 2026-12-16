# nvarray full benchmark (aarch64, linux)

**2026-12-16 12:44 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1993/1997**
Median nvarray vs NumPy: **2.82× faster** · Average nvarray vs NumPy: **4.33× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| asarray **NumPy wins** | 1,024 elements | 66.0 | 68.5 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 67.0 | 69.0 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 67.5 | 69.0 | 1.02× slower |
| asarray **NumPy wins** | 3 elements | 67.5 | 68.0 | 1.01× slower |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 74,639.0 | 74,368.5 | 1.00× faster |
| Array protocol: len | 1,024 int64 elements | 56.0 | 54.7 | 1.02× faster |
| Array method: tolist | 3 elements | 128.3 | 124.4 | 1.03× faster |
| Arguments: array copy | 512 × 3, float64 | 140.0 | 135.0 | 1.04× faster |
| Array protocol: len | 3 int64 elements | 55.8 | 53.4 | 1.04× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 89,554.0 | 85,155.5 | 1.05× faster |
| Array method: tolist | 1,024 elements | 17,176.0 | 16,213.0 | 1.06× faster |
| Arguments: array copy | 8 × 3, float64 | 150.0 | 140.0 | 1.07× faster |
| Array method: tobytes | 1,024 elements | 223.9 | 207.8 | 1.08× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 75,886.5 | 69,698.5 | 1.09× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 59,413.0 | 54,193.5 | 1.10× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,220.3 | 1,103.8 | 1.11× faster |
| Array method: tobytes | 3 elements | 101.8 | 91.7 | 1.11× faster |
| Arguments: asarray copy | 512 × 3, float64 | 150.0 | 135.0 | 1.11× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,376.4 | 1,214.9 | 1.13× faster |
| Array method: transpose | 1,024 elements | 184.5 | 162.0 | 1.14× faster |
| Array method: tolist.rows | 3 × 3 float64 | 235.5 | 206.5 | 1.14× faster |
| Arguments: asarray copy | 8 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| Array protocol: reversed | 3 int64 elements | 266.0 | 226.6 | 1.17× faster |
| Array method: transpose | 3 elements | 191.5 | 161.0 | 1.19× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 141.5 | 118.5 | 1.19× faster |
| Array method: reshape | 1,024 elements | 175.8 | 145.1 | 1.21× faster |
| zeros | 1,024 elements | 210.6 | 172.6 | 1.22× faster |
| Arguments: astype copy | 512 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| Output reuse: sqrt | 512 × 3, float64 | 800.0 | 650.0 | 1.23× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 500.0 | 400.0 | 1.25× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 500.0 | 400.0 | 1.25× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 500.0 | 400.0 | 1.25× faster |
| Array method: ravel | 1,024 elements | 114.7 | 90.8 | 1.26× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 700.0 | 1.29× faster |
| Array method: ravel | 3 elements | 118.4 | 90.8 | 1.30× faster |
| Arguments: astype copy | 8 × 3, float64 | 170.0 | 130.0 | 1.31× faster |
| Array method: reshape | 3 elements | 175.5 | 132.4 | 1.33× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 12,999.9 | 9,669.9 | 1.34× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 13,044.9 | 9,400.0 | 1.39× faster |
| empty | 1,024 elements | 141.5 | 101.9 | 1.39× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,400.0 | 1,000.0 | 1.40× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 13,235.0 | 9,390.0 | 1.41× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,200.0 | 850.0 | 1.41× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,300.0 | 900.0 | 1.44× faster |
| random.seed | seed value | 1,379.0 | 952.0 | 1.45× faster |
| Output reuse: arctan | 512 × 3, float64 | 4,965.0 | 3,415.0 | 1.45× faster |
| Output reuse: isfinite | 512 × 3, float64 | 440.0 | 300.0 | 1.47× faster |
| nvarray | 1,024 elements | 203.1 | 137.5 | 1.48× faster |
| float64 | scalar 3 | 123.5 | 83.5 | 1.48× faster |
| sqrt | 1,024 elements | 582.6 | 393.4 | 1.48× faster |
| Output reuse: add | 512 × 3, float64 | 650.0 | 435.0 | 1.49× faster |
| empty | 3 elements | 125.4 | 83.9 | 1.49× faster |
| nvarray | 3 elements | 129.1 | 86.3 | 1.50× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,200.0 | 800.0 | 1.50× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,350.0 | 900.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 600.0 | 400.0 | 1.50× faster |
| in-place power | 3 elements | 600.0 | 400.0 | 1.50× faster |
| Output reuse: isnan | 512 × 3, float64 | 450.0 | 300.0 | 1.50× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,891.4 | 1,912.2 | 1.51× faster |
| indices | 32 × 32 | 2,352.5 | 1,534.0 | 1.53× faster |
| zeros | 3 elements | 135.9 | 88.5 | 1.54× faster |
| Output reuse: exp | 512 × 3, float64 | 4,610.0 | 3,000.0 | 1.54× faster |
| float64 | scalar 1,024 | 124.5 | 80.5 | 1.55× faster |
| Output reuse: radians | 8 × 3, float64 | 310.0 | 200.0 | 1.55× faster |
| Output reuse: isinf | 512 × 3, float64 | 450.0 | 290.0 | 1.55× faster |
| multiply | 1,024 elements | 438.3 | 282.0 | 1.55× faster |
| arctan | 1,024 elements | 3,444.5 | 2,214.5 | 1.56× faster |
| equal | 1,024 elements | 404.5 | 259.5 | 1.56× faster |
| random.rand | 1,024 elements | 3,980.5 | 2,550.0 | 1.56× faster |
| greater equal | 1,024 elements | 409.6 | 261.9 | 1.56× faster |
| Output reuse: square | 512 × 3, float64 | 470.0 | 300.0 | 1.57× faster |
| iterable | 3 elements | 110.5 | 70.5 | 1.57× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 2,100.0 | 1.57× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,100.0 | 700.0 | 1.57× faster |
| Output reuse: subtract | 512 × 3, float64 | 660.0 | 420.0 | 1.57× faster |
| Output reuse: multiply | 512 × 3, float64 | 660.0 | 420.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 699.5 | 1.57× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,844.9 | 3,680.0 | 1.59× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 5,855.0 | 3,680.0 | 1.59× faster |
| Array protocol: unpickle | 3 int64 elements | 2,542.5 | 1,597.7 | 1.59× faster |
| integer less equal | 1,024 elements, int64 | 402.0 | 252.4 | 1.59× faster |
| iterable | 1,024 elements | 111.5 | 70.0 | 1.59× faster |
| Output reuse: rint | 512 × 3, float64 | 470.0 | 295.0 | 1.59× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 800.0 | 500.0 | 1.60× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 2,000.0 | 1.60× faster |
| sqrt out | 512 elements | 480.0 | 300.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| integer less | 1,024 elements, int64 | 399.9 | 248.5 | 1.61× faster |
| integer operator.equal | 1,024 elements, int64 | 422.6 | 262.3 | 1.61× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,300.0 | 800.0 | 1.62× faster |
| Output reuse: trunc | 512 × 3, float64 | 480.0 | 295.0 | 1.63× faster |
| Output reuse: degrees | 8 × 3, float64 | 310.0 | 190.0 | 1.63× faster |
| isinf | 1,024 elements | 361.0 | 221.0 | 1.63× faster |
| integer subtract | 1,024 elements, int64 | 498.4 | 304.9 | 1.63× faster |
| array | 3 elements | 217.3 | 132.8 | 1.64× faster |
| integer greater | 1,024 elements, int64 | 427.6 | 261.1 | 1.64× faster |
| Output reuse: abs | 512 × 3, float64 | 475.0 | 290.0 | 1.64× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,240.0 | 755.0 | 1.64× faster |
| isnan | 1,024 elements | 364.0 | 221.5 | 1.64× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 15,800.0 | 9,600.0 | 1.65× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,650.0 | 1,000.0 | 1.65× faster |
| Arguments: empty like shape | 8 × 3, float64 | 330.0 | 200.0 | 1.65× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,750.0 | 5,900.0 | 1.65× faster |
| Output reuse: maximum | 512 × 3, float64 | 860.0 | 520.0 | 1.65× faster |
| Output reuse: minimum | 512 × 3, float64 | 860.0 | 520.0 | 1.65× faster |
| Output reuse: floor | 512 × 3, float64 | 480.0 | 290.0 | 1.66× faster |
| greater | 1,024 elements | 411.0 | 248.0 | 1.66× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,000.0 | 600.0 | 1.67× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,000.0 | 600.0 | 1.67× faster |
| integer equal | 1,024 elements, int64 | 420.5 | 252.2 | 1.67× faster |
| integer operator.less | 1,024 elements, int64 | 417.1 | 250.1 | 1.67× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 9,849.5 | 5,900.0 | 1.67× faster |
| Output reuse: divmod | 8 × 3, float64 | 810.0 | 485.0 | 1.67× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 10,530.0 | 6,305.0 | 1.67× faster |
| integer operator.greater | 1,024 elements, int64 | 419.0 | 250.6 | 1.67× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,700.0 | 5,800.0 | 1.67× faster |
| integer operator.greater equal | 1,024 elements, int64 | 440.8 | 263.3 | 1.67× faster |
| Output reuse: divide | 512 × 3, float64 | 720.0 | 430.0 | 1.67× faster |
| trunc | 3 elements | 239.5 | 143.0 | 1.67× faster |
| Array method: all | 1,024 elements | 811.4 | 484.1 | 1.68× faster |
| fabs | 3 elements | 234.0 | 139.5 | 1.68× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 9,399.5 | 5,600.0 | 1.68× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 370.0 | 220.0 | 1.68× faster |
| Output reuse: ceil | 512 × 3, float64 | 480.0 | 285.0 | 1.68× faster |
| arcsinh | 1,024 elements | 6,872.0 | 4,075.0 | 1.69× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,900.0 | 2,900.0 | 1.69× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 650.0 | 1.69× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 650.0 | 1.69× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 650.0 | 1.69× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 649.5 | 1.69× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 850.0 | 500.0 | 1.70× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 850.0 | 500.0 | 1.70× faster |
| floor divide | 1,024 elements | 5,102.5 | 2,997.3 | 1.70× faster |
| Array method: copy | 1,024 elements | 321.4 | 188.5 | 1.71× faster |
| Output reuse: square | 8 × 3, float64 | 290.0 | 170.0 | 1.71× faster |
| integer multiply | 1,024 elements, int64 | 623.9 | 365.4 | 1.71× faster |
| less equal | 1,024 elements | 427.8 | 250.4 | 1.71× faster |
| Output reuse: tan | 512 × 3, float64 | 5,810.0 | 3,400.0 | 1.71× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 600.0 | 350.0 | 1.71× faster |
| Output reuse: arctan | 8 × 3, float64 | 360.0 | 210.0 | 1.71× faster |
| radians | 3 elements | 221.0 | 128.4 | 1.72× faster |
| exp | 1,024 elements | 3,203.5 | 1,860.0 | 1.72× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,000.0 | 2,900.0 | 1.72× faster |
| Output reuse: negative | 512 × 3, float64 | 500.0 | 290.0 | 1.72× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 950.0 | 550.0 | 1.73× faster |
| Output reuse: concatenate | 8 × 3, float64 | 570.0 | 330.0 | 1.73× faster |
| integer minimum | 1,024 elements, int64 | 428.2 | 247.8 | 1.73× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,345.0 | 4,250.0 | 1.73× faster |
| deg2rad | 3 elements | 221.3 | 128.0 | 1.73× faster |
| Arguments: bincount weights | 512 elements | 935.0 | 540.0 | 1.73× faster |
| Output reuse: log1p | 8 × 3, float64 | 390.0 | 225.0 | 1.73× faster |
| operator.xor | 1,024 elements | 493.2 | 283.8 | 1.74× faster |
| integer operator.less equal | 1,024 elements, int64 | 438.8 | 252.1 | 1.74× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 470.0 | 270.0 | 1.74× faster |
| integer greater equal | 1,024 elements, int64 | 435.8 | 250.2 | 1.74× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 9,500.0 | 5,450.0 | 1.74× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,050.0 | 600.0 | 1.75× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,400.0 | 800.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,050.0 | 600.0 | 1.75× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,100.0 | 1,200.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 700.0 | 400.0 | 1.75× faster |
| integer not equal | 1,024 elements, int64 | 457.6 | 261.0 | 1.75× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,649.5 | 5,500.0 | 1.75× faster |
| concatenate | 1,024 elements | 688.0 | 392.0 | 1.76× faster |
| fromiter | 3 elements | 456.5 | 260.0 | 1.76× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,266.4 | 2,429.2 | 1.76× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 492.9 | 279.8 | 1.76× faster |
| Arguments: empty like shape | 512 × 3, float64 | 370.0 | 210.0 | 1.76× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 9,700.0 | 5,500.0 | 1.76× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,290.0 | 730.0 | 1.77× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,149.5 | 650.0 | 1.77× faster |
| sin out | 8 elements | 320.0 | 180.0 | 1.78× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 800.0 | 450.0 | 1.78× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,600.0 | 900.0 | 1.78× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 450.0 | 1.78× faster |
| not equal | 1,024 elements | 463.6 | 260.6 | 1.78× faster |
| Output reuse: signbit | 512 × 3, float64 | 410.0 | 230.0 | 1.78× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,250.0 | 700.0 | 1.79× faster |
| mod | 3 elements | 252.7 | 141.5 | 1.79× faster |
| less | 1,024 elements | 441.6 | 247.0 | 1.79× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,149.5 | 1,200.0 | 1.79× faster |
| bitwise and | 1,024 elements | 499.0 | 278.3 | 1.79× faster |
| Output reuse: less | 512 × 3, float64 | 610.0 | 340.0 | 1.79× faster |
| bitwise or | 1,024 elements | 497.7 | 277.1 | 1.80× faster |
| expm1 | 1,024 elements | 3,900.0 | 2,170.5 | 1.80× faster |
| Array method: flatten | 1,024 elements | 355.8 | 197.9 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 900.0 | 500.0 | 1.80× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 500.0 | 1.80× faster |
| in-place power | 1,024 elements | 900.0 | 500.0 | 1.80× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 506.0 | 279.8 | 1.81× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,800.0 | 2,100.0 | 1.81× faster |
| Arguments: tobytes order | 8 × 3, float64 | 290.0 | 160.0 | 1.81× faster |
| Output reuse: sqrt | 8 × 3, float64 | 290.0 | 160.0 | 1.81× faster |
| logical and | 1,024 elements | 757.2 | 417.7 | 1.81× faster |
| remainder | 3 elements | 262.7 | 144.9 | 1.81× faster |
| divide | 3 elements | 238.5 | 131.4 | 1.82× faster |
| bitwise xor | 1,024 elements | 503.0 | 277.1 | 1.82× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 550.0 | 1.82× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 550.0 | 1.82× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 550.0 | 1.82× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 550.0 | 1.82× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,000.0 | 1,100.0 | 1.82× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 400.0 | 220.0 | 1.82× faster |
| Output reuse: equal | 512 × 3, float64 | 600.0 | 330.0 | 1.82× faster |
| Output reuse: less equal | 512 × 3, float64 | 600.0 | 330.0 | 1.82× faster |
| Output reuse: greater | 512 × 3, float64 | 600.0 | 330.0 | 1.82× faster |
| sinh | 3 elements | 247.5 | 136.0 | 1.82× faster |
| integer maximum | 1,024 elements, int64 | 453.6 | 249.1 | 1.82× faster |
| ndim | 1,024 elements | 159.5 | 87.5 | 1.82× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 750.0 | 410.0 | 1.83× faster |
| Output reuse: sign | 512 × 3, float64 | 970.0 | 530.0 | 1.83× faster |
| logical or | 1,024 elements | 758.6 | 413.9 | 1.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,100.0 | 600.0 | 1.83× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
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
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| integer operator.multiply | 1,024 elements, int64 | 678.1 | 369.7 | 1.83× faster |
| Array method: flatten | 3 elements | 177.9 | 96.9 | 1.84× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 2,075.0 | 1,130.0 | 1.84× faster |
| integer operator.subtract | 1,024 elements, int64 | 526.9 | 286.8 | 1.84× faster |
| sqrt out | 8 elements | 285.0 | 155.0 | 1.84× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 650.0 | 1.85× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| Output reuse: fmin | 512 × 3, float64 | 850.0 | 460.0 | 1.85× faster |
| Output reuse: greater equal | 512 × 3, float64 | 610.0 | 330.0 | 1.85× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 10,000.0 | 5,400.0 | 1.85× faster |
| trunc | 1,024 elements | 394.5 | 213.0 | 1.85× faster |
| subtract | 1,024 elements | 452.7 | 243.9 | 1.86× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,900.0 | 2,100.0 | 1.86× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| random.uniform | 1,024 elements | 4,794.5 | 2,581.0 | 1.86× faster |
| arcsinh | 3 elements | 256.5 | 138.0 | 1.86× faster |
| Array method: copy | 3 elements | 177.9 | 95.7 | 1.86× faster |
| ndim | 3 elements | 160.0 | 86.0 | 1.86× faster |
| fmax | 1,024 elements | 447.5 | 240.0 | 1.86× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,530.0 | 820.0 | 1.87× faster |
| Output reuse: fmax | 512 × 3, float64 | 860.0 | 460.0 | 1.87× faster |
| divide | 1,024 elements | 462.3 | 247.0 | 1.87× faster |
| empty like | 3 elements | 208.0 | 111.0 | 1.87× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 750.0 | 400.0 | 1.88× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 600.0 | 320.0 | 1.88× faster |
| Output reuse: sign | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| Output reuse: isfinite | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| Output reuse: invert | 8 × 3, int64 | 300.0 | 160.0 | 1.88× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,600.0 | 5,100.0 | 1.88× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 640.0 | 340.0 | 1.88× faster |
| fmin | 1,024 elements | 447.5 | 237.5 | 1.88× faster |
| log10 | 3 elements | 244.5 | 129.5 | 1.89× faster |
| integer add | 3 elements, int64 | 254.7 | 134.9 | 1.89× faster |
| concatenate | 3 elements | 397.5 | 210.5 | 1.89× faster |
| integer operator.not equal | 1,024 elements, int64 | 496.9 | 262.5 | 1.89× faster |
| Output reuse: log | 8 × 3, float64 | 360.0 | 190.0 | 1.89× faster |
| Output reuse: exp | 8 × 3, float64 | 360.0 | 190.0 | 1.89× faster |
| expm1 | 3 elements | 270.0 | 142.5 | 1.89× faster |
| arcsin | 3 elements | 241.0 | 127.0 | 1.90× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 950.0 | 500.0 | 1.90× faster |
| Output reuse: cos | 8 × 3, float64 | 380.0 | 200.0 | 1.90× faster |
| Output reuse: tan | 8 × 3, float64 | 380.0 | 200.0 | 1.90× faster |
| Output reuse: rint | 8 × 3, float64 | 285.0 | 150.0 | 1.90× faster |
| unique: return counts | 512 elements | 7,235.0 | 3,805.0 | 1.90× faster |
| log1p | 3 elements | 241.5 | 127.0 | 1.90× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,699.5 | 5,100.0 | 1.90× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,100.0 | 1,100.0 | 1.91× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,300.0 | 1,200.0 | 1.92× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,150.0 | 600.0 | 1.92× faster |
| square | 1,024 elements | 385.5 | 201.0 | 1.92× faster |
| Arguments: fromiter count | 8 Python integers | 595.0 | 310.0 | 1.92× faster |
| true divide | 3 elements | 251.5 | 130.1 | 1.93× faster |
| Array protocol: pickle | 3 int64 elements | 3,822.8 | 1,976.6 | 1.93× faster |
| Output reuse: floor | 8 × 3, float64 | 300.0 | 155.0 | 1.94× faster |
| where(condition): 1d | 8 elements | 309.9 | 160.0 | 1.94× faster |
| Output reuse: positive | 8 × 3, float64 | 310.0 | 160.0 | 1.94× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 950.0 | 490.0 | 1.94× faster |
| arctan | 3 elements | 239.5 | 123.5 | 1.94× faster |
| fmin.different | 1,024 elements | 414.5 | 213.5 | 1.94× faster |
| exp | 3 elements | 238.0 | 122.5 | 1.94× faster |
| squeeze | 1 × 16 × 64 | 231.5 | 119.0 | 1.95× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 730.0 | 375.0 | 1.95× faster |
| frombuffer.writable | 1,024 elements | 186.0 | 95.5 | 1.95× faster |
| Output reuse: arccos | 8 × 3, float64 | 390.0 | 200.0 | 1.95× faster |
| Output reuse: expm1 | 8 × 3, float64 | 390.0 | 200.0 | 1.95× faster |
| Output reuse: arcsin | 8 × 3, float64 | 390.0 | 200.0 | 1.95× faster |
| log | 3 elements | 242.0 | 124.0 | 1.95× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 410.0 | 210.0 | 1.95× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 410.0 | 210.0 | 1.95× faster |
| frombuffer.writable | 3 elements | 187.0 | 95.5 | 1.96× faster |
| rad2deg | 3 elements | 225.1 | 114.6 | 1.96× faster |
| where(condition): 1d | 512 elements | 1,140.0 | 580.0 | 1.97× faster |
| signbit | 1,024 elements | 332.0 | 168.5 | 1.97× faster |
| integer divmod | 3 elements, int64 | 550.7 | 279.4 | 1.97× faster |
| true divide | 1,024 elements | 498.9 | 252.8 | 1.97× faster |
| log1p | 1,024 elements | 5,000.0 | 2,533.5 | 1.97× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 16,000.0 | 8,100.0 | 1.98× faster |
| Output reuse: power | 512 × 3, float64 | 10,120.0 | 5,110.0 | 1.98× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 655.0 | 330.0 | 1.98× faster |
| Output reuse: expm1 | 512 × 3, float64 | 5,840.0 | 2,940.0 | 1.99× faster |
| operator.divmod | 3 elements | 574.5 | 289.1 | 1.99× faster |
| column stack | 1,024 elements | 1,673.5 | 842.0 | 1.99× faster |
| minimum | 1,024 elements | 446.4 | 224.4 | 1.99× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 392.0 | 197.0 | 1.99× faster |
| integer subtract | 3 elements, int64 | 245.7 | 123.4 | 1.99× faster |
| arctan2 | 3 elements | 272.9 | 136.8 | 1.99× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,099.5 | 550.0 | 2.00× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,700.0 | 850.0 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,200.0 | 600.0 | 2.00× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,200.0 | 2,600.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,300.0 | 1,650.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 550.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 550.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 550.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 550.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 600.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 600.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 550.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 450.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 13,200.0 | 6,600.0 | 2.00× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,400.0 | 700.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,000.0 | 500.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| in-place floor divide | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise and | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| in-place bitwise or | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise xor | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise xor | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| in-place left shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place right shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| Arguments: bincount weights | 8 elements | 400.0 | 200.0 | 2.00× faster |
| Arguments: astype dtype | 512 × 3, float64 | 560.0 | 280.0 | 2.00× faster |
| Output reuse: sin | 8 × 3, float64 | 390.0 | 195.0 | 2.00× faster |
| Output reuse: log2 | 8 × 3, float64 | 380.0 | 190.0 | 2.00× faster |
| Output reuse: trunc | 8 × 3, float64 | 300.0 | 150.0 | 2.00× faster |
| Output reuse: ceil | 8 × 3, float64 | 300.0 | 150.0 | 2.00× faster |
| Output reuse: isinf | 8 × 3, float64 | 300.0 | 150.0 | 2.00× faster |
| Output reuse: signbit | 8 × 3, float64 | 300.0 | 150.0 | 2.00× faster |
| Output reuse: logical not | 8 × 3, float64 | 300.0 | 150.0 | 2.00× faster |
| Output reuse: vecdot | 8 × 3, float64 | 620.0 | 310.0 | 2.00× faster |
| Output reuse: not equal | 512 × 3, float64 | 660.0 | 330.0 | 2.00× faster |
| degrees | 3 elements | 230.1 | 114.8 | 2.00× faster |
| rint | 1,024 elements | 373.5 | 186.0 | 2.01× faster |
| Arguments: take clip | 512 × 3, float64 | 1,970.0 | 980.0 | 2.01× faster |
| log2 | 3 elements | 244.0 | 121.0 | 2.02× faster |
| right shift | 1,024 elements | 557.7 | 276.3 | 2.02× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 21,800.0 | 10,800.0 | 2.02× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 237.4 | 117.6 | 2.02× faster |
| Output reuse: clip | 512 × 3, float64 | 1,910.0 | 945.0 | 2.02× faster |
| integer multiply | 3 elements, int64 | 256.8 | 127.0 | 2.02× faster |
| floor divide | 3 elements | 263.4 | 130.0 | 2.03× faster |
| maximum | 1,024 elements | 437.2 | 215.3 | 2.03× faster |
| Array method: min | 1,024 elements | 481.8 | 237.2 | 2.03× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,300.0 | 2,600.0 | 2.04× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,250.0 | 1,100.0 | 2.05× faster |
| Arguments: transpose axes | 512 × 3, float64 | 450.0 | 220.0 | 2.05× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 900.0 | 440.0 | 2.05× faster |
| Array method: astype | 3 elements | 233.6 | 114.0 | 2.05× faster |
| isfinite | 1,024 elements | 348.0 | 169.5 | 2.05× faster |
| copy | 1,024 elements | 482.0 | 234.5 | 2.06× faster |
| integer pow | 3 elements, int64 | 239.8 | 116.3 | 2.06× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,300.0 | 1,600.0 | 2.06× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,300.0 | 1,600.0 | 2.06× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 1,500.0 | 2.07× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 1,500.0 | 2.07× faster |
| Output reuse: abs | 8 × 3, float64 | 310.0 | 150.0 | 2.07× faster |
| Output reuse: negative | 8 × 3, float64 | 310.0 | 150.0 | 2.07× faster |
| Output reuse: isnan | 8 × 3, float64 | 310.0 | 150.0 | 2.07× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 910.0 | 440.0 | 2.07× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 830.0 | 400.0 | 2.08× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 830.0 | 400.0 | 2.08× faster |
| bitwise or | 3 elements | 241.9 | 116.5 | 2.08× faster |
| add | 1,024 elements | 455.4 | 219.1 | 2.08× faster |
| Output reuse: remainder | 8 × 3, float64 | 520.0 | 250.0 | 2.08× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,250.0 | 600.0 | 2.08× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,500.0 | 1,200.0 | 2.08× faster |
| logical not | 1,024 elements | 715.7 | 343.3 | 2.08× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,230.0 | 589.9 | 2.09× faster |
| empty like | 1,024 elements | 232.0 | 111.0 | 2.09× faster |
| integer power | 3 elements, int64 | 252.9 | 120.9 | 2.09× faster |
| copy | 3 elements | 302.5 | 144.5 | 2.09× faster |
| logical xor | 3 elements | 248.8 | 118.8 | 2.09× faster |
| integer negative | 1,024 elements, int64 | 385.6 | 184.1 | 2.09× faster |
| Output reuse: sinh | 8 × 3, float64 | 440.0 | 210.0 | 2.10× faster |
| Output reuse: cos | 512 × 3, float64 | 5,520.0 | 2,630.0 | 2.10× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,049.5 | 500.0 | 2.10× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,050.0 | 500.0 | 2.10× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,050.0 | 500.0 | 2.10× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,050.0 | 500.0 | 2.10× faster |
| square | 3 elements | 240.5 | 114.0 | 2.11× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 14,349.5 | 6,800.0 | 2.11× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,800.0 | 1,800.0 | 2.11× faster |
| integer floor divide | 3 elements, int64 | 242.7 | 114.9 | 2.11× faster |
| isscalar | 3 elements | 527.5 | 249.5 | 2.11× faster |
| Arguments: astype dtype | 8 × 3, float64 | 275.0 | 130.0 | 2.12× faster |
| sign | 1,024 elements | 712.9 | 336.9 | 2.12× faster |
| logical or | 3 elements | 250.3 | 118.1 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,700.0 | 800.0 | 2.12× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 850.0 | 400.0 | 2.12× faster |
| vstack | 3 elements | 1,240.5 | 583.0 | 2.13× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 830.0 | 390.0 | 2.13× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,320.0 | 1,090.0 | 2.13× faster |
| floor | 1,024 elements | 367.8 | 172.8 | 2.13× faster |
| negative | 1,024 elements | 382.0 | 179.4 | 2.13× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 11,300.0 | 5,300.0 | 2.13× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 11,300.0 | 5,300.0 | 2.13× faster |
| ceil | 1,024 elements | 369.0 | 172.8 | 2.14× faster |
| integer less equal | 3 elements, int64 | 243.7 | 114.1 | 2.14× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,350.0 | 1,100.0 | 2.14× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,700.0 | 5,000.0 | 2.14× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,300.0 | 2.15× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,120.0 | 520.0 | 2.15× faster |
| hypot | 3 elements | 258.7 | 120.1 | 2.15× faster |
| Output reuse: log10 | 8 × 3, float64 | 410.0 | 190.0 | 2.16× faster |
| isscalar | 1,024 elements | 532.0 | 246.0 | 2.16× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,450.0 | 670.0 | 2.16× faster |
| size | 3 elements | 197.0 | 91.0 | 2.16× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,300.0 | 600.0 | 2.17× faster |
| bitwise invert | 3 elements | 217.5 | 100.2 | 2.17× faster |
| rint | 3 elements | 232.5 | 107.0 | 2.17× faster |
| integer maximum | 3 elements, int64 | 251.2 | 115.6 | 2.17× faster |
| size | 1,024 elements | 200.0 | 92.0 | 2.17× faster |
| right shift | 3 elements | 255.3 | 117.4 | 2.17× faster |
| integer operator.multiply | 3 elements, int64 | 273.2 | 125.6 | 2.18× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 11,050.0 | 5,080.0 | 2.18× faster |
| left shift | 3 elements | 250.2 | 115.0 | 2.18× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,440.0 | 2,960.0 | 2.18× faster |
| signbit | 3 elements | 242.0 | 111.0 | 2.18× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 590.0 | 270.0 | 2.19× faster |
| isfinite | 3 elements | 245.0 | 112.0 | 2.19× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 1,050.0 | 2.19× faster |
| Output reuse: floor divide | 8 × 3, float64 | 570.0 | 260.0 | 2.19× faster |
| bitwise xor | 3 elements | 241.2 | 110.0 | 2.19× faster |
| integer not equal | 3 elements, int64 | 251.4 | 114.5 | 2.20× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| in-place bitwise or | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| in-place left shift | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| in-place right shift | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| arccos | 3 elements | 227.5 | 103.4 | 2.20× faster |
| logical and | 3 elements | 248.2 | 112.7 | 2.20× faster |
| where(condition): 2d | 8 × 2 | 484.9 | 220.0 | 2.20× faster |
| bitwise and | 3 elements | 243.8 | 110.5 | 2.21× faster |
| Array method: max | 1,024 elements | 491.0 | 222.4 | 2.21× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,650.0 | 1,200.0 | 2.21× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,650.0 | 1,200.0 | 2.21× faster |
| absolute | 1,024 elements | 378.4 | 171.3 | 2.21× faster |
| copysign | 1,024 elements | 710.5 | 321.5 | 2.21× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,210.0 | 2,810.0 | 2.21× faster |
| isnan | 3 elements | 245.5 | 111.0 | 2.21× faster |
| atleast 1d | 1,024 elements | 201.5 | 91.0 | 2.21× faster |
| integer operator.add | 3 elements, int64 | 274.6 | 123.7 | 2.22× faster |
| interp.periodic | 1,024 elements | 24,872.0 | 11,194.0 | 2.22× faster |
| 3D vector component-wise division | pre-existing rows | 276.0 | 124.2 | 2.22× faster |
| sin | 3 elements | 239.4 | 107.7 | 2.22× faster |
| isinf | 3 elements | 241.5 | 108.5 | 2.23× faster |
| arcsin | 1,024 elements | 4,091.5 | 1,837.5 | 2.23× faster |
| integer minimum | 3 elements, int64 | 254.0 | 114.0 | 2.23× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,300.0 | 2.23× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,900.0 | 1,300.0 | 2.23× faster |
| integer equal | 3 elements, int64 | 254.7 | 113.9 | 2.24× faster |
| integer mod | 3 elements, int64 | 241.2 | 107.8 | 2.24× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 14,100.0 | 6,300.0 | 2.24× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 940.0 | 420.0 | 2.24× faster |
| Array method: astype | 1,024 elements | 493.7 | 220.4 | 2.24× faster |
| integer operator.negative | 1,024 elements, int64 | 405.2 | 180.8 | 2.24× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 22,200.0 | 9,900.0 | 2.24× faster |
| maximum | 3 elements | 250.0 | 111.4 | 2.24× faster |
| integer greater | 3 elements, int64 | 244.1 | 108.6 | 2.25× faster |
| integer add | 1,024 elements, int64 | 477.8 | 212.4 | 2.25× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 400.0 | 2.25× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,350.0 | 600.0 | 2.25× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,350.0 | 600.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| Arguments: transpose axes | 8 × 3, float64 | 450.0 | 200.0 | 2.25× faster |
| abs | 1,024 elements | 408.9 | 181.6 | 2.25× faster |
| left shift | 1,024 elements | 517.6 | 229.4 | 2.26× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 440.0 | 195.0 | 2.26× faster |
| minimum | 3 elements | 247.4 | 109.6 | 2.26× faster |
| Output reuse: invert | 512 × 3, int64 | 610.0 | 270.0 | 2.26× faster |
| invert | 3 elements | 229.2 | 101.4 | 2.26× faster |
| atleast 1d | 3 elements | 203.5 | 90.0 | 2.26× faster |
| Output reuse: copysign | 8 × 3, float64 | 430.0 | 190.0 | 2.26× faster |
| integer remainder | 3 elements, int64 | 243.9 | 107.6 | 2.27× faster |
| tan | 3 elements | 225.6 | 99.5 | 2.27× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,700.0 | 4,700.0 | 2.28× faster |
| integer less | 3 elements, int64 | 247.7 | 108.8 | 2.28× faster |
| bitwise not | 3 elements | 219.5 | 96.2 | 2.28× faster |
| Output reuse: fabs | 8 × 3, float64 | 320.0 | 140.1 | 2.28× faster |
| cos | 3 elements | 227.5 | 99.6 | 2.28× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,200.0 | 1,400.0 | 2.29× faster |
| in-place bitwise and | 3 elements | 800.0 | 350.0 | 2.29× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,074.9 | 470.0 | 2.29× faster |
| divmod | 1,024 elements | 5,180.5 | 2,264.1 | 2.29× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,900.0 | 1,700.0 | 2.29× faster |
| not equal | 3 elements | 249.8 | 108.8 | 2.30× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,149.5 | 500.0 | 2.30× faster |
| integer operator.subtract | 3 elements, int64 | 273.7 | 119.0 | 2.30× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,150.0 | 500.0 | 2.30× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,300.0 | 1,000.0 | 2.30× faster |
| copysign | 3 elements | 268.0 | 116.5 | 2.30× faster |
| sum method: out | 8 × 4 × 3, float64 | 990.0 | 430.0 | 2.30× faster |
| vstack | 1,024 elements | 1,734.0 | 753.0 | 2.30× faster |
| less equal | 3 elements | 264.4 | 114.8 | 2.30× faster |
| 2D vector component-wise division | pre-existing rows | 282.4 | 122.6 | 2.30× faster |
| atleast 2d | 1,024 elements | 374.5 | 162.5 | 2.30× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,300.0 | 2.31× faster |
| integer operator.power | 3 elements, int64 | 273.0 | 118.0 | 2.31× faster |
| power | 1,024 elements | 6,824.5 | 2,946.8 | 2.32× faster |
| atleast 2d | 3 elements | 379.0 | 163.5 | 2.32× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,900.0 | 4,700.0 | 2.32× faster |
| searchsorted | 1,024 elements | 9,243.0 | 3,966.0 | 2.33× faster |
| integer operator.less equal | 3 elements, int64 | 268.6 | 115.2 | 2.33× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,800.0 | 1,200.0 | 2.33× faster |
| bincount | 3 elements | 241.0 | 103.0 | 2.34× faster |
| integer absolute | 3 elements, int64 | 218.2 | 93.2 | 2.34× faster |
| integer greater equal | 3 elements, int64 | 258.8 | 110.5 | 2.34× faster |
| operator.divmod | 1,024 elements | 1,910.8 | 815.5 | 2.34× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 20,400.0 | 8,700.0 | 2.34× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,350.0 | 1,000.0 | 2.35× faster |
| Output reuse: fmax | 8 × 3, float64 | 470.0 | 200.0 | 2.35× faster |
| column stack | 3 elements | 1,156.0 | 491.5 | 2.35× faster |
| Arguments: tobytes order | 512 × 3, float64 | 800.0 | 340.0 | 2.35× faster |
| operator.right shift | 1,024 elements | 577.6 | 245.2 | 2.36× faster |
| greater equal | 3 elements | 255.5 | 108.3 | 2.36× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,360.0 | 1,000.0 | 2.36× faster |
| reshape | 1,024 elements | 512.5 | 217.0 | 2.36× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,100.0 | 2.36× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,040.0 | 440.0 | 2.36× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,280.0 | 540.0 | 2.37× faster |
| greater | 3 elements | 254.9 | 107.4 | 2.37× faster |
| sign | 3 elements | 227.3 | 95.7 | 2.38× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,620.0 | 680.0 | 2.38× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,099.5 | 1,300.0 | 2.38× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,100.0 | 1,300.0 | 2.38× faster |
| Output reuse: log2 | 512 × 3, float64 | 5,295.0 | 2,220.0 | 2.39× faster |
| logical not | 3 elements | 225.2 | 94.4 | 2.39× faster |
| Array method: min | 3 elements | 361.7 | 151.2 | 2.39× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,550.0 | 4,400.0 | 2.40× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 500.0 | 2.40× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,200.0 | 500.0 | 2.40× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 500.0 | 2.40× faster |
| Output reuse: log | 512 × 3, float64 | 5,280.0 | 2,200.0 | 2.40× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,249.5 | 2.40× faster |
| unravel index | 3 elements | 510.5 | 212.5 | 2.40× faster |
| arccos | 1,024 elements | 4,364.5 | 1,816.6 | 2.40× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,850.0 | 1,600.0 | 2.41× faster |
| operator.left shift | 1,024 elements | 573.1 | 237.9 | 2.41× faster |
| integer abs | 1,024 elements, int64 | 457.9 | 189.8 | 2.41× faster |
| operator.left shift | 3 elements | 285.2 | 118.2 | 2.41× faster |
| fmin | 3 elements | 268.0 | 111.0 | 2.41× faster |
| integer positive | 1,024 elements, int64 | 439.7 | 182.0 | 2.42× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,200.0 | 2.42× faster |
| pow | 1,024 elements | 7,189.2 | 2,973.2 | 2.42× faster |
| Output reuse: fmin | 8 × 3, float64 | 460.0 | 190.0 | 2.42× faster |
| Output reuse: power | 8 × 3, float64 | 630.0 | 260.0 | 2.42× faster |
| equal | 3 elements | 263.4 | 108.6 | 2.43× faster |
| integer operator.greater | 3 elements, int64 | 268.9 | 110.8 | 2.43× faster |
| integer operator.add | 1,024 elements, int64 | 508.0 | 209.2 | 2.43× faster |
| operator.floordiv | 3 elements | 274.9 | 113.2 | 2.43× faster |
| Array method: prod | 3 elements | 447.0 | 184.0 | 2.43× faster |
| integer positive | 3 elements, int64 | 218.4 | 89.8 | 2.43× faster |
| result type | 1,024 elements | 165.9 | 68.2 | 2.43× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,150.0 | 2.43× faster |
| integer operator.less | 3 elements, int64 | 267.1 | 109.7 | 2.43× faster |
| result type | 3 elements | 165.9 | 68.1 | 2.44× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,050.0 | 430.0 | 2.44× faster |
| integer abs | 3 elements, int64 | 229.5 | 93.9 | 2.44× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 450.0 | 2.44× faster |
| Output reuse: divide | 8 × 3, float64 | 440.0 | 180.0 | 2.44× faster |
| integer negative | 3 elements, int64 | 231.0 | 94.3 | 2.45× faster |
| integer operator.greater equal | 3 elements, int64 | 270.2 | 110.3 | 2.45× faster |
| full | 1,024 elements | 726.5 | 296.0 | 2.45× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,100.0 | 2.45× faster |
| less | 3 elements | 269.1 | 109.4 | 2.46× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,200.0 | 1,300.0 | 2.46× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 20,200.0 | 8,200.0 | 2.46× faster |
| sqrt | 3 elements | 218.7 | 88.5 | 2.47× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 470.0 | 190.0 | 2.47× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 470.0 | 190.0 | 2.47× faster |
| integer floor divide | 1,024 elements, int64 | 1,187.7 | 479.5 | 2.48× faster |
| 2D vector absolute value | pre-existing rows | 232.3 | 93.7 | 2.48× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,100.0 | 1,250.0 | 2.48× faster |
| integer operator.remainder | 3 elements, int64 | 278.5 | 112.2 | 2.48× faster |
| integer operator.equal | 3 elements, int64 | 272.4 | 109.6 | 2.49× faster |
| integer absolute | 1,024 elements, int64 | 448.8 | 180.5 | 2.49× faster |
| operator.xor | 3 elements | 277.9 | 111.5 | 2.49× faster |
| diag | 32 elements | 968.5 | 388.5 | 2.49× faster |
| frombuffer | 1,024 elements | 219.5 | 88.0 | 2.49× faster |
| integer operator.positive | 1,024 elements, int64 | 464.3 | 186.1 | 2.49× faster |
| fmax | 3 elements | 281.0 | 112.5 | 2.50× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,000.0 | 2.50× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,500.0 | 1,000.0 | 2.50× faster |
| Output reuse: hypot | 8 × 3, float64 | 550.0 | 220.0 | 2.50× faster |
| integer operator.not equal | 3 elements, int64 | 273.3 | 109.2 | 2.50× faster |
| frombuffer | 3 elements | 219.0 | 87.5 | 2.50× faster |
| array equiv | 1,024 elements | 1,276.0 | 509.0 | 2.51× faster |
| Output reuse: floor divide | 512 × 3, float64 | 7,150.1 | 2,850.0 | 2.51× faster |
| Output reuse: sin | 512 × 3, float64 | 5,875.0 | 2,340.0 | 2.51× faster |
| add | 3 elements | 245.9 | 97.6 | 2.52× faster |
| unravel index | 1,024 elements | 1,793.0 | 711.5 | 2.52× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,150.0 | 2.52× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,900.0 | 1,150.0 | 2.52× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 4,400.0 | 2.52× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 4,400.0 | 2.52× faster |
| abs | 3 elements | 237.4 | 94.0 | 2.53× faster |
| integer operator.bitwise or | 3 elements, int64 | 278.1 | 110.1 | 2.53× faster |
| log | 1,024 elements | 3,659.5 | 1,448.5 | 2.53× faster |
| operator.floordiv | 1,024 elements | 1,221.6 | 483.4 | 2.53× faster |
| around.decimals | 1,024 elements | 2,154.0 | 851.0 | 2.53× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 8,100.0 | 3,200.0 | 2.53× faster |
| round.decimals | 1,024 elements | 2,171.0 | 857.0 | 2.53× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,300.0 | 1,300.0 | 2.54× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,300.0 | 1,300.0 | 2.54× faster |
| negative | 3 elements | 226.1 | 89.0 | 2.54× faster |
| absolute | 3 elements | 239.1 | 94.0 | 2.54× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,200.0 | 4,000.0 | 2.55× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,200.0 | 4,000.0 | 2.55× faster |
| integer divmod | 1,024 elements, int64 | 1,912.2 | 749.3 | 2.55× faster |
| invert | 1,024 elements | 442.5 | 173.3 | 2.55× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,250.0 | 4,400.0 | 2.56× faster |
| Array method: max | 3 elements | 381.8 | 149.3 | 2.56× faster |
| nonzero | 3 elements | 419.5 | 164.0 | 2.56× faster |
| Arguments: index range | 512 × 3, float64 | 17,010.0 | 6,645.0 | 2.56× faster |
| around.decimals | 3 elements | 1,573.5 | 614.0 | 2.56× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,000.0 | 3,900.0 | 2.56× faster |
| floor | 3 elements | 227.5 | 88.7 | 2.56× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,800.0 | 4,600.0 | 2.57× faster |
| operator.right shift | 3 elements | 290.9 | 113.4 | 2.57× faster |
| arange | 3 elements | 274.5 | 107.0 | 2.57× faster |
| bool | scalar 1,024 | 183.5 | 71.5 | 2.57× faster |
| power | 3 elements | 263.6 | 102.7 | 2.57× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 1,050.0 | 2.57× faster |
| integer operator.invert | 3 elements, int64 | 237.2 | 92.1 | 2.58× faster |
| bitwise not | 1,024 elements | 445.8 | 172.9 | 2.58× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 1,200.0 | 2.58× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,100.0 | 1,200.0 | 2.58× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,600.0 | 4,100.0 | 2.59× faster |
| 3D vector absolute value | pre-existing rows | 231.3 | 89.4 | 2.59× faster |
| bool | scalar 3 | 185.0 | 71.5 | 2.59× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,080.0 | 1,190.0 | 2.59× faster |
| Output reuse: add | 8 × 3, float64 | 440.0 | 170.0 | 2.59× faster |
| Output reuse: multiply | 8 × 3, float64 | 440.0 | 170.0 | 2.59× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,090.0 | 420.0 | 2.60× faster |
| Output reuse: sinh | 512 × 3, float64 | 9,760.0 | 3,760.0 | 2.60× faster |
| Output reuse: vecdot | 512 × 3, float64 | 2,820.0 | 1,085.0 | 2.60× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,400.0 | 4,000.0 | 2.60× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,300.0 | 500.0 | 2.60× faster |
| shape | 1,024 elements | 182.0 | 70.0 | 2.60× faster |
| integer operator.negative | 3 elements, int64 | 238.3 | 91.6 | 2.60× faster |
| bitwise invert | 1,024 elements | 449.0 | 172.5 | 2.60× faster |
| ceil | 3 elements | 227.5 | 87.4 | 2.60× faster |
| diag | 3 elements | 770.5 | 296.0 | 2.60× faster |
| pow | 3 elements | 267.1 | 102.5 | 2.61× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,350.0 | 900.0 | 2.61× faster |
| Output reuse: minimum | 8 × 3, float64 | 470.0 | 180.0 | 2.61× faster |
| integer operator.absolute | 1,024 elements, int64 | 462.1 | 176.9 | 2.61× faster |
| array equal | 1,024 elements | 1,090.0 | 417.0 | 2.61× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,400.0 | 1,300.0 | 2.62× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,950.0 | 3,800.0 | 2.62× faster |
| shape | 3 elements | 182.0 | 69.5 | 2.62× faster |
| positive | 3 elements | 236.5 | 90.1 | 2.62× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,550.0 | 4,400.0 | 2.62× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 800.0 | 2.62× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,500.0 | 950.0 | 2.63× faster |
| integer operator.bitwise and | 3 elements, int64 | 290.2 | 110.2 | 2.63× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,599.5 | 4,400.0 | 2.64× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 1,100.0 | 2.64× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,900.0 | 1,100.0 | 2.64× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,900.0 | 1,100.0 | 2.64× faster |
| log2 | 1,024 elements | 3,657.0 | 1,386.0 | 2.64× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,100.0 | 4,200.0 | 2.64× faster |
| Output reuse: less | 8 × 3, float64 | 450.0 | 170.0 | 2.65× faster |
| where(condition): 2d | 512 × 2 | 4,140.0 | 1,560.0 | 2.65× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,900.0 | 4,100.0 | 2.66× faster |
| diagonal | 1 × 3 | 498.5 | 187.0 | 2.67× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,400.0 | 900.0 | 2.67× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,600.0 | 3,600.0 | 2.67× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,400.0 | 900.0 | 2.67× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,400.0 | 900.0 | 2.67× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,400.0 | 900.0 | 2.67× faster |
| in-place mod | 3 elements | 800.0 | 300.0 | 2.67× faster |
| Output reuse: divmod | 512 × 3, float64 | 7,840.0 | 2,940.0 | 2.67× faster |
| sinh | 1,024 elements | 6,443.0 | 2,415.5 | 2.67× faster |
| reshape | 3 elements | 522.0 | 195.0 | 2.68× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,390.0 | 890.0 | 2.69× faster |
| Array method: any | 3 elements | 717.0 | 267.0 | 2.69× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 430.0 | 160.0 | 2.69× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 12,100.0 | 4,500.0 | 2.69× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,740.0 | 1,390.0 | 2.69× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,500.0 | 1,300.0 | 2.69× faster |
| diagonal | 32 × 32 | 499.5 | 185.5 | 2.69× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,700.0 | 3,600.0 | 2.69× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,600.0 | 4,300.0 | 2.70× faster |
| Arguments: unique equal nan | 512 elements | 7,045.0 | 2,610.0 | 2.70× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,350.0 | 500.0 | 2.70× faster |
| transpose | 16 × 64 | 312.0 | 115.5 | 2.70× faster |
| transpose | 1 × 3 | 311.0 | 115.0 | 2.70× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,110.0 | 410.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| integer operator.positive | 3 elements, int64 | 236.9 | 87.1 | 2.72× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,250.0 | 2.72× faster |
| 2D vector unary plus | pre-existing rows | 236.6 | 86.9 | 2.72× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,000.0 | 1,100.0 | 2.73× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 3,000.0 | 1,100.0 | 2.73× faster |
| Output reuse: equal | 8 × 3, float64 | 450.0 | 165.0 | 2.73× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,550.0 | 1,300.0 | 2.73× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,120.0 | 410.0 | 2.73× faster |
| integer operator.invert | 1,024 elements, int64 | 459.3 | 167.9 | 2.74× faster |
| fmin.different | 3 elements | 238.0 | 87.0 | 2.74× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,820.0 | 665.0 | 2.74× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,500.0 | 4,200.0 | 2.74× faster |
| eye | 32 × 32 | 991.0 | 361.5 | 2.74× faster |
| sin out | 512 elements | 2,250.0 | 820.0 | 2.74× faster |
| integer operator.absolute | 3 elements, int64 | 246.7 | 89.9 | 2.74× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,840.0 | 670.0 | 2.75× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 8,250.0 | 3,000.0 | 2.75× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,100.0 | 400.0 | 2.75× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,100.0 | 400.0 | 2.75× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,100.0 | 400.0 | 2.75× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,100.0 | 400.0 | 2.75× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,100.0 | 400.0 | 2.75× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,200.0 | 800.0 | 2.75× faster |
| Output reuse: not equal | 8 × 3, float64 | 440.0 | 160.0 | 2.75× faster |
| Output reuse: positive | 512 × 3, float64 | 825.0 | 300.0 | 2.75× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,300.0 | 4,100.0 | 2.76× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,130.0 | 410.0 | 2.76× faster |
| Output reuse: subtract | 8 × 3, float64 | 455.0 | 165.0 | 2.76× faster |
| Output reuse: maximum | 8 × 3, float64 | 470.0 | 170.0 | 2.76× faster |
| Output reuse: less equal | 8 × 3, float64 | 470.0 | 170.0 | 2.76× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,600.0 | 1,300.0 | 2.77× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,050.0 | 740.0 | 2.77× faster |
| subtract | 3 elements | 244.8 | 88.3 | 2.77× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,500.0 | 900.0 | 2.78× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,500.0 | 900.0 | 2.78× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,250.0 | 450.0 | 2.78× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,500.0 | 900.0 | 2.78× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,200.0 | 1,150.0 | 2.78× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,950.0 | 700.0 | 2.79× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 294.0 | 105.5 | 2.79× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,700.0 | 610.0 | 2.79× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,300.0 | 1,900.0 | 2.79× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,350.0 | 1,200.0 | 2.79× faster |
| multiply | 3 elements | 260.6 | 93.2 | 2.80× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,250.0 | 2.80× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,400.0 | 500.0 | 2.80× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,400.0 | 500.0 | 2.80× faster |
| ones | 1,024 elements | 784.4 | 279.7 | 2.80× faster |
| Output reuse: greater | 8 × 3, float64 | 450.0 | 160.0 | 2.81× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,400.0 | 4,400.0 | 2.82× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,400.0 | 4,400.0 | 2.82× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,100.0 | 1,100.0 | 2.82× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,100.0 | 1,100.0 | 2.82× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,700.0 | 4,500.0 | 2.82× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,700.0 | 4,500.0 | 2.82× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,270.0 | 450.0 | 2.82× faster |
| outer | 1,024 elements | 6,431.5 | 2,278.5 | 2.82× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,150.0 | 4,300.0 | 2.83× faster |
| Output reuse: logical not | 512 × 3, float64 | 990.0 | 350.0 | 2.83× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,320.0 | 820.0 | 2.83× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,050.0 | 3,900.0 | 2.83× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 17,300.0 | 6,100.0 | 2.84× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 12,000.0 | 4,200.0 | 2.86× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,340.3 | 468.7 | 2.86× faster |
| 3D vector unary plus | pre-existing rows | 248.5 | 86.8 | 2.86× faster |
| arctan2 | 1,024 elements | 8,840.9 | 3,085.8 | 2.87× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,410.0 | 840.0 | 2.87× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,650.0 | 575.0 | 2.87× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,210.0 | 770.0 | 2.87× faster |
| nanmax | 1,024 elements, finite/NaN | 1,764.0 | 614.0 | 2.87× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,649.5 | 4,400.0 | 2.87× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,600.0 | 1,600.0 | 2.88× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,600.0 | 1,600.0 | 2.88× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,300.0 | 800.0 | 2.88× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,450.0 | 1,200.0 | 2.88× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,800.0 | 4,450.0 | 2.88× faster |
| 3D vector negation | pre-existing rows | 249.8 | 86.7 | 2.88× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,100.0 | 3,500.0 | 2.89× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,600.0 | 900.0 | 2.89× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 900.0 | 2.89× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,600.0 | 900.0 | 2.89× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,600.0 | 900.0 | 2.89× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 13,000.0 | 4,500.0 | 2.89× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,300.0 | 450.0 | 2.89× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,600.0 | 900.0 | 2.89× faster |
| interp.unordered | 3 elements | 543.5 | 188.0 | 2.89× faster |
| nanmin | 1,024 elements, finite/NaN | 1,768.0 | 610.5 | 2.90× faster |
| Arguments: reshape copy | 8 × 3, float64 | 840.0 | 290.0 | 2.90× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 1,000.0 | 2.90× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,000.0 | 2.90× faster |
| take | 1,024 elements | 1,348.0 | 464.0 | 2.91× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,500.0 | 4,300.0 | 2.91× faster |
| round.decimals | 3 elements | 1,888.5 | 648.0 | 2.91× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,500.0 | 1,200.0 | 2.92× faster |
| eye | 2 × 2 | 793.5 | 272.0 | 2.92× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 13,149.5 | 4,500.0 | 2.92× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,800.0 | 1,300.0 | 2.92× faster |
| 2D vector negation | pre-existing rows | 251.7 | 86.1 | 2.92× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 790.0 | 270.0 | 2.93× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,250.0 | 3,500.0 | 2.93× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,050.0 | 700.0 | 2.93× faster |
| variable-count repeat | 512 elements, float64, reversed | 10,550.5 | 3,600.0 | 2.93× faster |
| Output reuse: greater equal | 8 × 3, float64 | 470.0 | 160.0 | 2.94× faster |
| Output reuse: stack | 8 × 3, float64 | 1,660.0 | 565.0 | 2.94× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,500.0 | 4,250.0 | 2.94× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 500.0 | 170.0 | 2.94× faster |
| Output reuse: right shift | 8 × 3, int64 | 500.0 | 170.0 | 2.94× faster |
| flip | 1,024 elements | 350.0 | 119.0 | 2.94× faster |
| variable-count repeat | 512 elements, int64, reversed | 10,600.0 | 3,600.0 | 2.94× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,300.0 | 1,800.0 | 2.94× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 4,155.0 | 1,410.0 | 2.95× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 950.0 | 2.95× faster |
| normalize | 1,024 elements | 1,853.2 | 628.4 | 2.95× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,950.0 | 1,000.0 | 2.95× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,950.0 | 1,000.0 | 2.95× faster |
| 3D vector addition | pre-existing rows | 266.4 | 90.3 | 2.95× faster |
| flip | 3 elements | 350.0 | 118.5 | 2.95× faster |
| Output reuse: right shift | 512 × 3, int64 | 830.0 | 280.0 | 2.96× faster |
| 2D vector addition | pre-existing rows | 264.8 | 89.3 | 2.97× faster |
| sort | 3 elements, non-monotonic | 569.5 | 192.0 | 2.97× faster |
| array equiv | 3 elements | 1,074.0 | 362.0 | 2.97× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 384.1 | 129.3 | 2.97× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,900.0 | 4,000.0 | 2.97× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,800.0 | 4,300.0 | 2.98× faster |
| trace | 32 × 32 | 770.0 | 258.5 | 2.98× faster |
| logical xor | 1,024 elements | 858.5 | 287.3 | 2.99× faster |
| Arguments: interp period | 512 elements | 9,685.0 | 3,240.0 | 2.99× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,920.0 | 975.0 | 2.99× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 8,400.0 | 2,800.0 | 3.00× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,700.0 | 900.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,200.0 | 400.0 | 3.00× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,350.0 | 450.0 | 3.00× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 700.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 700.0 | 3.00× faster |
| in-place floor divide | 1,024 elements | 1,800.0 | 600.0 | 3.00× faster |
| Output reuse: left shift | 512 × 3, int64 | 840.0 | 280.0 | 3.00× faster |
| all | 1,024 elements | 1,408.6 | 468.4 | 3.01× faster |
| squeeze | 1 × 3 | 229.0 | 76.0 | 3.01× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,800.0 | 2,250.0 | 3.02× faster |
| int64 | scalar 3 | 215.0 | 71.0 | 3.03× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 13,050.0 | 4,300.0 | 3.03× faster |
| integer operator.power | 1,024 elements, int64 | 1,512.4 | 498.2 | 3.04× faster |
| divmod | 3 elements | 537.4 | 176.8 | 3.04× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,500.0 | 1,150.0 | 3.04× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 7,000.0 | 2,300.0 | 3.04× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,400.0 | 2,100.0 | 3.05× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,100.0 | 2,000.0 | 3.05× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,100.0 | 2,000.0 | 3.05× faster |
| fliplr | 1,024 elements | 271.0 | 88.5 | 3.06× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,450.0 | 2,100.0 | 3.07× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 650.0 | 3.08× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,000.0 | 650.0 | 3.08× faster |
| trace | 1 × 3 | 762.0 | 247.5 | 3.08× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,850.0 | 600.0 | 3.08× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,850.0 | 600.0 | 3.08× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,700.0 | 1,200.0 | 3.08× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,850.0 | 600.0 | 3.08× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,850.0 | 600.0 | 3.08× faster |
| intp | scalar 3 | 215.0 | 69.5 | 3.09× faster |
| Array protocol: repr | 1,024 int64 elements | 17,394.9 | 5,622.6 | 3.09× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 1,000.0 | 3.10× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,300.0 | 740.0 | 3.11× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,800.0 | 900.0 | 3.11× faster |
| fliplr | 3 elements | 278.5 | 89.5 | 3.11× faster |
| intp | scalar 1,024 | 219.5 | 70.5 | 3.11× faster |
| frombuffer.offset | 3 elements | 409.5 | 131.5 | 3.11× faster |
| full like | 1,024 elements | 1,006.0 | 323.0 | 3.11× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,050.0 | 1,300.0 | 3.12× faster |
| 2D vector subtraction | pre-existing rows | 267.0 | 85.6 | 3.12× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,600.0 | 5,000.0 | 3.12× faster |
| random.randint | 1,024 elements | 8,826.5 | 2,827.5 | 3.12× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,800.0 | 4,100.0 | 3.12× faster |
| 3D vector subtraction | pre-existing rows | 269.9 | 86.4 | 3.12× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 500.0 | 160.0 | 3.12× faster |
| Output reuse: left shift | 8 × 3, int64 | 500.0 | 160.0 | 3.12× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 7,200.0 | 2,300.0 | 3.13× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,700.0 | 1,500.0 | 3.13× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,700.0 | 1,500.0 | 3.13× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,900.0 | 2,200.0 | 3.14× faster |
| frombuffer.offset | 1,024 elements | 412.5 | 131.5 | 3.14× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,200.0 | 700.0 | 3.14× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 13,200.0 | 4,200.0 | 3.14× faster |
| stack | 1,024 elements | 1,804.3 | 573.0 | 3.15× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 7,250.0 | 2,300.0 | 3.15× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,100.0 | 1,300.0 | 3.15× faster |
| int64 | scalar 1,024 | 219.5 | 69.5 | 3.16× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,850.0 | 900.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,900.0 | 600.0 | 3.17× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,300.0 | 2,300.0 | 3.17× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 850.0 | 3.18× faster |
| 3D vector component-wise multiplication | pre-existing rows | 275.4 | 86.5 | 3.18× faster |
| integer pow | 1,024 elements, int64 | 1,498.9 | 470.7 | 3.18× faster |
| Output reuse: clip | 8 × 3, float64 | 1,530.0 | 480.0 | 3.19× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 510.0 | 160.0 | 3.19× faster |
| Output reuse: remainder | 512 × 3, float64 | 7,100.0 | 2,220.0 | 3.20× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,200.0 | 1,000.0 | 3.20× faster |
| Output reuse: log10 | 512 × 3, float64 | 7,580.0 | 2,360.0 | 3.21× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,550.0 | 2,350.0 | 3.21× faster |
| isneginf | 1,024 elements | 1,115.5 | 347.0 | 3.21× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,930.0 | 600.0 | 3.22× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,400.0 | 2,300.0 | 3.22× faster |
| array equal | 3 elements | 877.5 | 272.5 | 3.22× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,800.0 | 4,900.0 | 3.22× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,549.5 | 4,800.0 | 3.24× faster |
| count nonzero | 1,024 elements | 507.0 | 156.5 | 3.24× faster |
| arange | 1,024 elements | 631.0 | 194.5 | 3.24× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 16,249.5 | 5,000.0 | 3.25× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 800.0 | 3.25× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,500.0 | 1,999.5 | 3.25× faster |
| random.rand | 3 elements | 452.5 | 138.5 | 3.27× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,210.0 | 370.0 | 3.27× faster |
| linspace: dtype=float64 | 512 samples | 3,304.9 | 1,010.0 | 3.27× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,600.0 | 1,100.0 | 3.27× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,600.0 | 1,100.0 | 3.27× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,800.0 | 550.0 | 3.27× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,550.0 | 2,000.0 | 3.27× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,950.0 | 900.0 | 3.28× faster |
| ix  | 1,024 elements | 1,675.1 | 510.2 | 3.28× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,899.5 | 2,100.0 | 3.29× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,900.0 | 2,100.0 | 3.29× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,450.0 | 4,700.0 | 3.29× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,250.0 | 380.0 | 3.29× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 16,300.0 | 4,950.0 | 3.29× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,600.0 | 2,000.0 | 3.30× faster |
| moveaxis | 16 × 64 | 2,005.0 | 607.0 | 3.30× faster |
| integer power | 1,024 elements, int64 | 1,569.3 | 474.7 | 3.31× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,650.0 | 800.0 | 3.31× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,150.0 | 1,250.0 | 3.32× faster |
| flatnonzero | 3 elements | 753.5 | 226.5 | 3.33× faster |
| broadcast arrays | 3 elements | 929.5 | 279.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,500.0 | 1,950.0 | 3.33× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,000.0 | 600.0 | 3.33× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,000.0 | 600.0 | 3.33× faster |
| Output reuse: sum | 512 × 3, float64 | 6,005.0 | 1,800.0 | 3.34× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,350.0 | 2,200.0 | 3.34× faster |
| Array method: prod | 1,024 elements | 1,657.5 | 496.0 | 3.34× faster |
| 2D vector component-wise multiplication | pre-existing rows | 286.5 | 85.6 | 3.35× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,900.0 | 4,750.0 | 3.35× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,400.0 | 2,200.0 | 3.36× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,220.0 | 660.0 | 3.36× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,150.0 | 4,500.0 | 3.37× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,750.0 | 2,300.0 | 3.37× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 800.0 | 3.38× faster |
| positive | 1,024 elements | 610.9 | 181.0 | 3.38× faster |
| cumprod | 1,024 elements | 4,434.7 | 1,313.9 | 3.38× faster |
| moveaxis | 1 × 3 | 1,998.5 | 591.5 | 3.38× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,200.0 | 650.0 | 3.38× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,600.0 | 1,950.0 | 3.38× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,100.0 | 1,800.0 | 3.39× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,450.0 | 1,900.0 | 3.39× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,400.0 | 1,000.0 | 3.40× faster |
| Array method: any | 1,024 elements | 877.5 | 258.0 | 3.40× faster |
| Output reuse: hypot | 512 × 3, float64 | 5,000.0 | 1,470.0 | 3.40× faster |
| broadcast arrays | 1,024 elements | 931.5 | 273.5 | 3.41× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,250.0 | 660.0 | 3.41× faster |
| Array method: sum | 3 elements | 379.9 | 111.3 | 3.41× faster |
| integer remainder | 1,024 elements, int64 | 1,705.1 | 499.1 | 3.42× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,100.0 | 1,200.0 | 3.42× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,050.0 | 600.0 | 3.42× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,030.0 | 300.0 | 3.43× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 496.0 | 144.2 | 3.44× faster |
| meshgrid | two 32-element vectors | 7,833.5 | 2,276.5 | 3.44× faster |
| remainder | 1,024 elements | 4,904.1 | 1,424.5 | 3.44× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,747.0 | 507.3 | 3.44× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 900.0 | 3.44× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 900.0 | 3.44× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 900.0 | 3.44× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 900.0 | 3.44× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,200.0 | 1,800.0 | 3.44× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,200.0 | 1,800.0 | 3.44× faster |
| mod | 1,024 elements | 4,914.8 | 1,425.0 | 3.45× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,900.0 | 2,000.0 | 3.45× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,035.0 | 300.0 | 3.45× faster |
| identity | 32 × 32 | 1,364.5 | 393.0 | 3.47× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,300.0 | 950.0 | 3.47× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,300.0 | 950.0 | 3.47× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,260.0 | 650.0 | 3.48× faster |
| Arguments: index range | 8 × 3, float64 | 1,465.0 | 420.0 | 3.49× faster |
| diff | 1,024 elements | 1,666.5 | 477.5 | 3.49× faster |
| Array protocol: iter | 3 int64 elements | 473.3 | 135.6 | 3.49× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,185.0 | 625.0 | 3.50× faster |
| matmul | 3 elements | 483.3 | 138.2 | 3.50× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 800.0 | 3.50× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 800.0 | 3.50× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 800.0 | 3.50× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,750.0 | 500.0 | 3.50× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,750.0 | 500.0 | 3.50× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,750.0 | 500.0 | 3.50× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,000.0 | 2,000.0 | 3.50× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 800.0 | 3.50× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 800.0 | 3.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,500.0 | 1,000.0 | 3.50× faster |
| Arguments: take clip | 8 × 3, float64 | 840.0 | 240.0 | 3.50× faster |
| log10 | 1,024 elements | 5,274.5 | 1,496.5 | 3.52× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,940.0 | 550.0 | 3.53× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 3,000.0 | 850.0 | 3.53× faster |
| integer mod | 1,024 elements, int64 | 1,638.9 | 464.3 | 3.53× faster |
| Output reuse: round | 512 × 3, float64 | 990.0 | 280.0 | 3.54× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 3,900.0 | 1,100.0 | 3.55× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,400.0 | 1,800.0 | 3.56× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,200.0 | 900.0 | 3.56× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,200.0 | 900.0 | 3.56× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,780.0 | 500.0 | 3.56× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 2,850.0 | 800.0 | 3.56× faster |
| vecdot | 3 elements | 408.5 | 114.5 | 3.57× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,100.0 | 1,700.0 | 3.59× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,800.0 | 500.0 | 3.60× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 500.0 | 3.60× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,800.0 | 500.0 | 3.60× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,800.0 | 500.0 | 3.60× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,800.0 | 500.0 | 3.60× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,800.0 | 500.0 | 3.60× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 1,800.0 | 500.0 | 3.60× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 1,000.0 | 3.60× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,060.0 | 570.0 | 3.61× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,809.9 | 500.0 | 3.62× faster |
| ones like | 1,024 elements | 1,019.5 | 281.5 | 3.62× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 800.0 | 3.62× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 800.0 | 3.62× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 17,049.5 | 4,700.0 | 3.63× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 550.0 | 3.64× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 531.9 | 145.9 | 3.65× faster |
| Arguments: std correction | 512 × 3, float64 | 17,140.0 | 4,700.0 | 3.65× faster |
| diff | 3 elements | 1,440.5 | 395.0 | 3.65× faster |
| ravel multi index | 3 elements | 617.0 | 169.0 | 3.65× faster |
| Arguments: fromiter count | 512 Python integers | 7,320.0 | 2,000.0 | 3.66× faster |
| Arguments: std dtype | 512 × 3, float64 | 17,185.0 | 4,695.0 | 3.66× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,200.0 | 600.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,300.0 | 900.0 | 3.67× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,300.0 | 900.0 | 3.67× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,200.0 | 600.0 | 3.67× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,200.0 | 600.0 | 3.67× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 4,400.0 | 1,200.0 | 3.67× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,300.0 | 900.0 | 3.67× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 990.0 | 270.0 | 3.67× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,130.0 | 580.0 | 3.67× faster |
| argmax | 1,024 elements | 1,135.5 | 308.0 | 3.69× faster |
| Output reuse: std | 512 × 3, float64 | 17,930.0 | 4,860.0 | 3.69× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,700.0 | 1,000.0 | 3.70× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,700.0 | 1,000.0 | 3.70× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,700.0 | 1,000.0 | 3.70× faster |
| linalg.norm | 1,024 elements | 1,203.2 | 324.7 | 3.71× faster |
| Arguments: full like shape | 8 × 3, float64 | 890.0 | 240.0 | 3.71× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 515.6 | 138.9 | 3.71× faster |
| Arguments: searchsorted right | 512 elements | 780.0 | 210.0 | 3.71× faster |
| stack | 3 elements | 1,373.4 | 369.5 | 3.72× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 552.0 | 148.2 | 3.72× faster |
| take | 3 elements | 669.0 | 179.5 | 3.73× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 4,100.0 | 1,100.0 | 3.73× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,100.0 | 1,100.0 | 3.73× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,100.0 | 1,100.0 | 3.73× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,100.0 | 3.73× faster |
| Arguments: std ddof | 512 × 3, float64 | 17,580.0 | 4,710.0 | 3.73× faster |
| fromiter | 1,024 elements | 14,161.5 | 3,791.5 | 3.74× faster |
| Arguments: take wrap | 8 × 3, float64 | 860.0 | 230.0 | 3.74× faster |
| broadcast shapes | 1,024 elements | 885.5 | 236.5 | 3.74× faster |
| 2D vector addition | indexed row, tuple as right operand | 539.4 | 144.0 | 3.75× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,250.0 | 600.0 | 3.75× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,000.0 | 800.0 | 3.75× faster |
| Output reuse: radians | 512 × 3, float64 | 1,690.0 | 450.0 | 3.76× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,105.0 | 560.0 | 3.76× faster |
| hstack | 1,024 elements | 1,345.9 | 357.5 | 3.76× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 497.6 | 132.0 | 3.77× faster |
| Output reuse: argmax | 8 × 3, float64 | 830.0 | 220.0 | 3.77× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 543.5 | 144.0 | 3.77× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 527.3 | 139.6 | 3.78× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,400.0 | 900.0 | 3.78× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,400.0 | 900.0 | 3.78× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,400.0 | 900.0 | 3.78× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 900.0 | 3.78× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,400.0 | 900.0 | 3.78× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,300.0 | 1,400.0 | 3.79× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| broadcast shapes | 3 elements | 897.0 | 236.0 | 3.80× faster |
| identity | 2 × 2 | 1,120.0 | 294.5 | 3.80× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,000.0 | 1,050.0 | 3.81× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,050.0 | 800.0 | 3.81× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,050.0 | 800.0 | 3.81× faster |
| count nonzero | 3 elements | 292.0 | 76.5 | 3.82× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 550.0 | 3.82× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,100.0 | 3.82× faster |
| rollaxis | 1 × 3 | 497.0 | 130.0 | 3.82× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,760.0 | 460.0 | 3.83× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,685.0 | 440.0 | 3.83× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 600.0 | 3.83× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 532.2 | 138.4 | 3.85× faster |
| ix  | 3 elements | 1,745.3 | 453.8 | 3.85× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 426.4 | 110.7 | 3.85× faster |
| 2D vector addition | indexed row, tuple as left operand | 533.4 | 138.3 | 3.86× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,400.0 | 1,400.0 | 3.86× faster |
| rollaxis | 16 × 64 | 504.5 | 130.5 | 3.87× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,045.0 | 270.0 | 3.87× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,100.0 | 800.0 | 3.88× faster |
| Arguments: clip bounds | 512 × 3, float64 | 1,900.0 | 490.0 | 3.88× faster |
| linspace: retstep=True | 512 samples | 3,110.0 | 800.0 | 3.89× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,500.0 | 900.0 | 3.89× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,500.0 | 900.0 | 3.89× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,500.0 | 900.0 | 3.89× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,500.0 | 900.0 | 3.89× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,500.0 | 900.0 | 3.89× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 537.4 | 137.9 | 3.90× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,900.0 | 1,000.0 | 3.90× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,900.0 | 1,000.0 | 3.90× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,950.0 | 500.0 | 3.90× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,900.0 | 1,000.0 | 3.90× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,050.0 | 3.90× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,150.0 | 550.0 | 3.91× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 521.1 | 133.2 | 3.91× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 900.0 | 230.0 | 3.91× faster |
| linspace: dtype=bool | 512 samples | 3,640.0 | 929.9 | 3.91× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,350.0 | 600.0 | 3.92× faster |
| Output reuse: nanmax | 512 × 3, float64 | 9,025.0 | 2,300.0 | 3.92× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 433.9 | 110.5 | 3.93× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 5,500.0 | 1,400.0 | 3.93× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 5,500.0 | 1,400.0 | 3.93× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,900.0 | 1,500.0 | 3.93× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,125.0 | 540.0 | 3.94× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 630.0 | 160.0 | 3.94× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 548.2 | 139.2 | 3.94× faster |
| Output reuse: mean | 512 × 3, float64 | 7,050.0 | 1,790.0 | 3.94× faster |
| linspace: dtype=int64 | 512 samples | 4,030.0 | 1,020.0 | 3.95× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 4,350.0 | 1,100.0 | 3.95× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,750.0 | 1,200.0 | 3.96× faster |
| Array method: sum | 1,024 elements | 703.0 | 177.5 | 3.96× faster |
| where | 3 elements | 512.1 | 129.1 | 3.97× faster |
| Output reuse: argmin | 8 × 3, float64 | 835.0 | 210.0 | 3.98× faster |
| isposinf | 1,024 elements | 1,381.0 | 347.0 | 3.98× faster |
| squared distance | 1,024 elements | 1,274.1 | 318.7 | 4.00× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,000.0 | 1,000.0 | 4.00× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,800.0 | 1,200.0 | 4.00× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,800.0 | 1,200.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,600.0 | 900.0 | 4.00× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,600.0 | 900.0 | 4.00× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 4,400.0 | 1,100.0 | 4.00× faster |
| expand dims | 1,024 elements | 1,172.5 | 292.5 | 4.01× faster |
| 3D vector addition | indexed row, tuple as right operand | 556.9 | 138.7 | 4.02× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,070.0 | 1,760.0 | 4.02× faster |
| 2D vector addition | existing row, tuple as right operand | 427.3 | 106.3 | 4.02× faster |
| integer operator.matmul | 3 elements, int64 | 482.0 | 119.8 | 4.02× faster |
| 3D vector subtraction | existing row, tuple as left operand | 443.4 | 110.2 | 4.02× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,490.0 | 370.0 | 4.03× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,015.0 | 1,245.0 | 4.03× faster |
| where | 1,024 elements | 1,106.1 | 274.3 | 4.03× faster |
| 3D vector addition | indexed row, tuple as left operand | 561.8 | 139.1 | 4.04× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,649.5 | 900.0 | 4.05× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,990.0 | 1,230.0 | 4.06× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 561.8 | 138.3 | 4.06× faster |
| 2D vector subtraction | existing row, tuple as left operand | 429.8 | 105.3 | 4.08× faster |
| radians | 1,024 elements | 1,186.3 | 290.4 | 4.09× faster |
| Output reuse: cumsum | 512 × 3, float64 | 5,025.0 | 1,230.0 | 4.09× faster |
| 2D vector addition | existing row, tuple as left operand | 431.3 | 105.2 | 4.10× faster |
| Arguments: searchsorted right | 8 elements | 780.0 | 190.0 | 4.11× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,700.0 | 900.0 | 4.11× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,500.0 | 850.0 | 4.12× faster |
| matmul | 1,024 elements | 896.0 | 217.6 | 4.12× faster |
| deg2rad | 1,024 elements | 1,254.8 | 304.4 | 4.12× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,300.0 | 800.0 | 4.12× faster |
| broadcast to | 1,024 elements | 1,605.5 | 389.0 | 4.13× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,775.0 | 430.0 | 4.13× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 427.3 | 103.4 | 4.13× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 700.0 | 4.14× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,450.0 | 350.0 | 4.14× faster |
| unique: return index | 512 elements | 8,780.0 | 2,115.0 | 4.15× faster |
| Arguments: ones like shape | 8 × 3, float64 | 955.0 | 230.0 | 4.15× faster |
| 3D vector addition | existing row, tuple as right operand | 446.6 | 107.4 | 4.16× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 422.6 | 101.6 | 4.16× faster |
| expand dims | 3 elements | 1,214.0 | 291.5 | 4.16× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,500.0 | 600.0 | 4.17× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,500.0 | 600.0 | 4.17× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 30,534.9 | 7,320.0 | 4.17× faster |
| 2D vector subtraction | existing row, tuple as right operand | 445.2 | 106.7 | 4.17× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,670.0 | 400.0 | 4.17× faster |
| 3D vector addition | existing row, tuple as left operand | 442.8 | 106.0 | 4.18× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 11,700.0 | 2,800.0 | 4.18× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,600.0 | 1,100.0 | 4.18× faster |
| 3D vector subtraction | existing row, tuple as right operand | 448.2 | 106.8 | 4.20× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,100.0 | 500.0 | 4.20× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,100.0 | 500.0 | 4.20× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,100.0 | 500.0 | 4.20× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,100.0 | 500.0 | 4.20× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 840.0 | 200.0 | 4.20× faster |
| zeros like: dtype=bool | 8 elements | 800.0 | 190.0 | 4.21× faster |
| ptp | 1,024 elements | 1,563.0 | 371.0 | 4.21× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 11,800.0 | 2,800.0 | 4.21× faster |
| full like | 3 elements | 631.5 | 149.5 | 4.22× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 467.1 | 110.2 | 4.24× faster |
| Output reuse: amax | 512 × 3, float64 | 8,480.0 | 2,000.0 | 4.24× faster |
| degrees | 1,024 elements | 1,248.9 | 294.5 | 4.24× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,420.0 | 570.0 | 4.25× faster |
| rad2deg | 1,024 elements | 1,185.9 | 279.3 | 4.25× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 10,200.0 | 2,400.0 | 4.25× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,700.0 | 400.0 | 4.25× faster |
| array split | 1,024 elements | 4,356.0 | 1,022.5 | 4.26× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,450.0 | 340.0 | 4.26× faster |
| full | 3 elements | 480.5 | 112.5 | 4.27× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,700.0 | 1,100.0 | 4.27× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,700.0 | 1,100.0 | 4.27× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,700.0 | 1,100.0 | 4.27× faster |
| repeat | 1,024 elements | 1,957.0 | 458.0 | 4.27× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 449.4 | 105.0 | 4.28× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 454.6 | 106.2 | 4.28× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,315.0 | 1,240.0 | 4.29× faster |
| Output reuse: prod | 512 × 3, float64 | 4,305.0 | 1,000.0 | 4.30× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,600.0 | 1,300.0 | 4.31× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 29,734.9 | 6,885.0 | 4.32× faster |
| Array method: all | 3 elements | 644.4 | 149.2 | 4.32× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 12,100.0 | 2,800.0 | 4.32× faster |
| Array protocol: reversed | 1,024 int64 elements | 21,814.5 | 5,043.8 | 4.33× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,900.0 | 900.0 | 4.33× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,200.0 | 1,200.0 | 4.33× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,200.0 | 1,200.0 | 4.33× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,600.0 | 600.0 | 4.33× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,272.8 | 293.4 | 4.34× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 10,000.0 | 2,300.0 | 4.35× faster |
| integer true divide | 3 elements, int64 | 556.1 | 127.9 | 4.35× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,570.0 | 820.0 | 4.35× faster |
| integer true divide | 1,024 elements, int64 | 1,245.7 | 285.6 | 4.36× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,500.0 | 800.0 | 4.38× faster |
| integer divide | 1,024 elements, int64 | 1,245.0 | 284.0 | 4.38× faster |
| integer divide | 3 elements, int64 | 559.5 | 127.6 | 4.38× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,200.0 | 500.0 | 4.40× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 500.0 | 4.40× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 500.0 | 4.40× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,200.0 | 500.0 | 4.40× faster |
| in-place mod | 1,024 elements | 2,200.0 | 500.0 | 4.40× faster |
| Output reuse: var | 512 × 3, float64 | 16,555.0 | 3,750.0 | 4.41× faster |
| split | 1,024 elements | 4,900.0 | 1,107.5 | 4.42× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 26,379.8 | 5,960.0 | 4.43× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 3,100.0 | 700.0 | 4.43× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,350.0 | 530.0 | 4.43× faster |
| cumsum | 1,024 elements | 4,477.0 | 1,009.5 | 4.43× faster |
| meshgrid | two 3-element vectors | 7,235.0 | 1,629.5 | 4.44× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,365.0 | 980.0 | 4.45× faster |
| Array protocol: iter | 1,024 int64 elements | 22,028.0 | 4,924.7 | 4.47× faster |
| around | 1,024 elements | 901.5 | 201.5 | 4.47× faster |
| operator.matmul | 3 elements | 428.0 | 95.5 | 4.48× faster |
| Arguments: array split axis | 512 × 3, float64 | 4,000.0 | 890.0 | 4.49× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,600.0 | 800.0 | 4.50× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,600.0 | 800.0 | 4.50× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 800.0 | 4.50× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 12,600.0 | 2,800.0 | 4.50× faster |
| clip | 1,024 elements | 1,662.5 | 368.7 | 4.51× faster |
| prod | 1,024 elements | 2,257.0 | 497.5 | 4.54× faster |
| vecdot | 1,024 elements | 852.0 | 187.5 | 4.54× faster |
| split | 3 elements | 4,380.0 | 955.5 | 4.58× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,900.0 | 850.0 | 4.59× faster |
| zeros like: dtype=float | 8 elements | 780.0 | 170.0 | 4.59× faster |
| repeat | 3 elements | 638.0 | 139.0 | 4.59× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 471.9 | 102.7 | 4.59× faster |
| integer operator.true divide | 3 elements, int64 | 577.1 | 125.5 | 4.60× faster |
| array split | 3 elements | 3,911.5 | 846.0 | 4.62× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,700.0 | 800.0 | 4.62× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,700.0 | 800.0 | 4.62× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,700.0 | 800.0 | 4.62× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 27,134.8 | 5,845.0 | 4.64× faster |
| zeros like: dtype=int | 8 elements | 790.0 | 170.0 | 4.65× faster |
| unique with inverse indices | 512 elements, int64, reversed | 11,200.0 | 2,400.0 | 4.67× faster |
| linspace: endpoint=False | 512 samples | 2,900.0 | 620.0 | 4.68× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,750.0 | 800.0 | 4.69× faster |
| Output reuse: logical and | 512 × 3, float64 | 1,830.0 | 390.0 | 4.69× faster |
| hypot | 1,024 elements | 4,222.4 | 899.0 | 4.70× faster |
| Output reuse: round | 8 × 3, float64 | 800.0 | 170.0 | 4.71× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 3,060.0 | 650.0 | 4.71× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,789.9 | 380.0 | 4.71× faster |
| Arguments: var ddof | 512 × 3, float64 | 16,985.0 | 3,600.0 | 4.72× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,940.0 | 410.0 | 4.73× faster |
| Arguments: var dtype | 512 × 3, float64 | 16,855.0 | 3,545.0 | 4.75× faster |
| argwhere | 1,024 elements | 3,677.2 | 772.3 | 4.76× faster |
| 3D vector dot product | pre-existing rows | 355.7 | 74.7 | 4.76× faster |
| Arguments: array split axis | 8 × 3, float64 | 4,240.0 | 890.0 | 4.76× faster |
| 2D vector dot product | pre-existing rows | 352.7 | 74.0 | 4.77× faster |
| interp | 3 elements | 544.5 | 114.0 | 4.78× faster |
| interp | 1,024 elements | 3,330.0 | 694.0 | 4.80× faster |
| 2D vector cross product | pre-existing rows | 348.0 | 72.5 | 4.80× faster |
| Arguments: var correction | 512 × 3, float64 | 16,625.1 | 3,460.0 | 4.80× faster |
| round | 1,024 elements | 824.9 | 171.5 | 4.81× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,850.0 | 800.0 | 4.81× faster |
| dot | 3 elements | 359.0 | 74.5 | 4.82× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 11,100.0 | 2,300.0 | 4.83× faster |
| zeros like: dtype=bool | 512 elements | 850.0 | 175.0 | 4.86× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,360.0 | 280.0 | 4.86× faster |
| inner | 1,024 elements | 893.5 | 182.5 | 4.90× faster |
| Output reuse: stack | 512 × 3, float64 | 5,030.0 | 1,020.0 | 4.93× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,530.0 | 310.0 | 4.94× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 9,900.0 | 2,000.0 | 4.95× faster |
| distance | 1,024 elements | 1,744.1 | 350.6 | 4.97× faster |
| operator.matmul | 1,024 elements | 879.5 | 176.0 | 5.00× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,500.0 | 500.0 | 5.00× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,000.0 | 800.0 | 5.00× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 10,000.0 | 2,000.0 | 5.00× faster |
| Output reuse: take | 512 × 3, float64 | 2,150.0 | 430.0 | 5.00× faster |
| broadcast to | 3 elements | 1,947.0 | 387.0 | 5.03× faster |
| dot | 1,024 elements | 796.4 | 157.6 | 5.05× faster |
| zeros like: dtype=float | 512 elements | 990.0 | 195.0 | 5.08× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,700.0 | 2,500.0 | 5.08× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,500.0 | 490.0 | 5.10× faster |
| zeros like: dtype=int | 512 elements | 970.0 | 190.0 | 5.11× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,710.0 | 920.0 | 5.12× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 12,300.0 | 2,400.0 | 5.12× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,980.0 | 970.0 | 5.13× faster |
| array | 1,024 elements | 18,673.0 | 3,631.5 | 5.14× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 9,800.0 | 1,900.0 | 5.16× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,200.0 | 1,200.0 | 5.17× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 6,200.0 | 1,200.0 | 5.17× faster |
| inner | 3 elements | 465.0 | 90.0 | 5.17× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,040.0 | 200.0 | 5.20× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,600.0 | 500.0 | 5.20× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,620.0 | 500.0 | 5.24× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,469.9 | 470.0 | 5.26× faster |
| bincount | 1,024 elements | 1,260.0 | 239.5 | 5.26× faster |
| linalg.det | 32 × 32 | 6,545.6 | 1,236.6 | 5.29× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,650.0 | 500.0 | 5.30× faster |
| determinant | 32 × 32 | 6,242.1 | 1,175.8 | 5.31× faster |
| nonzero | 1,024 elements | 2,347.5 | 442.0 | 5.31× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,030.0 | 1,700.0 | 5.31× faster |
| flatnonzero | 1,024 elements | 2,694.0 | 506.5 | 5.32× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,765.0 | 330.0 | 5.35× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,765.0 | 330.0 | 5.35× faster |
| amax | 1,024 elements | 1,043.9 | 195.0 | 5.35× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 500.0 | 5.40× faster |
| squared length | 1,024 elements | 886.8 | 163.8 | 5.41× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,800.0 | 700.5 | 5.42× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,800.0 | 700.0 | 5.43× faster |
| 2D vector squared length | pre-existing rows | 385.3 | 70.9 | 5.43× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,035.0 | 190.0 | 5.45× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 550.0 | 5.45× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,400.0 | 800.0 | 5.50× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,400.0 | 800.0 | 5.50× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,610.0 | 655.0 | 5.51× faster |
| argmin | 1,024 elements | 1,053.5 | 189.5 | 5.56× faster |
| diagflat | 32 elements | 2,589.0 | 465.5 | 5.56× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,780.0 | 320.0 | 5.56× faster |
| 3D vector squared length | pre-existing rows | 408.3 | 73.3 | 5.57× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,900.0 | 700.0 | 5.57× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,900.0 | 700.0 | 5.57× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 3,010.0 | 540.0 | 5.57× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,290.0 | 590.0 | 5.58× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,060.0 | 190.0 | 5.58× faster |
| amin | 1,024 elements | 1,056.6 | 189.2 | 5.58× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 500.0 | 5.60× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 10,100.0 | 1,800.0 | 5.61× faster |
| Array method: mean | 3 elements | 1,412.5 | 251.5 | 5.62× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,200.5 | 1,100.0 | 5.64× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,890.0 | 510.0 | 5.67× faster |
| squared length | 3 elements | 397.6 | 69.7 | 5.70× faster |
| Output reuse: amin | 512 × 3, float64 | 8,510.0 | 1,485.0 | 5.73× faster |
| Output reuse: take | 8 × 3, float64 | 1,090.0 | 190.0 | 5.74× faster |
| Array protocol: contains | 1,024 int64 elements | 1,233.3 | 214.4 | 5.75× faster |
| isclose | 1,024 elements | 10,273.0 | 1,772.5 | 5.80× faster |
| Output reuse: sum | 8 × 3, float64 | 1,400.0 | 240.0 | 5.83× faster |
| ravel multi index | 1,024 elements | 3,761.5 | 644.5 | 5.84× faster |
| unique: return index, return counts, return inverse | 512 elements | 16,854.9 | 2,880.0 | 5.85× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,400.0 | 750.0 | 5.87× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,350.0 | 230.0 | 5.87× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,060.0 | 180.0 | 5.89× faster |
| Output reuse: isneginf | 8 × 3, float64 | 885.0 | 150.0 | 5.90× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,065.0 | 180.0 | 5.92× faster |
| hstack | 3 elements | 904.6 | 152.1 | 5.95× faster |
| Array method: mean | 1,024 elements | 1,947.0 | 327.0 | 5.95× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 500.0 | 6.00× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 12,000.0 | 2,000.0 | 6.00× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,680.0 | 280.0 | 6.00× faster |
| Output reuse: nansum | 512 × 3, float64 | 7,935.0 | 1,320.0 | 6.01× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 12,100.0 | 2,000.0 | 6.05× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,275.0 | 210.0 | 6.07× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 10,389.9 | 1,710.0 | 6.08× faster |
| ones | 3 elements | 542.6 | 89.2 | 6.08× faster |
| Output reuse: amax | 8 × 3, float64 | 1,460.0 | 240.0 | 6.08× faster |
| Output reuse: prod | 8 × 3, float64 | 1,340.0 | 220.0 | 6.09× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 10,079.9 | 1,650.0 | 6.11× faster |
| around | 3 elements | 730.5 | 119.5 | 6.11× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 2,020.0 | 330.0 | 6.12× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,700.0 | 440.0 | 6.14× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 10,084.9 | 1,640.0 | 6.15× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,700.0 | 600.0 | 6.17× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 12,400.0 | 2,000.0 | 6.20× faster |
| Arguments: unique options | 512 elements | 17,695.0 | 2,850.0 | 6.21× faster |
| argmax | 3 elements | 803.5 | 129.0 | 6.23× faster |
| Arguments: sort descending | 512 × 3, float64 | 6,920.0 | 1,110.0 | 6.23× faster |
| Output reuse: all | 8 × 3, float64 | 1,390.0 | 220.0 | 6.32× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 11,700.0 | 1,850.0 | 6.32× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,800.0 | 600.0 | 6.33× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,860.0 | 450.0 | 6.36× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,735.0 | 430.0 | 6.36× faster |
| Output reuse: any | 8 × 3, float64 | 1,400.0 | 220.0 | 6.36× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,800.0 | 2,000.0 | 6.40× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,500.0 | 700.0 | 6.43× faster |
| Output reuse: amin | 8 × 3, float64 | 1,480.0 | 230.0 | 6.43× faster |
| zeros like | 1,024 elements | 925.1 | 143.6 | 6.44× faster |
| outer | 3 elements | 1,078.0 | 167.0 | 6.46× faster |
| argmin | 3 elements | 791.0 | 122.5 | 6.46× faster |
| ones like | 3 elements | 757.5 | 117.0 | 6.47× faster |
| random.uniform | 3 elements | 1,147.0 | 177.0 | 6.48× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,670.0 | 410.0 | 6.51× faster |
| argsort | 3 elements, non-monotonic | 874.0 | 133.5 | 6.55× faster |
| sum | 1,024 elements | 1,179.0 | 180.0 | 6.55× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,275.0 | 1,110.0 | 6.55× faster |
| linspace | 1,024 elements | 3,189.0 | 483.0 | 6.60× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 3,110.0 | 470.0 | 6.62× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 15,435.0 | 2,320.0 | 6.65× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,525.0 | 830.0 | 6.66× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,000.0 | 600.0 | 6.67× faster |
| unique: return index | 8 elements | 2,800.0 | 420.0 | 6.67× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 12,700.0 | 1,900.0 | 6.68× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,270.0 | 190.0 | 6.68× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 28,364.8 | 4,220.0 | 6.72× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 6,290.0 | 930.0 | 6.76× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,799.5 | 1,000.0 | 6.80× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,800.0 | 1,000.0 | 6.80× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,295.0 | 190.0 | 6.82× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 12,349.5 | 1,800.0 | 6.86× faster |
| tile | 1,024 elements | 2,207.0 | 321.0 | 6.88× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,900.0 | 1,000.0 | 6.90× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,900.0 | 1,000.0 | 6.90× faster |
| allclose | 1,024 elements | 11,416.0 | 1,649.0 | 6.92× faster |
| Arguments: argsort descending | 512 × 3, float64 | 7,690.0 | 1,110.0 | 6.93× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,110.0 | 160.0 | 6.94× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 29,339.8 | 4,194.9 | 6.99× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,260.0 | 180.0 | 7.00× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,790.0 | 255.0 | 7.02× faster |
| searchsorted | 3 elements | 683.5 | 97.0 | 7.05× faster |
| unique with inverse indices | 512 elements, float64, reversed | 12,150.0 | 1,700.0 | 7.15× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,150.0 | 1,000.0 | 7.15× faster |
| linspace: dtype=float64 | 8 samples | 2,860.0 | 400.0 | 7.15× faster |
| round | 3 elements | 663.7 | 92.7 | 7.16× faster |
| ptp | 3 elements | 1,412.5 | 196.0 | 7.21× faster |
| any | 3 elements | 1,212.0 | 168.0 | 7.21× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,300.0 | 1,000.0 | 7.30× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,350.0 | 1,000.0 | 7.35× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,700.0 | 500.0 | 7.40× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,700.0 | 500.0 | 7.40× faster |
| linspace: dtype=int64 | 8 samples | 3,340.0 | 450.0 | 7.42× faster |
| prod | 3 elements | 960.5 | 128.5 | 7.47× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 12,000.0 | 1,600.0 | 7.50× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,750.0 | 500.0 | 7.50× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,125.0 | 150.0 | 7.50× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,654.9 | 3,684.9 | 7.50× faster |
| isneginf | 3 elements | 815.0 | 108.5 | 7.51× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,880.0 | 250.0 | 7.52× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,550.0 | 1,000.0 | 7.55× faster |
| cumsum | 3 elements | 1,025.5 | 135.5 | 7.57× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,800.0 | 500.0 | 7.60× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,800.0 | 500.0 | 7.60× faster |
| linspace: retstep=True | 8 samples | 2,665.0 | 350.0 | 7.61× faster |
| var | 1,024 elements | 5,630.0 | 734.0 | 7.67× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 27,699.9 | 3,610.0 | 7.67× faster |
| zeros like | 3 elements | 675.4 | 87.3 | 7.74× faster |
| nansum | 1,024 elements, finite/NaN | 4,350.5 | 558.0 | 7.80× faster |
| std | 1,024 elements | 5,982.5 | 764.0 | 7.83× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,880.0 | 240.0 | 7.83× faster |
| diagflat | 3 elements | 2,760.0 | 351.0 | 7.86× faster |
| linspace: dtype=bool | 8 samples | 3,310.0 | 420.0 | 7.88× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,204.9 | 3,410.0 | 7.98× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,659.8 | 3,460.0 | 7.99× faster |
| linspace: endpoint=False | 8 samples | 2,480.0 | 310.0 | 8.00× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,370.0 | 420.0 | 8.02× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 27,279.9 | 3,384.9 | 8.06× faster |
| indices | 2 × 2 | 1,688.5 | 209.5 | 8.06× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,500.0 | 800.0 | 8.12× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 29,719.8 | 3,620.0 | 8.21× faster |
| any | 1,024 elements | 1,373.0 | 167.0 | 8.22× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,600.0 | 800.0 | 8.25× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,500.0 | 900.0 | 8.33× faster |
| interp.unordered | 1,024 elements | 42,947.0 | 5,137.5 | 8.36× faster |
| 2D vector squared distance | pre-existing rows | 610.4 | 72.7 | 8.40× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,435.0 | 170.0 | 8.44× faster |
| 3D vector squared distance | pre-existing rows | 615.9 | 72.8 | 8.46× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,950.0 | 230.0 | 8.48× faster |
| Arguments: interp period | 8 elements | 6,105.0 | 720.0 | 8.48× faster |
| squared distance | 3 elements | 617.3 | 72.3 | 8.54× faster |
| amax | 3 elements | 919.3 | 107.5 | 8.55× faster |
| amin | 3 elements | 959.7 | 112.2 | 8.55× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,900.0 | 800.0 | 8.62× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,349.5 | 850.0 | 8.65× faster |
| sum | 3 elements | 943.4 | 108.7 | 8.68× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,950.0 | 800.0 | 8.69× faster |
| cumprod | 3 elements | 953.2 | 109.0 | 8.74× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 7,000.0 | 800.0 | 8.75× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 7,000.0 | 800.0 | 8.75× faster |
| mean | 1,024 elements | 1,929.5 | 220.0 | 8.77× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 13,584.9 | 1,534.9 | 8.85× faster |
| interp.periodic | 3 elements | 5,882.5 | 659.0 | 8.93× faster |
| Output reuse: logical or | 512 × 3, float64 | 1,820.0 | 200.0 | 9.10× faster |
| Output reuse: ptp | 8 × 3, float64 | 2,005.0 | 220.0 | 9.11× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,400.0 | 700.0 | 9.14× faster |
| roll | 1,024 elements | 4,625.5 | 501.5 | 9.22× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,310.0 | 250.0 | 9.24× faster |
| clip | 3 elements | 1,350.4 | 145.8 | 9.26× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,500.0 | 700.0 | 9.29× faster |
| cross | 1,024 × 3 | 17,295.5 | 1,832.7 | 9.44× faster |
| isposinf | 3 elements | 1,020.5 | 108.0 | 9.45× faster |
| fabs | 1,024 elements | 2,124.5 | 221.5 | 9.59× faster |
| Output reuse: any | 512 × 3, float64 | 4,910.0 | 510.0 | 9.63× faster |
| Arguments: sort descending | 8 × 3, float64 | 2,035.0 | 210.0 | 9.69× faster |
| 3D vector distance | pre-existing rows | 1,039.8 | 106.4 | 9.77× faster |
| 2D vector distance | pre-existing rows | 1,044.4 | 106.8 | 9.78× faster |
| 3D vector length (norm) | pre-existing rows | 776.1 | 79.2 | 9.80× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,465.0 | 250.0 | 9.86× faster |
| linalg.norm | 3 elements | 794.6 | 79.6 | 9.98× faster |
| 2D vector length (norm) | pre-existing rows | 797.9 | 79.4 | 10.05× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,050.0 | 600.0 | 10.08× faster |
| sin | 1,024 elements | 4,070.0 | 399.5 | 10.19× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,745.0 | 170.0 | 10.26× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,700.0 | 650.0 | 10.31× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 6,200.0 | 600.0 | 10.33× faster |
| all | 3 elements | 1,135.7 | 109.7 | 10.35× faster |
| Output reuse: mean | 8 × 3, float64 | 2,500.0 | 240.0 | 10.42× faster |
| distance | 3 elements | 1,055.5 | 101.3 | 10.42× faster |
| nansum | 3 elements, finite/NaN | 2,286.0 | 218.0 | 10.49× faster |
| unique with inverse indices | 8 elements, int64, reversed | 6,300.0 | 600.0 | 10.50× faster |
| tan | 1,024 elements | 4,366.7 | 415.6 | 10.51× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 19,687.0 | 1,864.0 | 10.56× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,080.0 | 290.0 | 10.62× faster |
| cos | 1,024 elements | 4,239.7 | 398.4 | 10.64× faster |
| Output reuse: all | 512 × 3, float64 | 5,050.0 | 470.0 | 10.74× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 7,550.0 | 700.0 | 10.79× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,980.0 | 180.0 | 11.00× faster |
| mean | 3 elements | 1,708.0 | 154.0 | 11.09× faster |
| unique with inverse indices | 8 elements, float64, reversed | 6,800.0 | 600.0 | 11.33× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 8,565.0 | 755.0 | 11.34× faster |
| sort | 1,024 elements, non-monotonic, repeated | 18,819.0 | 1,641.0 | 11.47× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 7,000.0 | 600.0 | 11.67× faster |
| linspace: array endpoints, axis=1 | 512 samples | 12,404.9 | 1,040.0 | 11.93× faster |
| random.randint | 3 elements | 2,765.0 | 223.5 | 12.37× faster |
| Output reuse: var | 8 × 3, float64 | 5,570.0 | 450.0 | 12.38× faster |
| mean method: out | 512 × 4 × 3, float64 | 27,304.8 | 2,199.9 | 12.41× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 27,324.8 | 2,180.0 | 12.53× faster |
| Output reuse: std | 8 × 3, float64 | 5,855.0 | 460.0 | 12.73× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,940.0 | 230.0 | 12.78× faster |
| mean function: out | 512 × 4 × 3, float64 | 26,444.8 | 2,050.0 | 12.90× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 26,404.8 | 2,040.0 | 12.94× faster |
| linalg.det | 3 × 3 | 1,505.4 | 115.8 | 13.00× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 28,104.9 | 2,145.0 | 13.10× faster |
| normalize | 3 elements | 1,160.3 | 87.6 | 13.25× faster |
| roll | 3 elements | 4,282.5 | 323.0 | 13.26× faster |
| 3D vector normalization | pre-existing rows | 1,183.7 | 88.1 | 13.44× faster |
| determinant | 3 × 3 | 1,570.6 | 115.4 | 13.61× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 29,029.9 | 2,110.0 | 13.76× faster |
| linspace | 3 elements | 2,531.5 | 181.1 | 13.98× faster |
| tile | 3 elements | 1,968.5 | 139.0 | 14.16× faster |
| unique: return counts | 8 elements | 5,150.0 | 360.0 | 14.31× faster |
| Arguments: unique equal nan | 8 elements | 5,330.0 | 370.0 | 14.41× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 32,284.9 | 2,240.0 | 14.41× faster |
| 2D vector normalization | pre-existing rows | 1,255.4 | 87.1 | 14.41× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 31,164.9 | 2,110.0 | 14.77× faster |
| linspace: array endpoints, axis=1 | 8 samples | 7,939.9 | 530.0 | 14.98× faster |
| argwhere | 3 elements | 1,663.7 | 109.2 | 15.24× faster |
| sum method: out | 512 × 4 × 3, float64 | 24,019.9 | 1,570.0 | 15.30× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 24,184.9 | 1,570.0 | 15.40× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,705.0 | 370.0 | 15.42× faster |
| nanmax | 3 elements, finite/NaN | 1,676.0 | 108.5 | 15.45× faster |
| Array protocol: contains | 3 int64 elements | 1,065.9 | 68.0 | 15.68× faster |
| unique: return index, return counts, return inverse | 8 elements | 8,874.9 | 560.0 | 15.85× faster |
| Arguments: var correction | 8 × 3, float64 | 5,425.0 | 340.0 | 15.96× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 8,090.0 | 500.0 | 16.18× faster |
| nanmin | 3 elements, finite/NaN | 1,731.5 | 107.0 | 16.18× faster |
| sum function: out | 512 × 4 × 3, float64 | 24,874.9 | 1,530.0 | 16.26× faster |
| Arguments: std correction | 8 × 3, float64 | 5,700.0 | 350.0 | 16.29× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 25,004.8 | 1,530.0 | 16.34× faster |
| Arguments: std ddof | 8 × 3, float64 | 6,060.0 | 370.0 | 16.38× faster |
| Arguments: unique options | 8 elements | 9,180.0 | 560.0 | 16.39× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,970.0 | 340.0 | 17.56× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,670.0 | 310.0 | 18.29× faster |
| unique | 1,024 elements | 8,197.5 | 435.5 | 18.82× faster |
| Output reuse: ptp | 512 × 3, float64 | 16,225.0 | 800.0 | 20.28× faster |
| unique | 3 elements | 4,900.0 | 206.6 | 23.72× faster |
| isclose | 3 elements | 8,353.5 | 261.5 | 31.94× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 150,024.2 | 4,540.0 | 33.04× faster |
| unique: axis=0, return counts | 512 × 2 | 141,814.3 | 4,290.0 | 33.06× faster |
| std | 3 elements | 5,228.0 | 153.5 | 34.06× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 21,220.0 | 610.0 | 34.79× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 21,934.9 | 630.0 | 34.82× faster |
| unique: axis=0, return index | 8 × 2 | 16,924.9 | 470.0 | 36.01× faster |
| unique: axis=0, return index | 512 × 2 | 142,164.2 | 3,830.0 | 37.12× faster |
| unique: axis=0, return counts | 8 × 2 | 18,204.9 | 480.0 | 37.93× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 202,070.1 | 4,980.0 | 40.58× faster |
| var | 3 elements | 4,851.5 | 113.5 | 42.74× faster |
| allclose | 3 elements | 9,632.5 | 156.5 | 61.55× faster |
| cross | 3 elements | 11,101.0 | 95.9 | 115.76× faster |
| 3D vector cross product | pre-existing rows | 11,059.0 | 91.3 | 121.13× faster |
| Array protocol: repr | 3 int64 elements | 12,844.4 | 103.7 | 123.86× faster |
| coplanar | 4 points | 13,690.0 | 50.5 | 271.09× faster |
| coplanar | 1,024 points | 701,694.3 | 1,136.0 | 617.69× faster |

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
