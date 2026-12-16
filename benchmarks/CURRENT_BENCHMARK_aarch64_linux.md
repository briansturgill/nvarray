# nvarray full benchmark (aarch64, linux)

**2026-12-16 13:52 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1991/1997**
Median nvarray vs NumPy: **2.76× faster** · Average nvarray vs NumPy: **4.28× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| asarray **NumPy wins** | 3 elements | 65.0 | 68.5 | 1.05× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 66.0 | 69.0 | 1.05× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 67.0 | 69.0 | 1.03× slower |
| asarray **NumPy wins** | 1,024 elements | 65.5 | 67.0 | 1.02× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 56.4 | 56.5 | 1.00× slower |
| Array method: tolist.rows.int **NumPy wins** | 1,024 × 3 int64 | 74,065.2 | 74,071.2 | 1.00× slower |
| Array protocol: len | 3 int64 elements | 54.0 | 53.4 | 1.01× faster |
| Array method: tolist | 3 elements | 128.2 | 126.0 | 1.02× faster |
| Array method: tobytes | 3 elements | 96.3 | 93.1 | 1.03× faster |
| Array method: tobytes | 1,024 elements | 221.8 | 211.9 | 1.05× faster |
| Array method: tolist | 1,024 elements | 16,175.0 | 15,331.5 | 1.06× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 86,728.2 | 81,503.7 | 1.06× faster |
| Arguments: asarray copy | 8 × 3, float64 | 150.0 | 140.0 | 1.07× faster |
| Arguments: array copy | 512 × 3, float64 | 140.0 | 130.0 | 1.08× faster |
| Arguments: asarray copy | 512 × 3, float64 | 140.0 | 130.0 | 1.08× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 73,939.7 | 67,889.2 | 1.09× faster |
| Array method: reshape | 1,024 elements | 175.0 | 157.7 | 1.11× faster |
| Arguments: array copy | 8 × 3, float64 | 150.0 | 135.0 | 1.11× faster |
| Array protocol: reversed | 3 int64 elements | 279.9 | 251.2 | 1.11× faster |
| Array method: transpose | 3 elements | 183.0 | 161.0 | 1.14× faster |
| Array method: transpose | 1,024 elements | 185.5 | 162.0 | 1.15× faster |
| Array method: tolist.rows | 3 × 3 float64 | 245.5 | 212.5 | 1.16× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,276.1 | 1,092.9 | 1.17× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 59,880.2 | 51,147.6 | 1.17× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 140.0 | 116.5 | 1.20× faster |
| zeros | 1,024 elements | 211.2 | 175.2 | 1.21× faster |
| Array method: ravel | 1,024 elements | 114.1 | 92.8 | 1.23× faster |
| Arguments: astype copy | 8 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| Arguments: astype copy | 512 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 500.0 | 400.0 | 1.25× faster |
| in-place power | 3 elements | 500.0 | 400.0 | 1.25× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| Array method: ravel | 3 elements | 114.0 | 88.6 | 1.29× faster |
| Array method: reshape | 3 elements | 176.7 | 135.8 | 1.30× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,387.3 | 1,065.1 | 1.30× faster |
| empty | 1,024 elements | 154.9 | 118.7 | 1.30× faster |
| Output reuse: sqrt | 512 × 3, float64 | 800.0 | 610.0 | 1.31× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,200.0 | 900.0 | 1.33× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 13,780.0 | 9,890.0 | 1.39× faster |
| nvarray | 3 elements | 135.2 | 96.8 | 1.40× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,400.0 | 1,000.0 | 1.40× faster |
| zeros | 3 elements | 136.0 | 96.7 | 1.41× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 13,980.0 | 9,920.0 | 1.41× faster |
| empty | 3 elements | 130.7 | 92.5 | 1.41× faster |
| random.seed | seed value | 1,385.0 | 979.5 | 1.41× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,000.0 | 700.0 | 1.43× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 500.0 | 350.0 | 1.43× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,809.3 | 1,957.1 | 1.44× faster |
| multiply | 1,024 elements | 433.8 | 300.9 | 1.44× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,300.0 | 900.0 | 1.44× faster |
| mod | 3 elements | 250.5 | 171.3 | 1.46× faster |
| nvarray | 1,024 elements | 211.5 | 144.6 | 1.46× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 13,745.0 | 9,390.0 | 1.46× faster |
| Output reuse: radians | 8 × 3, float64 | 310.0 | 210.0 | 1.48× faster |
| integer less | 1,024 elements, int64 | 400.7 | 270.7 | 1.48× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,200.0 | 800.0 | 1.50× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,050.0 | 700.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 600.0 | 400.0 | 1.50× faster |
| greater equal | 1,024 elements | 405.7 | 270.4 | 1.50× faster |
| sqrt | 1,024 elements | 611.4 | 406.2 | 1.51× faster |
| concatenate | 1,024 elements | 684.5 | 453.0 | 1.51× faster |
| float64 | scalar 1,024 | 122.5 | 81.0 | 1.51× faster |
| array | 3 elements | 216.9 | 142.7 | 1.52× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,200.0 | 2,100.0 | 1.52× faster |
| float64 | scalar 3 | 123.0 | 80.5 | 1.53× faster |
| random.rand | 1,024 elements | 3,839.0 | 2,511.0 | 1.53× faster |
| remainder | 3 elements | 250.7 | 163.9 | 1.53× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,000.0 | 650.0 | 1.54× faster |
| Output reuse: add | 512 × 3, float64 | 680.0 | 440.0 | 1.55× faster |
| indices | 32 × 32 | 2,348.0 | 1,514.5 | 1.55× faster |
| integer greater | 1,024 elements, int64 | 401.9 | 259.1 | 1.55× faster |
| Output reuse: isfinite | 512 × 3, float64 | 450.0 | 290.0 | 1.55× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,400.0 | 900.0 | 1.56× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 900.0 | 1.56× faster |
| integer equal | 1,024 elements, int64 | 420.9 | 270.4 | 1.56× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 2,050.0 | 1.56× faster |
| deg2rad | 3 elements | 225.2 | 143.9 | 1.56× faster |
| integer subtract | 1,024 elements, int64 | 498.5 | 318.3 | 1.57× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 700.0 | 1.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| integer less equal | 1,024 elements, int64 | 411.0 | 261.1 | 1.57× faster |
| less | 1,024 elements | 410.4 | 260.6 | 1.57× faster |
| iterable | 3 elements | 110.5 | 70.0 | 1.58× faster |
| less equal | 1,024 elements | 407.0 | 257.7 | 1.58× faster |
| equal | 1,024 elements | 405.7 | 256.5 | 1.58× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 950.0 | 600.0 | 1.58× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 5,865.0 | 3,700.0 | 1.59× faster |
| arctan | 1,024 elements | 3,437.0 | 2,168.0 | 1.59× faster |
| iterable | 1,024 elements | 110.5 | 69.5 | 1.59× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 350.0 | 220.0 | 1.59× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 800.0 | 500.0 | 1.60× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| sqrt out | 512 elements | 480.0 | 300.0 | 1.60× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 500.0 | 1.60× faster |
| greater | 1,024 elements | 412.9 | 257.8 | 1.60× faster |
| integer greater equal | 1,024 elements, int64 | 422.9 | 263.6 | 1.60× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 14,700.0 | 9,150.0 | 1.61× faster |
| integer multiply | 1,024 elements, int64 | 616.9 | 383.4 | 1.61× faster |
| isnan | 1,024 elements | 363.0 | 225.0 | 1.61× faster |
| floor divide | 1,024 elements | 4,878.4 | 3,021.6 | 1.61× faster |
| Arguments: empty like shape | 8 × 3, float64 | 340.0 | 210.0 | 1.62× faster |
| integer operator.less equal | 1,024 elements, int64 | 420.8 | 259.9 | 1.62× faster |
| Array method: copy | 1,024 elements | 317.8 | 195.9 | 1.62× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 650.0 | 400.0 | 1.62× faster |
| integer operator.less | 1,024 elements, int64 | 419.8 | 257.3 | 1.63× faster |
| Output reuse: degrees | 8 × 3, float64 | 310.0 | 190.0 | 1.63× faster |
| isinf | 1,024 elements | 366.5 | 224.5 | 1.63× faster |
| Output reuse: multiply | 512 × 3, float64 | 670.0 | 410.0 | 1.63× faster |
| integer operator.equal | 1,024 elements, int64 | 419.8 | 256.7 | 1.64× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 900.0 | 550.0 | 1.64× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 550.0 | 1.64× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 900.0 | 550.0 | 1.64× faster |
| vector norm: ord=3, axis=0 | 512 elements | 6,370.0 | 3,890.0 | 1.64× faster |
| bitwise and | 1,024 elements | 499.3 | 304.5 | 1.64× faster |
| integer operator.subtract | 1,024 elements, int64 | 514.6 | 313.5 | 1.64× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,150.0 | 700.0 | 1.64× faster |
| radians | 3 elements | 224.5 | 136.6 | 1.64× faster |
| integer operator.greater equal | 1,024 elements, int64 | 426.6 | 259.5 | 1.64× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,700.0 | 5,900.0 | 1.64× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,700.0 | 5,900.0 | 1.64× faster |
| Array protocol: unpickle | 3 int64 elements | 2,629.7 | 1,598.5 | 1.65× faster |
| integer operator.multiply | 1,024 elements, int64 | 668.8 | 404.7 | 1.65× faster |
| Output reuse: arctan | 512 × 3, float64 | 5,230.0 | 3,160.0 | 1.66× faster |
| Output reuse: subtract | 512 × 3, float64 | 680.0 | 410.0 | 1.66× faster |
| Array method: all | 1,024 elements | 808.0 | 485.4 | 1.66× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 482.6 | 289.7 | 1.67× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,000.0 | 5,400.0 | 1.67× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,000.0 | 600.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 500.0 | 300.0 | 1.67× faster |
| bitwise xor | 1,024 elements | 492.8 | 295.5 | 1.67× faster |
| Arguments: fromiter count | 8 Python integers | 560.0 | 335.0 | 1.67× faster |
| Arguments: empty like shape | 512 × 3, float64 | 360.0 | 215.0 | 1.67× faster |
| Output reuse: concatenate | 8 × 3, float64 | 570.0 | 340.0 | 1.68× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,200.0 | 3,100.0 | 1.68× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,350.0 | 1,400.0 | 1.68× faster |
| bitwise or | 1,024 elements | 494.4 | 294.0 | 1.68× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 370.0 | 220.0 | 1.68× faster |
| sin out | 8 elements | 320.0 | 190.0 | 1.68× faster |
| Output reuse: divmod | 8 × 3, float64 | 810.0 | 480.0 | 1.69× faster |
| operator.xor | 1,024 elements | 513.9 | 304.4 | 1.69× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,900.0 | 2,900.0 | 1.69× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 9,300.0 | 5,500.0 | 1.69× faster |
| fabs | 3 elements | 233.5 | 138.0 | 1.69× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 650.0 | 1.69× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 491.9 | 290.6 | 1.69× faster |
| arcsinh | 1,024 elements | 6,867.5 | 4,053.0 | 1.69× faster |
| integer not equal | 1,024 elements, int64 | 460.1 | 270.7 | 1.70× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 850.0 | 500.0 | 1.70× faster |
| trunc | 3 elements | 244.0 | 143.5 | 1.70× faster |
| integer operator.greater | 1,024 elements, int64 | 440.2 | 258.3 | 1.70× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 580.0 | 340.0 | 1.71× faster |
| Arguments: tobytes order | 8 × 3, float64 | 290.0 | 170.0 | 1.71× faster |
| Arguments: bincount weights | 512 elements | 940.0 | 550.0 | 1.71× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,200.0 | 700.0 | 1.71× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,200.0 | 700.0 | 1.71× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,200.0 | 700.0 | 1.71× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 600.0 | 350.0 | 1.71× faster |
| Output reuse: arctan | 8 × 3, float64 | 360.0 | 210.0 | 1.71× faster |
| Output reuse: isnan | 512 × 3, float64 | 480.0 | 280.0 | 1.71× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,240.0 | 720.0 | 1.72× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 465.0 | 270.0 | 1.72× faster |
| Array method: min | 1,024 elements | 464.0 | 269.1 | 1.72× faster |
| Array method: flatten | 3 elements | 178.8 | 103.6 | 1.73× faster |
| Arguments: bincount weights | 8 elements | 380.0 | 220.0 | 1.73× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 380.0 | 220.0 | 1.73× faster |
| floor divide | 3 elements | 250.6 | 145.0 | 1.73× faster |
| Output reuse: minimum | 512 × 3, float64 | 870.0 | 500.0 | 1.74× faster |
| fromiter | 3 elements | 432.5 | 248.0 | 1.74× faster |
| Array method: flatten | 1,024 elements | 343.8 | 197.1 | 1.74× faster |
| logical and | 1,024 elements | 756.5 | 433.2 | 1.75× faster |
| integer add | 3 elements, int64 | 241.1 | 137.9 | 1.75× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,400.0 | 800.0 | 1.75× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 9,800.0 | 5,600.0 | 1.75× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,050.0 | 600.0 | 1.75× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,050.0 | 600.0 | 1.75× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,050.0 | 600.0 | 1.75× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,050.0 | 600.0 | 1.75× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,050.0 | 600.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,050.0 | 600.0 | 1.75× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,400.0 | 800.0 | 1.75× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 700.0 | 400.0 | 1.75× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 630.0 | 360.0 | 1.75× faster |
| Output reuse: abs | 512 × 3, float64 | 490.0 | 280.0 | 1.75× faster |
| Output reuse: isinf | 512 × 3, float64 | 490.0 | 280.0 | 1.75× faster |
| Output reuse: square | 512 × 3, float64 | 490.0 | 280.0 | 1.75× faster |
| Array method: copy | 3 elements | 181.7 | 103.6 | 1.75× faster |
| not equal | 1,024 elements | 452.7 | 258.1 | 1.75× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,290.0 | 735.0 | 1.76× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,492.4 | 2,553.6 | 1.76× faster |
| Output reuse: maximum | 512 × 3, float64 | 880.0 | 500.0 | 1.76× faster |
| where(condition): 1d | 8 elements | 300.0 | 170.0 | 1.76× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 9,200.0 | 5,200.0 | 1.77× faster |
| degrees | 3 elements | 217.9 | 123.0 | 1.77× faster |
| divide | 3 elements | 238.6 | 134.6 | 1.77× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 10,550.0 | 5,950.0 | 1.77× faster |
| integer operator.not equal | 1,024 elements, int64 | 481.3 | 270.9 | 1.78× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,600.0 | 900.0 | 1.78× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 450.0 | 1.78× faster |
| logical or | 1,024 elements | 755.4 | 424.5 | 1.78× faster |
| logical xor | 3 elements | 243.9 | 137.0 | 1.78× faster |
| true divide | 3 elements | 239.0 | 134.2 | 1.78× faster |
| integer multiply | 3 elements, int64 | 240.3 | 134.9 | 1.78× faster |
| Output reuse: trunc | 512 × 3, float64 | 500.0 | 280.0 | 1.79× faster |
| rad2deg | 3 elements | 217.8 | 121.7 | 1.79× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,150.0 | 1,200.0 | 1.79× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,150.0 | 1,200.0 | 1.79× faster |
| divide | 1,024 elements | 460.5 | 256.4 | 1.80× faster |
| Array method: astype | 3 elements | 220.3 | 122.5 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 900.0 | 500.0 | 1.80× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 900.0 | 500.0 | 1.80× faster |
| in-place power | 1,024 elements | 900.0 | 500.0 | 1.80× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 740.0 | 410.0 | 1.80× faster |
| Output reuse: tan | 512 × 3, float64 | 5,810.1 | 3,215.0 | 1.81× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,350.0 | 1,300.0 | 1.81× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,800.0 | 2,100.0 | 1.81× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,800.0 | 2,100.0 | 1.81× faster |
| trunc | 1,024 elements | 400.0 | 221.0 | 1.81× faster |
| sqrt out | 8 elements | 290.0 | 160.0 | 1.81× faster |
| Output reuse: negative | 512 × 3, float64 | 490.0 | 270.0 | 1.81× faster |
| concatenate | 3 elements | 378.5 | 208.5 | 1.82× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 550.0 | 1.82× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 550.0 | 1.82× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 550.0 | 1.82× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 550.0 | 1.82× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 550.0 | 1.82× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 550.0 | 1.82× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 550.0 | 1.82× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 600.0 | 330.0 | 1.82× faster |
| exp | 1,024 elements | 3,156.0 | 1,732.0 | 1.82× faster |
| subtract | 1,024 elements | 454.6 | 248.9 | 1.83× faster |
| Output reuse: divide | 512 × 3, float64 | 750.0 | 410.0 | 1.83× faster |
| integer minimum | 1,024 elements, int64 | 434.9 | 237.3 | 1.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,100.0 | 600.0 | 1.83× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| in-place bitwise xor | 1,024 elements | 1,100.0 | 600.0 | 1.83× faster |
| arcsinh | 3 elements | 254.0 | 138.5 | 1.83× faster |
| ndim | 3 elements | 160.5 | 87.5 | 1.83× faster |
| random.uniform | 1,024 elements | 4,746.0 | 2,586.0 | 1.84× faster |
| right shift | 3 elements | 242.0 | 131.7 | 1.84× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 2,060.0 | 1,120.0 | 1.84× faster |
| Output reuse: clip | 512 × 3, float64 | 1,805.0 | 980.0 | 1.84× faster |
| ndim | 1,024 elements | 159.5 | 86.5 | 1.84× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| empty like | 3 elements | 208.0 | 112.5 | 1.85× faster |
| Output reuse: arcsin | 8 × 3, float64 | 370.0 | 200.0 | 1.85× faster |
| Output reuse: floor | 512 × 3, float64 | 500.0 | 270.0 | 1.85× faster |
| Output reuse: ceil | 512 × 3, float64 | 500.0 | 270.0 | 1.85× faster |
| arctan2 | 3 elements | 259.1 | 139.8 | 1.85× faster |
| Output reuse: vecdot | 8 × 3, float64 | 575.0 | 310.0 | 1.85× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| Arguments: astype dtype | 8 × 3, float64 | 260.0 | 140.0 | 1.86× faster |
| Output reuse: log1p | 8 × 3, float64 | 390.0 | 210.0 | 1.86× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 9,500.0 | 5,100.0 | 1.86× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 410.0 | 220.0 | 1.86× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,700.0 | 5,200.0 | 1.87× faster |
| Output reuse: rint | 8 × 3, float64 | 280.0 | 150.0 | 1.87× faster |
| frombuffer.writable | 1,024 elements | 184.0 | 98.5 | 1.87× faster |
| sinh | 3 elements | 255.0 | 136.5 | 1.87× faster |
| Output reuse: square | 8 × 3, float64 | 290.0 | 155.0 | 1.87× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 9,550.0 | 5,100.0 | 1.87× faster |
| true divide | 1,024 elements | 482.2 | 257.2 | 1.87× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 750.0 | 400.0 | 1.88× faster |
| Output reuse: logical not | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 15,200.0 | 8,100.0 | 1.88× faster |
| log10 | 3 elements | 246.0 | 131.0 | 1.88× faster |
| unique: return counts | 512 elements | 7,195.0 | 3,830.0 | 1.88× faster |
| arcsin | 3 elements | 243.5 | 129.5 | 1.88× faster |
| integer subtract | 3 elements, int64 | 251.4 | 133.7 | 1.88× faster |
| Output reuse: exp | 512 × 3, float64 | 4,610.0 | 2,450.0 | 1.88× faster |
| fmin | 1,024 elements | 451.5 | 239.5 | 1.89× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,700.0 | 900.0 | 1.89× faster |
| integer pow | 3 elements, int64 | 252.2 | 133.5 | 1.89× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,550.0 | 820.0 | 1.89× faster |
| frombuffer.writable | 3 elements | 185.5 | 98.0 | 1.89× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 890.0 | 470.0 | 1.89× faster |
| operator.divmod | 3 elements | 576.6 | 304.4 | 1.89× faster |
| Output reuse: exp | 8 × 3, float64 | 360.0 | 190.0 | 1.89× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 550.0 | 290.0 | 1.90× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 950.0 | 500.0 | 1.90× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 950.0 | 500.0 | 1.90× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 950.0 | 500.0 | 1.90× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 950.0 | 500.0 | 1.90× faster |
| Arguments: take clip | 512 × 3, float64 | 1,900.0 | 1,000.0 | 1.90× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,700.0 | 5,100.0 | 1.90× faster |
| 3D vector component-wise division | pre-existing rows | 258.3 | 135.6 | 1.90× faster |
| integer maximum | 1,024 elements, int64 | 446.6 | 234.4 | 1.91× faster |
| maximum | 1,024 elements | 464.1 | 243.4 | 1.91× faster |
| log1p | 3 elements | 250.0 | 131.0 | 1.91× faster |
| fmax | 1,024 elements | 454.5 | 238.0 | 1.91× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,150.0 | 600.0 | 1.92× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,150.0 | 600.0 | 1.92× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,150.0 | 600.0 | 1.92× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,150.0 | 600.0 | 1.92× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,300.0 | 1.92× faster |
| Output reuse: expm1 | 8 × 3, float64 | 375.0 | 195.0 | 1.92× faster |
| Output reuse: rint | 512 × 3, float64 | 500.0 | 260.0 | 1.92× faster |
| bitwise and | 3 elements | 244.0 | 126.8 | 1.92× faster |
| arctan | 3 elements | 240.0 | 124.5 | 1.93× faster |
| Array protocol: pickle | 3 int64 elements | 4,071.3 | 2,111.7 | 1.93× faster |
| logical or | 3 elements | 248.5 | 128.8 | 1.93× faster |
| minimum | 1,024 elements | 452.7 | 234.6 | 1.93× faster |
| Output reuse: abs | 8 × 3, float64 | 290.0 | 150.0 | 1.93× faster |
| Output reuse: sqrt | 8 × 3, float64 | 290.0 | 150.0 | 1.93× faster |
| squeeze | 1 × 16 × 64 | 232.0 | 120.0 | 1.93× faster |
| expm1 | 3 elements | 248.5 | 128.5 | 1.93× faster |
| 2D vector component-wise division | pre-existing rows | 260.1 | 134.3 | 1.94× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 1,600.0 | 1.94× faster |
| Output reuse: sign | 8 × 3, float64 | 310.0 | 160.0 | 1.94× faster |
| Output reuse: greater equal | 512 × 3, float64 | 640.0 | 330.0 | 1.94× faster |
| copy | 1,024 elements | 461.0 | 237.5 | 1.94× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,300.0 | 1,700.0 | 1.94× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,300.0 | 1,700.0 | 1.94× faster |
| sin | 3 elements | 221.9 | 114.0 | 1.95× faster |
| Output reuse: cos | 8 × 3, float64 | 370.0 | 190.0 | 1.95× faster |
| Output reuse: log2 | 8 × 3, float64 | 370.0 | 190.0 | 1.95× faster |
| where(condition): 1d | 512 elements | 1,130.0 | 580.0 | 1.95× faster |
| add | 1,024 elements | 452.8 | 232.4 | 1.95× faster |
| logical not | 1,024 elements | 705.1 | 361.6 | 1.95× faster |
| exp | 3 elements | 239.0 | 122.5 | 1.95× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,230.0 | 630.0 | 1.95× faster |
| left shift | 3 elements | 255.3 | 130.7 | 1.95× faster |
| integer greater equal | 3 elements, int64 | 242.1 | 123.9 | 1.95× faster |
| Output reuse: signbit | 512 × 3, float64 | 430.0 | 220.0 | 1.95× faster |
| square | 1,024 elements | 390.0 | 199.5 | 1.95× faster |
| integer floor divide | 3 elements, int64 | 240.9 | 123.0 | 1.96× faster |
| log1p | 1,024 elements | 4,984.0 | 2,539.0 | 1.96× faster |
| hypot | 3 elements | 244.9 | 124.4 | 1.97× faster |
| ceil | 1,024 elements | 367.4 | 186.1 | 1.97× faster |
| bitwise xor | 3 elements | 241.1 | 122.1 | 1.97× faster |
| fmin.different | 1,024 elements | 418.0 | 211.5 | 1.98× faster |
| tan | 3 elements | 221.0 | 111.8 | 1.98× faster |
| Array method: max | 1,024 elements | 461.9 | 233.6 | 1.98× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 890.0 | 450.0 | 1.98× faster |
| column stack | 1,024 elements | 1,661.5 | 838.5 | 1.98× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 13,100.0 | 6,600.0 | 1.98× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 695.0 | 350.0 | 1.99× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,330.0 | 3,685.0 | 1.99× faster |
| expm1 | 1,024 elements | 3,851.5 | 1,936.0 | 1.99× faster |
| integer maximum | 3 elements, int64 | 240.8 | 121.0 | 1.99× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,270.0 | 1,140.0 | 1.99× faster |
| sign | 1,024 elements | 730.4 | 365.7 | 2.00× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,600.0 | 2,800.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,000.0 | 500.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 800.0 | 400.0 | 2.00× faster |
| in-place floor divide | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place mod | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise and | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise and | 1,024 elements | 1,100.0 | 550.0 | 2.00× faster |
| in-place bitwise or | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| in-place bitwise xor | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place left shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place left shift | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| in-place right shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place right shift | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 400.0 | 200.0 | 2.00× faster |
| Arguments: transpose axes | 512 × 3, float64 | 420.0 | 210.0 | 2.00× faster |
| Output reuse: negative | 8 × 3, float64 | 300.0 | 150.0 | 2.00× faster |
| Output reuse: positive | 8 × 3, float64 | 300.0 | 150.0 | 2.00× faster |
| Output reuse: tan | 8 × 3, float64 | 380.0 | 190.0 | 2.00× faster |
| Output reuse: arccos | 8 × 3, float64 | 380.0 | 190.0 | 2.00× faster |
| Output reuse: trunc | 8 × 3, float64 | 300.0 | 150.0 | 2.00× faster |
| Output reuse: floor | 8 × 3, float64 | 300.0 | 150.0 | 2.00× faster |
| Output reuse: ceil | 8 × 3, float64 | 300.0 | 150.0 | 2.00× faster |
| Output reuse: isnan | 8 × 3, float64 | 300.0 | 150.0 | 2.00× faster |
| Output reuse: floor divide | 8 × 3, float64 | 520.0 | 260.0 | 2.00× faster |
| integer not equal | 3 elements, int64 | 240.8 | 120.3 | 2.00× faster |
| rint | 1,024 elements | 375.5 | 187.0 | 2.01× faster |
| log2 | 3 elements | 246.0 | 122.5 | 2.01× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 397.0 | 197.5 | 2.01× faster |
| log | 3 elements | 246.5 | 122.0 | 2.02× faster |
| where(condition): 2d | 8 × 2 | 485.0 | 240.0 | 2.02× faster |
| Output reuse: fmin | 512 × 3, float64 | 890.0 | 440.0 | 2.02× faster |
| Output reuse: fmax | 512 × 3, float64 | 880.0 | 435.0 | 2.02× faster |
| integer remainder | 3 elements, int64 | 252.7 | 124.9 | 2.02× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 790.0 | 390.0 | 2.03× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 790.0 | 390.0 | 2.03× faster |
| greater | 3 elements | 250.4 | 123.4 | 2.03× faster |
| Output reuse: equal | 512 × 3, float64 | 650.0 | 320.0 | 2.03× faster |
| Output reuse: greater | 512 × 3, float64 | 640.0 | 315.0 | 2.03× faster |
| floor | 1,024 elements | 363.1 | 178.7 | 2.03× faster |
| Output reuse: less | 512 × 3, float64 | 630.0 | 310.0 | 2.03× faster |
| Output reuse: fabs | 8 × 3, float64 | 305.0 | 150.0 | 2.03× faster |
| integer negative | 1,024 elements, int64 | 383.9 | 188.6 | 2.04× faster |
| logical and | 3 elements | 249.2 | 122.4 | 2.04× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,500.0 | 2,700.0 | 2.04× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 21,800.0 | 10,700.0 | 2.04× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,250.0 | 1,100.0 | 2.05× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 880.0 | 430.0 | 2.05× faster |
| Arguments: transpose axes | 8 × 3, float64 | 430.0 | 210.0 | 2.05× faster |
| integer equal | 3 elements, int64 | 244.0 | 119.1 | 2.05× faster |
| integer operator.negative | 1,024 elements, int64 | 382.5 | 186.3 | 2.05× faster |
| integer operator.add | 3 elements, int64 | 272.3 | 132.6 | 2.05× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,800.0 | 2.06× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,600.0 | 1,750.0 | 2.06× faster |
| integer greater | 3 elements, int64 | 244.2 | 118.7 | 2.06× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 10,700.0 | 5,200.0 | 2.06× faster |
| Output reuse: sign | 512 × 3, float64 | 1,030.0 | 500.0 | 2.06× faster |
| integer minimum | 3 elements, int64 | 239.4 | 116.2 | 2.06× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,300.0 | 1,600.0 | 2.06× faster |
| Output reuse: less equal | 512 × 3, float64 | 660.0 | 320.0 | 2.06× faster |
| Output reuse: isinf | 8 × 3, float64 | 310.0 | 150.0 | 2.07× faster |
| empty like | 1,024 elements | 232.5 | 112.5 | 2.07× faster |
| Output reuse: isfinite | 8 × 3, float64 | 300.0 | 145.0 | 2.07× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 890.0 | 430.0 | 2.07× faster |
| cos | 3 elements | 219.4 | 106.0 | 2.07× faster |
| negative | 1,024 elements | 367.2 | 177.3 | 2.07× faster |
| copy | 3 elements | 305.5 | 147.5 | 2.07× faster |
| Output reuse: signbit | 8 × 3, float64 | 290.0 | 140.0 | 2.07× faster |
| bitwise or | 3 elements | 253.3 | 122.1 | 2.07× faster |
| integer mod | 3 elements, int64 | 243.1 | 117.0 | 2.08× faster |
| absolute | 1,024 elements | 378.1 | 181.9 | 2.08× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,250.0 | 2.08× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,040.0 | 500.0 | 2.08× faster |
| isfinite | 1,024 elements | 349.5 | 168.0 | 2.08× faster |
| isscalar | 3 elements | 528.0 | 253.5 | 2.08× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,250.0 | 600.0 | 2.08× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,200.0 | 2.08× faster |
| square | 3 elements | 235.5 | 113.0 | 2.08× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,400.0 | 1,150.0 | 2.09× faster |
| integer operator.subtract | 3 elements, int64 | 268.7 | 128.4 | 2.09× faster |
| Output reuse: expm1 | 512 × 3, float64 | 5,840.0 | 2,790.0 | 2.09× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,700.0 | 3,200.0 | 2.09× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,550.0 | 740.0 | 2.09× faster |
| integer power | 3 elements, int64 | 288.8 | 137.8 | 2.10× faster |
| integer operator.multiply | 3 elements, int64 | 271.9 | 129.6 | 2.10× faster |
| operator.left shift | 3 elements | 271.3 | 129.3 | 2.10× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,050.0 | 500.0 | 2.10× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,050.0 | 500.0 | 2.10× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,050.0 | 500.0 | 2.10× faster |
| signbit | 1,024 elements | 334.0 | 159.0 | 2.10× faster |
| not equal | 3 elements | 259.9 | 123.7 | 2.10× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,450.0 | 690.0 | 2.10× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 820.0 | 390.0 | 2.10× faster |
| integer less | 3 elements, int64 | 253.2 | 120.1 | 2.11× faster |
| integer less equal | 3 elements, int64 | 253.0 | 119.9 | 2.11× faster |
| Arguments: astype dtype | 512 × 3, float64 | 570.0 | 270.0 | 2.11× faster |
| Output reuse: sin | 8 × 3, float64 | 380.0 | 180.0 | 2.11× faster |
| Output reuse: log | 8 × 3, float64 | 380.0 | 180.0 | 2.11× faster |
| greater equal | 3 elements | 249.7 | 118.1 | 2.11× faster |
| abs | 1,024 elements | 389.4 | 184.1 | 2.12× faster |
| equal | 3 elements | 249.7 | 118.0 | 2.12× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 13,550.0 | 6,400.0 | 2.12× faster |
| Output reuse: sinh | 8 × 3, float64 | 445.0 | 210.0 | 2.12× faster |
| Output reuse: remainder | 8 × 3, float64 | 530.0 | 250.0 | 2.12× faster |
| less | 3 elements | 251.8 | 118.7 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,700.0 | 800.0 | 2.12× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 850.0 | 400.0 | 2.12× faster |
| minimum | 3 elements | 262.1 | 123.3 | 2.13× faster |
| rint | 3 elements | 236.0 | 111.0 | 2.13× faster |
| integer operator.power | 3 elements, int64 | 259.2 | 121.8 | 2.13× faster |
| less equal | 3 elements | 250.6 | 117.6 | 2.13× faster |
| arccos | 3 elements | 224.5 | 105.3 | 2.13× faster |
| Output reuse: invert | 8 × 3, int64 | 320.0 | 150.0 | 2.13× faster |
| invert | 3 elements | 225.0 | 105.3 | 2.14× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 10,700.0 | 5,000.0 | 2.14× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 1,400.0 | 2.14× faster |
| isscalar | 1,024 elements | 536.0 | 249.0 | 2.15× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,300.0 | 2.15× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,120.0 | 520.0 | 2.15× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,800.0 | 1,300.0 | 2.15× faster |
| maximum | 3 elements | 247.2 | 114.7 | 2.16× faster |
| integer positive | 3 elements, int64 | 216.2 | 100.2 | 2.16× faster |
| sign | 3 elements | 231.4 | 107.2 | 2.16× faster |
| operator.right shift | 1,024 elements | 572.9 | 265.4 | 2.16× faster |
| operator.right shift | 3 elements | 281.3 | 130.1 | 2.16× faster |
| bitwise not | 3 elements | 215.1 | 99.4 | 2.16× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,300.0 | 600.0 | 2.17× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,300.0 | 600.0 | 2.17× faster |
| signbit | 3 elements | 241.5 | 111.0 | 2.18× faster |
| integer negative | 3 elements, int64 | 228.2 | 104.8 | 2.18× faster |
| isinf | 3 elements | 242.0 | 111.0 | 2.18× faster |
| isfinite | 3 elements | 242.0 | 111.0 | 2.18× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,400.0 | 1,100.0 | 2.18× faster |
| operator.floordiv | 3 elements | 266.2 | 121.9 | 2.18× faster |
| Output reuse: not equal | 512 × 3, float64 | 690.0 | 315.0 | 2.19× faster |
| integer operator.remainder | 3 elements, int64 | 268.5 | 122.5 | 2.19× faster |
| integer operator.greater | 3 elements, int64 | 262.9 | 119.8 | 2.19× faster |
| integer abs | 3 elements, int64 | 214.7 | 97.8 | 2.20× faster |
| isnan | 3 elements | 247.0 | 112.5 | 2.20× faster |
| integer operator.not equal | 3 elements, int64 | 264.4 | 120.3 | 2.20× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| Output reuse: power | 512 × 3, float64 | 10,670.0 | 4,840.0 | 2.20× faster |
| logical not | 3 elements | 218.2 | 98.7 | 2.21× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 19,250.0 | 8,700.0 | 2.21× faster |
| Array method: astype | 1,024 elements | 482.0 | 217.8 | 2.21× faster |
| integer operator.bitwise and | 3 elements, int64 | 268.5 | 121.3 | 2.21× faster |
| sqrt | 3 elements | 221.3 | 99.9 | 2.22× faster |
| Output reuse: cos | 512 × 3, float64 | 5,520.0 | 2,490.0 | 2.22× faster |
| operator.xor | 3 elements | 268.2 | 120.7 | 2.22× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,000.0 | 450.0 | 2.22× faster |
| integer operator.less | 3 elements, int64 | 262.8 | 118.2 | 2.22× faster |
| size | 3 elements | 199.0 | 89.5 | 2.22× faster |
| copysign | 1,024 elements | 708.0 | 318.0 | 2.23× faster |
| interp.periodic | 1,024 elements | 26,165.1 | 11,746.0 | 2.23× faster |
| left shift | 1,024 elements | 526.4 | 236.0 | 2.23× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 1,300.0 | 2.23× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,300.0 | 2.23× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,300.0 | 2.23× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 219.7 | 98.3 | 2.23× faster |
| integer operator.equal | 3 elements, int64 | 264.7 | 118.4 | 2.24× faster |
| integer absolute | 3 elements, int64 | 216.3 | 96.6 | 2.24× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,250.0 | 2.24× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,250.0 | 2.24× faster |
| vstack | 1,024 elements | 1,629.0 | 727.0 | 2.24× faster |
| Output reuse: invert | 512 × 3, int64 | 605.0 | 270.0 | 2.24× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 22,200.0 | 9,900.0 | 2.24× faster |
| operator.left shift | 1,024 elements | 557.2 | 248.4 | 2.24× faster |
| integer operator.less equal | 3 elements, int64 | 265.6 | 118.4 | 2.24× faster |
| copysign | 3 elements | 257.0 | 114.5 | 2.24× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 11,000.0 | 4,900.0 | 2.24× faster |
| integer operator.greater equal | 3 elements, int64 | 266.7 | 118.8 | 2.24× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| size | 1,024 elements | 202.5 | 90.0 | 2.25× faster |
| bitwise invert | 3 elements | 236.1 | 104.9 | 2.25× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 11,600.0 | 5,150.0 | 2.25× faster |
| arccos | 1,024 elements | 4,342.3 | 1,923.5 | 2.26× faster |
| arcsin | 1,024 elements | 4,101.5 | 1,816.0 | 2.26× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,100.0 | 4,900.0 | 2.27× faster |
| right shift | 1,024 elements | 582.3 | 256.5 | 2.27× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,500.0 | 1,100.0 | 2.27× faster |
| Output reuse: hypot | 8 × 3, float64 | 500.0 | 220.0 | 2.27× faster |
| operator.divmod | 1,024 elements | 1,903.2 | 835.7 | 2.28× faster |
| bincount | 3 elements | 241.5 | 106.0 | 2.28× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 11,400.0 | 5,000.0 | 2.28× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 7,300.0 | 3,200.0 | 2.28× faster |
| atleast 1d | 1,024 elements | 204.5 | 89.5 | 2.28× faster |
| integer add | 1,024 elements, int64 | 495.3 | 216.5 | 2.29× faster |
| atleast 2d | 1,024 elements | 384.0 | 167.5 | 2.29× faster |
| positive | 3 elements | 219.2 | 95.4 | 2.30× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,080.0 | 470.0 | 2.30× faster |
| 2D vector absolute value | pre-existing rows | 218.4 | 95.0 | 2.30× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 11,050.0 | 4,800.0 | 2.30× faster |
| integer operator.bitwise or | 3 elements, int64 | 279.3 | 121.1 | 2.31× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,700.0 | 1,600.0 | 2.31× faster |
| 3D vector absolute value | pre-existing rows | 217.9 | 94.2 | 2.31× faster |
| integer abs | 1,024 elements, int64 | 432.5 | 186.8 | 2.32× faster |
| Output reuse: fmin | 8 × 3, float64 | 440.0 | 190.0 | 2.32× faster |
| Output reuse: power | 8 × 3, float64 | 580.0 | 250.0 | 2.32× faster |
| negative | 3 elements | 219.9 | 94.6 | 2.32× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,560.0 | 670.0 | 2.33× faster |
| atleast 1d | 3 elements | 207.5 | 89.0 | 2.33× faster |
| unravel index | 3 elements | 502.5 | 215.5 | 2.33× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,400.0 | 600.0 | 2.33× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,050.0 | 450.0 | 2.33× faster |
| Output reuse: log10 | 8 × 3, float64 | 420.0 | 180.0 | 2.33× faster |
| Output reuse: divide | 8 × 3, float64 | 420.0 | 180.0 | 2.33× faster |
| absolute | 3 elements | 230.8 | 98.7 | 2.34× faster |
| integer absolute | 1,024 elements, int64 | 440.4 | 188.0 | 2.34× faster |
| arange | 3 elements | 273.6 | 116.5 | 2.35× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 2,950.0 | 1,250.0 | 2.36× faster |
| fmin | 3 elements | 268.0 | 113.5 | 2.36× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,385.0 | 1,010.0 | 2.36× faster |
| pow | 3 elements | 257.2 | 108.8 | 2.36× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,200.1 | 2,620.0 | 2.37× faster |
| fmax | 3 elements | 266.5 | 112.5 | 2.37× faster |
| Output reuse: fmax | 8 × 3, float64 | 450.1 | 190.0 | 2.37× faster |
| integer operator.add | 1,024 elements, int64 | 503.5 | 212.2 | 2.37× faster |
| column stack | 3 elements | 1,161.0 | 489.0 | 2.37× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,850.0 | 1,200.0 | 2.38× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,850.0 | 1,200.0 | 2.38× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 950.0 | 400.0 | 2.38× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 950.0 | 400.0 | 2.38× faster |
| integer divmod | 3 elements, int64 | 723.5 | 304.2 | 2.38× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 440.0 | 185.0 | 2.38× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 14,050.0 | 5,900.0 | 2.38× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,430.0 | 2,700.1 | 2.38× faster |
| ceil | 3 elements | 221.0 | 92.8 | 2.38× faster |
| atleast 2d | 3 elements | 383.5 | 161.0 | 2.38× faster |
| power | 3 elements | 257.6 | 108.1 | 2.38× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,100.0 | 1,300.0 | 2.38× faster |
| divmod | 1,024 elements | 5,236.0 | 2,195.5 | 2.38× faster |
| pow | 1,024 elements | 7,169.8 | 2,998.8 | 2.39× faster |
| integer operator.invert | 3 elements, int64 | 233.2 | 97.4 | 2.39× faster |
| result type | 3 elements | 164.8 | 68.8 | 2.40× faster |
| power | 1,024 elements | 7,162.4 | 2,989.7 | 2.40× faster |
| result type | 1,024 elements | 165.4 | 69.0 | 2.40× faster |
| Array method: min | 3 elements | 360.0 | 150.1 | 2.40× faster |
| 2D vector negation | pre-existing rows | 237.3 | 98.9 | 2.40× faster |
| reshape | 1,024 elements | 519.5 | 216.5 | 2.40× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,250.0 | 2.40× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 500.0 | 2.40× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| integer floor divide | 1,024 elements, int64 | 1,251.9 | 520.6 | 2.40× faster |
| integer operator.absolute | 1,024 elements, int64 | 453.3 | 188.4 | 2.41× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,545.0 | 640.0 | 2.41× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,600.0 | 4,800.0 | 2.42× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,900.0 | 1,200.0 | 2.42× faster |
| operator.floordiv | 1,024 elements | 1,209.6 | 500.5 | 2.42× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 324.5 | 134.0 | 2.42× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,150.0 | 1,300.0 | 2.42× faster |
| Arguments: tobytes order | 512 × 3, float64 | 800.0 | 330.0 | 2.42× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,400.0 | 1,400.0 | 2.43× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,200.0 | 4,200.0 | 2.43× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,150.0 | 2.43× faster |
| searchsorted | 1,024 elements | 9,137.5 | 3,751.5 | 2.44× faster |
| nonzero | 3 elements | 407.0 | 167.0 | 2.44× faster |
| integer operator.negative | 3 elements, int64 | 237.9 | 97.6 | 2.44× faster |
| abs | 3 elements | 229.7 | 94.1 | 2.44× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 10,500.0 | 4,300.0 | 2.44× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 440.0 | 180.0 | 2.44× faster |
| Output reuse: maximum | 8 × 3, float64 | 440.0 | 180.0 | 2.44× faster |
| integer positive | 1,024 elements, int64 | 456.3 | 186.6 | 2.45× faster |
| Output reuse: vecdot | 512 × 3, float64 | 2,690.0 | 1,100.0 | 2.45× faster |
| floor | 3 elements | 227.5 | 93.0 | 2.45× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 19,100.0 | 7,800.0 | 2.45× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,800.0 | 4,000.0 | 2.45× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,300.0 | 4,200.0 | 2.45× faster |
| 3D vector unary plus | pre-existing rows | 232.1 | 94.6 | 2.45× faster |
| Array method: max | 3 elements | 367.8 | 149.9 | 2.45× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,700.0 | 1,100.0 | 2.45× faster |
| array equiv | 1,024 elements | 1,247.5 | 508.0 | 2.46× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,950.0 | 1,200.0 | 2.46× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,200.0 | 4,550.0 | 2.46× faster |
| vstack | 3 elements | 1,248.0 | 506.5 | 2.46× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,110.0 | 450.0 | 2.47× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 11,625.0 | 4,710.1 | 2.47× faster |
| Output reuse: add | 8 × 3, float64 | 445.0 | 180.0 | 2.47× faster |
| diag | 32 elements | 968.5 | 391.5 | 2.47× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,020.0 | 1,220.0 | 2.48× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,400.0 | 4,200.0 | 2.48× faster |
| frombuffer | 3 elements | 220.0 | 88.5 | 2.49× faster |
| round.decimals | 1,024 elements | 2,181.5 | 877.0 | 2.49× faster |
| Output reuse: divmod | 512 × 3, float64 | 7,445.0 | 2,990.0 | 2.49× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,500.0 | 1,400.0 | 2.50× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,500.0 | 1,400.0 | 2.50× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,500.0 | 4,200.0 | 2.50× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,000.0 | 4,000.0 | 2.50× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,000.0 | 2.50× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 10,500.0 | 4,200.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,500.0 | 1,000.0 | 2.50× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,250.0 | 1,300.0 | 2.50× faster |
| Array method: prod | 3 elements | 446.5 | 178.5 | 2.50× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,355.0 | 540.1 | 2.51× faster |
| integer operator.positive | 3 elements, int64 | 234.6 | 93.5 | 2.51× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,800.0 | 4,300.0 | 2.51× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,300.0 | 4,100.0 | 2.51× faster |
| unravel index | 1,024 elements | 1,782.5 | 708.0 | 2.52× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,550.1 | 1,410.0 | 2.52× faster |
| around.decimals | 1,024 elements | 2,134.0 | 847.5 | 2.52× faster |
| full | 1,024 elements | 712.0 | 281.5 | 2.53× faster |
| Output reuse: subtract | 8 × 3, float64 | 430.0 | 170.0 | 2.53× faster |
| Output reuse: minimum | 8 × 3, float64 | 430.0 | 170.0 | 2.53× faster |
| Output reuse: copysign | 8 × 3, float64 | 430.0 | 170.0 | 2.53× faster |
| 2D vector unary plus | pre-existing rows | 244.9 | 96.7 | 2.53× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,300.0 | 1,300.0 | 2.54× faster |
| integer operator.absolute | 3 elements, int64 | 244.0 | 96.1 | 2.54× faster |
| bitwise invert | 1,024 elements | 476.4 | 187.2 | 2.54× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,800.0 | 1,100.0 | 2.55× faster |
| add | 3 elements | 245.9 | 96.2 | 2.56× faster |
| round.decimals | 3 elements | 1,590.5 | 621.0 | 2.56× faster |
| bool | scalar 1,024 | 182.0 | 71.0 | 2.56× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,500.0 | 3,700.0 | 2.57× faster |
| integer operator.positive | 1,024 elements, int64 | 474.6 | 184.7 | 2.57× faster |
| bool | scalar 3 | 185.5 | 72.0 | 2.58× faster |
| Arguments: unique equal nan | 512 elements | 6,935.0 | 2,690.0 | 2.58× faster |
| Arguments: reshape copy | 8 × 3, float64 | 800.0 | 310.0 | 2.58× faster |
| diag | 3 elements | 755.0 | 292.5 | 2.58× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,110.0 | 430.0 | 2.58× faster |
| integer operator.invert | 1,024 elements, int64 | 459.0 | 177.6 | 2.58× faster |
| bitwise not | 1,024 elements | 460.4 | 178.1 | 2.59× faster |
| invert | 1,024 elements | 461.6 | 178.5 | 2.59× faster |
| log | 1,024 elements | 3,660.5 | 1,414.5 | 2.59× faster |
| Output reuse: multiply | 8 × 3, float64 | 440.0 | 170.0 | 2.59× faster |
| Output reuse: log | 512 × 3, float64 | 5,280.0 | 2,040.0 | 2.59× faster |
| where(condition): 2d | 512 × 2 | 4,130.0 | 1,595.0 | 2.59× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,850.0 | 1,100.0 | 2.59× faster |
| array equal | 1,024 elements | 1,070.5 | 412.5 | 2.60× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,300.0 | 500.0 | 2.60× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,300.0 | 500.0 | 2.60× faster |
| subtract | 3 elements | 255.1 | 98.1 | 2.60× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,200.0 | 460.0 | 2.61× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,240.0 | 475.0 | 2.61× faster |
| shape | 3 elements | 181.5 | 69.5 | 2.61× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,300.0 | 2.62× faster |
| shape | 1,024 elements | 182.0 | 69.5 | 2.62× faster |
| log2 | 1,024 elements | 3,660.5 | 1,396.0 | 2.62× faster |
| integer divmod | 1,024 elements, int64 | 1,999.8 | 761.9 | 2.62× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,550.0 | 4,400.0 | 2.62× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 800.0 | 2.62× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,285.0 | 870.0 | 2.63× faster |
| Output reuse: sin | 512 × 3, float64 | 5,850.0 | 2,220.0 | 2.64× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,900.0 | 1,100.0 | 2.64× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 1,100.0 | 2.64× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,300.0 | 1,250.0 | 2.64× faster |
| around.decimals | 3 elements | 1,612.5 | 610.5 | 2.64× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,700.0 | 1,400.0 | 2.64× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 740.0 | 280.0 | 2.64× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,110.0 | 420.0 | 2.64× faster |
| transpose | 1 × 3 | 304.5 | 115.0 | 2.65× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,950.0 | 4,500.0 | 2.66× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,930.0 | 725.0 | 2.66× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,370.0 | 890.0 | 2.66× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,770.0 | 1,040.0 | 2.66× faster |
| transpose | 16 × 64 | 306.5 | 115.0 | 2.67× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,050.0 | 2.67× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,400.0 | 900.0 | 2.67× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,200.0 | 1,200.0 | 2.67× faster |
| in-place bitwise or | 3 elements | 800.0 | 300.0 | 2.67× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,950.0 | 1,100.0 | 2.68× faster |
| frombuffer | 1,024 elements | 236.0 | 88.0 | 2.68× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,280.0 | 850.0 | 2.68× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,960.0 | 730.0 | 2.68× faster |
| 3D vector negation | pre-existing rows | 249.4 | 92.8 | 2.69× faster |
| Arguments: index range | 512 × 3, float64 | 17,055.0 | 6,340.1 | 2.69× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,130.0 | 420.0 | 2.69× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,130.0 | 420.0 | 2.69× faster |
| diagonal | 32 × 32 | 504.5 | 187.5 | 2.69× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,500.0 | 1,300.0 | 2.69× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,600.0 | 4,300.0 | 2.70× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,700.0 | 4,700.0 | 2.70× faster |
| diagonal | 1 × 3 | 507.0 | 187.5 | 2.70× faster |
| eye | 32 × 32 | 1,002.0 | 370.5 | 2.70× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,250.0 | 1,200.0 | 2.71× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| ones | 1,024 elements | 826.0 | 303.7 | 2.72× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,250.0 | 4,500.0 | 2.72× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 1,100.0 | 2.73× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 1,100.0 | 2.73× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,000.0 | 1,100.0 | 2.73× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 3,000.0 | 1,100.0 | 2.73× faster |
| multiply | 3 elements | 255.3 | 93.6 | 2.73× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,430.0 | 890.0 | 2.73× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 410.0 | 150.0 | 2.73× faster |
| reshape | 3 elements | 533.0 | 195.0 | 2.73× faster |
| 2D vector component-wise multiplication | pre-existing rows | 264.9 | 96.8 | 2.74× faster |
| sin out | 512 elements | 2,245.0 | 820.0 | 2.74× faster |
| array equiv | 3 elements | 1,020.0 | 372.5 | 2.74× faster |
| 3D vector component-wise multiplication | pre-existing rows | 266.0 | 97.1 | 2.74× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,000.0 | 730.0 | 2.74× faster |
| Output reuse: log2 | 512 × 3, float64 | 5,570.0 | 2,030.0 | 2.74× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,800.0 | 4,300.0 | 2.74× faster |
| sinh | 1,024 elements | 6,607.5 | 2,407.5 | 2.74× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,900.0 | 4,700.0 | 2.74× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,900.0 | 4,700.0 | 2.74× faster |
| divmod | 3 elements | 570.0 | 207.6 | 2.75× faster |
| Output reuse: sinh | 512 × 3, float64 | 9,750.1 | 3,550.0 | 2.75× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,100.0 | 400.0 | 2.75× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,200.0 | 800.0 | 2.75× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,200.0 | 800.0 | 2.75× faster |
| Output reuse: equal | 8 × 3, float64 | 440.0 | 160.0 | 2.75× faster |
| Output reuse: not equal | 8 × 3, float64 | 440.0 | 160.0 | 2.75× faster |
| Output reuse: less equal | 8 × 3, float64 | 440.0 | 160.0 | 2.75× faster |
| Output reuse: greater | 8 × 3, float64 | 440.0 | 160.0 | 2.75× faster |
| Output reuse: greater equal | 8 × 3, float64 | 440.0 | 160.0 | 2.75× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 3,960.0 | 1,440.0 | 2.75× faster |
| arctan2 | 1,024 elements | 8,449.2 | 3,069.6 | 2.75× faster |
| Output reuse: floor divide | 512 × 3, float64 | 7,545.0 | 2,740.0 | 2.75× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,200.0 | 3,700.0 | 2.76× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,600.0 | 4,200.0 | 2.76× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,700.0 | 1,700.0 | 2.76× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 13,000.0 | 4,700.0 | 2.77× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,900.0 | 4,300.0 | 2.77× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 14,000.0 | 5,050.0 | 2.77× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,500.0 | 900.0 | 2.78× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,500.0 | 900.0 | 2.78× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,500.0 | 900.0 | 2.78× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,500.0 | 900.0 | 2.78× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,500.0 | 4,500.0 | 2.78× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,500.0 | 900.0 | 2.78× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,500.0 | 900.0 | 2.78× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,500.0 | 900.0 | 2.78× faster |
| Array method: any | 3 elements | 721.5 | 259.5 | 2.78× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,950.0 | 700.0 | 2.79× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,700.0 | 4,200.0 | 2.79× faster |
| logical xor | 1,024 elements | 856.2 | 306.8 | 2.79× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,600.0 | 4,500.0 | 2.80× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,200.0 | 4,000.0 | 2.80× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,800.0 | 1,000.0 | 2.80× faster |
| outer | 1,024 elements | 6,420.5 | 2,292.5 | 2.80× faster |
| Output reuse: positive | 512 × 3, float64 | 815.0 | 290.0 | 2.81× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,500.0 | 1,600.0 | 2.81× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,100.0 | 1,100.0 | 2.82× faster |
| full like | 1,024 elements | 850.0 | 301.5 | 2.82× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 379.9 | 134.7 | 2.82× faster |
| Output reuse: left shift | 512 × 3, int64 | 790.0 | 280.0 | 2.82× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,600.0 | 4,100.0 | 2.83× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,550.0 | 900.0 | 2.83× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 7,100.0 | 2,500.0 | 2.84× faster |
| stack | 1,024 elements | 1,793.0 | 630.4 | 2.84× faster |
| Output reuse: stack | 8 × 3, float64 | 1,650.0 | 580.0 | 2.84× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,700.0 | 1,300.0 | 2.85× faster |
| 2D vector addition | pre-existing rows | 278.7 | 97.8 | 2.85× faster |
| eye | 2 × 2 | 785.5 | 275.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,050.0 | 2.86× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,300.0 | 4,300.0 | 2.86× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,360.0 | 820.0 | 2.88× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,100.0 | 4,200.0 | 2.88× faster |
| normalize | 1,024 elements | 1,845.4 | 640.0 | 2.88× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,750.0 | 1,300.0 | 2.88× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 900.0 | 2.89× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,600.0 | 900.0 | 2.89× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,600.0 | 900.0 | 2.89× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,600.0 | 900.0 | 2.89× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,200.0 | 1,800.0 | 2.89× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,200.0 | 1,800.0 | 2.89× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,700.0 | 3,700.0 | 2.89× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 16,500.0 | 5,700.0 | 2.89× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,900.0 | 1,000.0 | 2.90× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 1,000.0 | 2.90× faster |
| variable-count repeat | 512 elements, int64, reversed | 10,600.0 | 3,650.0 | 2.90× faster |
| fmin.different | 3 elements | 242.5 | 83.5 | 2.90× faster |
| 3D vector subtraction | pre-existing rows | 267.4 | 92.0 | 2.91× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,400.0 | 2,200.0 | 2.91× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,400.0 | 2,200.0 | 2.91× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,700.0 | 2,300.0 | 2.91× faster |
| 3D vector addition | pre-existing rows | 280.0 | 96.1 | 2.91× faster |
| sort | 3 elements, non-monotonic | 567.0 | 194.5 | 2.92× faster |
| flip | 1,024 elements | 347.0 | 119.0 | 2.92× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,200.0 | 2.92× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,500.0 | 1,200.0 | 2.92× faster |
| 2D vector subtraction | pre-existing rows | 272.6 | 93.4 | 2.92× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,800.0 | 1,300.0 | 2.92× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,050.0 | 700.0 | 2.93× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,050.0 | 700.0 | 2.93× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,050.0 | 700.0 | 2.93× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,050.0 | 700.0 | 2.93× faster |
| Output reuse: less | 8 × 3, float64 | 440.0 | 150.0 | 2.93× faster |
| count nonzero | 3 elements | 227.5 | 77.5 | 2.94× faster |
| Output reuse: clip | 8 × 3, float64 | 1,410.0 | 480.0 | 2.94× faster |
| Arguments: index range | 8 × 3, float64 | 1,440.0 | 490.0 | 2.94× faster |
| nanmax | 1,024 elements, finite/NaN | 1,798.0 | 611.5 | 2.94× faster |
| nanmin | 1,024 elements, finite/NaN | 1,812.5 | 614.5 | 2.95× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,700.0 | 4,300.0 | 2.95× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,700.0 | 4,300.0 | 2.95× faster |
| isneginf | 1,024 elements | 1,106.5 | 374.5 | 2.95× faster |
| flip | 3 elements | 349.5 | 118.0 | 2.96× faster |
| all | 1,024 elements | 1,412.2 | 474.5 | 2.98× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 7,150.0 | 2,400.0 | 2.98× faster |
| take | 1,024 elements | 1,365.0 | 456.0 | 2.99× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,950.0 | 650.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,500.0 | 2,500.0 | 3.00× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,000.0 | 4,000.0 | 3.00× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,900.0 | 2,300.0 | 3.00× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,900.0 | 2,300.0 | 3.00× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,900.0 | 2,300.0 | 3.00× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,200.0 | 400.0 | 3.00× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,700.0 | 900.0 | 3.00× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,400.0 | 800.0 | 3.00× faster |
| in-place floor divide | 1,024 elements | 1,800.0 | 600.0 | 3.00× faster |
| Output reuse: logical not | 512 × 3, float64 | 990.0 | 330.0 | 3.00× faster |
| arange | 1,024 elements | 654.0 | 217.6 | 3.01× faster |
| trace | 32 × 32 | 771.5 | 256.5 | 3.01× faster |
| Arguments: std correction | 512 × 3, float64 | 14,915.0 | 4,940.0 | 3.02× faster |
| integer power | 1,024 elements, int64 | 1,642.3 | 543.9 | 3.02× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,400.0 | 4,100.0 | 3.02× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,050.0 | 2,000.0 | 3.02× faster |
| int64 | scalar 1,024 | 213.5 | 70.5 | 3.03× faster |
| Array protocol: iter | 3 int64 elements | 446.5 | 146.8 | 3.04× faster |
| integer operator.power | 1,024 elements, int64 | 1,506.2 | 495.0 | 3.04× faster |
| int64 | scalar 3 | 213.0 | 70.0 | 3.04× faster |
| Output reuse: sum | 512 × 3, float64 | 5,210.0 | 1,710.0 | 3.05× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,200.0 | 1,050.0 | 3.05× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,105.0 | 690.0 | 3.05× faster |
| trace | 1 × 3 | 744.0 | 243.5 | 3.06× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,450.0 | 800.0 | 3.06× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,200.0 | 2,350.0 | 3.06× faster |
| intp | scalar 1,024 | 216.0 | 70.5 | 3.06× faster |
| intp | scalar 3 | 214.5 | 70.0 | 3.06× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,300.0 | 1,400.0 | 3.07× faster |
| Output reuse: right shift | 512 × 3, int64 | 830.0 | 270.0 | 3.07× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 650.0 | 3.08× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 650.0 | 3.08× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 650.0 | 3.08× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 650.0 | 3.08× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 650.0 | 3.08× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 650.0 | 3.08× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 650.0 | 3.08× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,700.0 | 5,100.0 | 3.08× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 13,550.0 | 4,400.0 | 3.08× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,250.0 | 4,950.0 | 3.08× faster |
| variable-count repeat | 512 elements, float64, reversed | 11,100.0 | 3,600.0 | 3.08× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,850.0 | 600.0 | 3.08× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,850.0 | 600.0 | 3.08× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,950.0 | 2,250.0 | 3.09× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,600.0 | 5,050.0 | 3.09× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,500.0 | 2,100.0 | 3.10× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,950.0 | 630.0 | 3.10× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,120.1 | 680.0 | 3.12× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,400.0 | 2,050.0 | 3.12× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,150.0 | 4,850.0 | 3.12× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,750.0 | 1,200.0 | 3.12× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 500.0 | 160.0 | 3.12× faster |
| Output reuse: right shift | 8 × 3, int64 | 500.0 | 160.0 | 3.12× faster |
| Array method: sum | 1,024 elements | 529.0 | 169.2 | 3.13× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 7,200.0 | 2,300.0 | 3.13× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,700.0 | 1,500.0 | 3.13× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,900.0 | 2,200.0 | 3.14× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,900.0 | 2,200.0 | 3.14× faster |
| Arguments: std ddof | 512 × 3, float64 | 15,030.1 | 4,790.0 | 3.14× faster |
| stack | 3 elements | 1,307.8 | 416.5 | 3.14× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,700.0 | 5,000.0 | 3.14× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,300.0 | 1,050.0 | 3.14× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,600.0 | 2,100.0 | 3.14× faster |
| array equal | 3 elements | 868.0 | 276.0 | 3.14× faster |
| random.randint | 1,024 elements | 8,791.0 | 2,790.0 | 3.15× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,250.0 | 2,300.0 | 3.15× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,100.0 | 1,300.0 | 3.15× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 16,100.0 | 5,100.0 | 3.16× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 16,100.0 | 5,100.0 | 3.16× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 950.0 | 3.16× faster |
| squeeze | 1 × 3 | 238.5 | 75.5 | 3.16× faster |
| Arguments: take clip | 8 × 3, float64 | 790.0 | 250.0 | 3.16× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,900.0 | 600.0 | 3.17× faster |
| Arguments: std dtype | 512 × 3, float64 | 14,925.0 | 4,710.1 | 3.17× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,300.0 | 2,300.0 | 3.17× faster |
| Arguments: interp period | 512 elements | 10,130.0 | 3,190.0 | 3.18× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 7,000.0 | 2,200.0 | 3.18× faster |
| fliplr | 3 elements | 278.5 | 87.5 | 3.18× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 510.0 | 160.0 | 3.19× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 510.0 | 160.0 | 3.19× faster |
| Output reuse: left shift | 8 × 3, int64 | 510.0 | 160.0 | 3.19× faster |
| frombuffer.offset | 1,024 elements | 419.5 | 131.5 | 3.19× faster |
| frombuffer.offset | 3 elements | 422.0 | 132.0 | 3.20× faster |
| positive | 1,024 elements | 603.2 | 188.6 | 3.20× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,200.0 | 1,000.0 | 3.20× faster |
| Output reuse: std | 512 × 3, float64 | 15,655.0 | 4,890.0 | 3.20× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 512.8 | 159.9 | 3.21× faster |
| fliplr | 1,024 elements | 281.5 | 87.5 | 3.22× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 14,800.0 | 4,600.0 | 3.22× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,400.0 | 2,300.0 | 3.22× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 900.0 | 3.22× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 900.0 | 3.22× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 900.0 | 3.22× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 900.0 | 3.22× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,450.0 | 2,000.0 | 3.23× faster |
| Array method: prod | 1,024 elements | 1,709.0 | 529.0 | 3.23× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,100.0 | 650.0 | 3.23× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,100.0 | 650.0 | 3.23× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,310.0 | 405.0 | 3.23× faster |
| count nonzero | 1,024 elements | 509.5 | 157.5 | 3.23× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,400.0 | 1,050.0 | 3.24× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,170.0 | 670.0 | 3.24× faster |
| matmul | 3 elements | 455.2 | 140.5 | 3.24× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,300.0 | 2,250.0 | 3.24× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,250.0 | 1,000.0 | 3.25× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,500.0 | 2,000.0 | 3.25× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,950.0 | 600.0 | 3.25× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,300.0 | 400.0 | 3.25× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,300.0 | 400.0 | 3.25× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,300.0 | 400.0 | 3.25× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 3,900.0 | 1,200.0 | 3.25× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,040.0 | 320.0 | 3.25× faster |
| integer mod | 1,024 elements, int64 | 1,622.9 | 498.2 | 3.26× faster |
| integer remainder | 1,024 elements, int64 | 1,725.2 | 529.6 | 3.26× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,500.0 | 2,300.0 | 3.26× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,250.0 | 690.0 | 3.26× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,409.1 | 431.2 | 3.27× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,600.0 | 1,100.0 | 3.27× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,800.0 | 550.0 | 3.27× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 526.4 | 160.5 | 3.28× faster |
| Arguments: take wrap | 8 × 3, float64 | 820.0 | 250.0 | 3.28× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,940.0 | 590.0 | 3.29× faster |
| ix  | 1,024 elements | 1,660.7 | 504.5 | 3.29× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 850.0 | 3.29× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 498.5 | 151.2 | 3.30× faster |
| random.rand | 3 elements | 437.0 | 132.5 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,600.0 | 2,000.0 | 3.30× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,300.0 | 1,300.0 | 3.31× faster |
| 2D vector addition | indexed row, tuple as right operand | 518.4 | 156.7 | 3.31× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,950.0 | 2,100.0 | 3.31× faster |
| integer pow | 1,024 elements, int64 | 2,076.7 | 624.6 | 3.32× faster |
| flatnonzero | 3 elements | 760.0 | 228.5 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,000.0 | 1,200.0 | 3.33× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,500.0 | 1,050.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 900.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,000.0 | 600.0 | 3.33× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,000.0 | 900.0 | 3.33× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,000.0 | 600.0 | 3.33× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 5,000.0 | 1,500.0 | 3.33× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 511.4 | 153.1 | 3.34× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,070.0 | 320.0 | 3.34× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,350.0 | 1,000.0 | 3.35× faster |
| Arguments: full like shape | 8 × 3, float64 | 840.0 | 250.0 | 3.36× faster |
| broadcast arrays | 1,024 elements | 919.5 | 273.5 | 3.36× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,700.0 | 1,100.0 | 3.36× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,700.0 | 1,100.0 | 3.36× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,400.0 | 1,900.0 | 3.37× faster |
| Output reuse: log10 | 512 × 3, float64 | 7,590.0 | 2,250.0 | 3.37× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 800.0 | 3.38× faster |
| Array method: any | 1,024 elements | 869.5 | 257.5 | 3.38× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,200.0 | 650.0 | 3.38× faster |
| broadcast arrays | 3 elements | 926.5 | 273.5 | 3.39× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,900.0 | 560.0 | 3.39× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,450.0 | 1,900.0 | 3.39× faster |
| diff | 1,024 elements | 1,654.0 | 487.0 | 3.40× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,175.0 | 640.0 | 3.40× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,400.0 | 1,000.0 | 3.40× faster |
| Array protocol: repr | 1,024 int64 elements | 18,411.5 | 5,411.0 | 3.40× faster |
| Array method: sum | 3 elements | 376.1 | 110.4 | 3.41× faster |
| cumprod | 1,024 elements | 4,459.7 | 1,309.0 | 3.41× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,750.0 | 1,100.0 | 3.41× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 990.0 | 290.0 | 3.41× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,050.0 | 600.0 | 3.42× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,050.0 | 600.0 | 3.42× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,915.0 | 560.0 | 3.42× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,500.0 | 1,900.0 | 3.42× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 860.0 | 250.0 | 3.44× faster |
| Arguments: ones like shape | 8 × 3, float64 | 860.0 | 250.0 | 3.44× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 521.9 | 151.6 | 3.44× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 900.0 | 3.44× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,100.0 | 900.0 | 3.44× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,100.0 | 900.0 | 3.44× faster |
| meshgrid | two 32-element vectors | 7,742.0 | 2,247.0 | 3.45× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,000.0 | 290.0 | 3.45× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,657.8 | 480.7 | 3.45× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,800.0 | 1,100.0 | 3.45× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 550.0 | 3.45× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 550.0 | 3.45× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,900.0 | 550.0 | 3.45× faster |
| 2D vector addition | indexed row, tuple as left operand | 525.6 | 151.7 | 3.46× faster |
| moveaxis | 1 × 3 | 2,049.0 | 591.0 | 3.47× faster |
| linspace: dtype=float64 | 512 samples | 3,470.0 | 1,000.0 | 3.47× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 537.0 | 154.5 | 3.48× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,000.0 | 1,150.0 | 3.48× faster |
| Output reuse: round | 512 × 3, float64 | 940.0 | 270.0 | 3.48× faster |
| argmax | 1,024 elements | 1,064.0 | 305.0 | 3.49× faster |
| moveaxis | 16 × 64 | 2,056.5 | 588.0 | 3.50× faster |
| identity | 32 × 32 | 1,378.0 | 394.0 | 3.50× faster |
| log10 | 1,024 elements | 5,264.0 | 1,504.5 | 3.50× faster |
| integer operator.matmul | 3 elements, int64 | 457.8 | 130.8 | 3.50× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,150.0 | 900.0 | 3.50× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,150.0 | 900.0 | 3.50× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,200.0 | 3.50× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,200.0 | 3.50× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,800.0 | 800.0 | 3.50× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,850.0 | 1,100.0 | 3.50× faster |
| mod | 1,024 elements | 5,115.2 | 1,456.3 | 3.51× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 420.8 | 119.8 | 3.51× faster |
| Arguments: searchsorted right | 8 elements | 740.0 | 210.0 | 3.52× faster |
| ix  | 3 elements | 1,729.9 | 490.5 | 3.53× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,000.0 | 850.0 | 3.53× faster |
| 3D vector addition | indexed row, tuple as left operand | 543.5 | 153.5 | 3.54× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 541.7 | 152.8 | 3.55× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,900.0 | 1,100.0 | 3.55× faster |
| Output reuse: argmin | 8 × 3, float64 | 780.0 | 220.0 | 3.55× faster |
| Output reuse: remainder | 512 × 3, float64 | 7,525.0 | 2,120.0 | 3.55× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,200.0 | 900.0 | 3.56× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 540.9 | 152.0 | 3.56× faster |
| linspace: dtype=int64 | 512 samples | 3,960.0 | 1,110.0 | 3.57× faster |
| integer divide | 3 elements, int64 | 532.4 | 149.1 | 3.57× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,500.0 | 700.0 | 3.57× faster |
| squared distance | 1,024 elements | 1,264.3 | 353.5 | 3.58× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 16,100.0 | 4,500.0 | 3.58× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,400.0 | 950.0 | 3.58× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,400.0 | 950.0 | 3.58× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 535.2 | 149.5 | 3.58× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,800.0 | 500.0 | 3.60× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 1,800.0 | 500.0 | 3.60× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 538.7 | 149.5 | 3.60× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 553.2 | 153.4 | 3.61× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 434.3 | 120.4 | 3.61× faster |
| ravel multi index | 3 elements | 618.5 | 171.0 | 3.62× faster |
| 2D vector subtraction | existing row, tuple as left operand | 434.7 | 120.1 | 3.62× faster |
| diff | 3 elements | 1,442.0 | 398.0 | 3.62× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,900.0 | 800.0 | 3.62× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 800.0 | 3.62× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,140.0 | 590.0 | 3.63× faster |
| Output reuse: argmax | 8 × 3, float64 | 780.0 | 215.0 | 3.63× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 4,000.0 | 1,100.0 | 3.64× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,000.0 | 1,100.0 | 3.64× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,640.0 | 1,550.0 | 3.64× faster |
| vecdot | 3 elements | 404.5 | 111.0 | 3.64× faster |
| ones like | 1,024 elements | 1,034.5 | 283.5 | 3.65× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,650.0 | 1,000.0 | 3.65× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,720.0 | 470.0 | 3.66× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 560.3 | 152.9 | 3.66× faster |
| 3D vector addition | indexed row, tuple as right operand | 558.5 | 152.4 | 3.66× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,200.0 | 600.0 | 3.67× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,200.0 | 600.0 | 3.67× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,200.0 | 600.0 | 3.67× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,200.0 | 600.0 | 3.67× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,200.0 | 600.0 | 3.67× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,200.0 | 600.0 | 3.67× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 900.0 | 3.67× faster |
| linspace: retstep=True | 512 samples | 3,045.0 | 830.0 | 3.67× faster |
| remainder | 1,024 elements | 5,054.8 | 1,377.7 | 3.67× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,285.1 | 350.0 | 3.67× faster |
| Output reuse: mean | 512 × 3, float64 | 6,290.0 | 1,710.0 | 3.68× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,210.0 | 600.0 | 3.68× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,950.0 | 800.0 | 3.69× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,850.0 | 500.0 | 3.70× faster |
| radians | 1,024 elements | 1,184.3 | 319.3 | 3.71× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,750.1 | 1,280.0 | 3.71× faster |
| deg2rad | 1,024 elements | 1,197.1 | 322.5 | 3.71× faster |
| Arguments: searchsorted right | 512 elements | 780.0 | 210.0 | 3.71× faster |
| where | 3 elements | 517.9 | 139.2 | 3.72× faster |
| Arguments: fromiter count | 512 Python integers | 7,300.1 | 1,960.0 | 3.72× faster |
| 3D vector addition | existing row, tuple as left operand | 451.5 | 121.2 | 3.73× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 4,100.0 | 1,100.0 | 3.73× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,100.0 | 1,100.0 | 3.73× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,100.0 | 3.73× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,100.0 | 3.73× faster |
| Output reuse: hypot | 512 × 3, float64 | 5,260.0 | 1,410.0 | 3.73× faster |
| linspace: dtype=bool | 512 samples | 3,600.0 | 965.0 | 3.73× faster |
| fromiter | 1,024 elements | 13,469.5 | 3,609.0 | 3.73× faster |
| integer true divide | 3 elements, int64 | 528.2 | 141.5 | 3.73× faster |
| 2D vector addition | existing row, tuple as left operand | 433.7 | 115.8 | 3.75× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,000.0 | 800.0 | 3.75× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,250.0 | 600.0 | 3.75× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,000.0 | 800.0 | 3.75× faster |
| hstack | 1,024 elements | 1,352.1 | 360.0 | 3.76× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 457.2 | 121.6 | 3.76× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,900.0 | 1,300.0 | 3.77× faster |
| identity | 2 × 2 | 1,118.0 | 296.5 | 3.77× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,400.0 | 900.0 | 3.78× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,700.0 | 450.0 | 3.78× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 437.3 | 115.7 | 3.78× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,800.0 | 1,000.0 | 3.80× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,800.0 | 1,000.0 | 3.80× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,050.0 | 800.0 | 3.81× faster |
| broadcast shapes | 3 elements | 904.0 | 237.0 | 3.81× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 4,200.0 | 1,100.0 | 3.82× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 459.6 | 120.3 | 3.82× faster |
| rad2deg | 1,024 elements | 1,195.2 | 312.7 | 3.82× faster |
| broadcast shapes | 1,024 elements | 906.0 | 237.0 | 3.82× faster |
| 2D vector addition | existing row, tuple as right operand | 439.3 | 114.9 | 3.82× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,450.0 | 900.0 | 3.83× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 600.0 | 3.83× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,300.0 | 600.0 | 3.83× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 600.0 | 3.83× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,300.0 | 600.0 | 3.83× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,300.0 | 600.0 | 3.83× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 600.0 | 3.83× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,380.0 | 360.0 | 3.83× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,000.0 | 1,300.0 | 3.85× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,000.0 | 1,300.0 | 3.85× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 700.0 | 3.86× faster |
| integer operator.true divide | 3 elements, int64 | 567.3 | 147.0 | 3.86× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,390.0 | 360.0 | 3.86× faster |
| rollaxis | 16 × 64 | 504.0 | 130.5 | 3.86× faster |
| rollaxis | 1 × 3 | 510.5 | 132.0 | 3.87× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,100.0 | 800.0 | 3.88× faster |
| Arguments: clip bounds | 512 × 3, float64 | 1,920.0 | 495.0 | 3.88× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 454.4 | 117.0 | 3.88× faster |
| 3D vector addition | existing row, tuple as right operand | 446.8 | 115.0 | 3.89× faster |
| 3D vector subtraction | existing row, tuple as right operand | 458.5 | 118.0 | 3.89× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,500.0 | 900.0 | 3.89× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,500.0 | 900.0 | 3.89× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,220.0 | 570.0 | 3.89× faster |
| degrees | 1,024 elements | 1,194.1 | 306.2 | 3.90× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,900.0 | 1,000.0 | 3.90× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,950.0 | 500.0 | 3.90× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 11,700.0 | 3,000.0 | 3.90× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,900.0 | 1,000.0 | 3.90× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,760.0 | 450.0 | 3.91× faster |
| where | 1,024 elements | 1,102.9 | 281.9 | 3.91× faster |
| take | 3 elements | 701.0 | 179.0 | 3.92× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,700.0 | 1,200.0 | 3.92× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,900.0 | 1,250.0 | 3.92× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,100.0 | 1,300.0 | 3.92× faster |
| isposinf | 1,024 elements | 1,367.5 | 348.5 | 3.92× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 441.1 | 112.1 | 3.93× faster |
| Output reuse: nanmax | 512 × 3, float64 | 9,095.1 | 2,310.0 | 3.94× faster |
| 2D vector subtraction | existing row, tuple as right operand | 454.0 | 115.3 | 3.94× faster |
| ptp | 1,024 elements | 1,555.5 | 395.0 | 3.94× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 441.6 | 112.1 | 3.94× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,980.0 | 1,010.0 | 3.94× faster |
| Output reuse: cumprod | 512 × 3, float64 | 5,005.0 | 1,270.0 | 3.94× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 810.0 | 205.0 | 3.95× faster |
| integer true divide | 1,024 elements, int64 | 1,233.7 | 310.3 | 3.98× faster |
| matmul | 1,024 elements | 888.8 | 223.5 | 3.98× faster |
| linalg.norm | 1,024 elements | 1,260.0 | 315.4 | 3.99× faster |
| Arguments: var ddof | 512 × 3, float64 | 14,365.1 | 3,595.0 | 4.00× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,600.0 | 900.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,400.0 | 600.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 4,400.0 | 1,100.0 | 4.00× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,400.0 | 1,100.0 | 4.00× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,000.0 | 500.0 | 4.00× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,000.0 | 500.0 | 4.00× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,400.0 | 850.0 | 4.00× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 5,200.0 | 1,300.0 | 4.00× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 5,200.0 | 1,300.0 | 4.00× faster |
| Arguments: var dtype | 512 × 3, float64 | 14,590.0 | 3,645.0 | 4.00× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,085.1 | 1,270.0 | 4.00× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,080.0 | 1,260.0 | 4.03× faster |
| 3D vector subtraction | existing row, tuple as left operand | 471.1 | 116.3 | 4.05× faster |
| expand dims | 1,024 elements | 1,175.5 | 290.0 | 4.05× faster |
| Output reuse: var | 512 × 3, float64 | 14,495.0 | 3,570.0 | 4.06× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 610.0 | 150.0 | 4.07× faster |
| Output reuse: radians | 512 × 3, float64 | 1,790.0 | 440.0 | 4.07× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,300.0 | 1,300.0 | 4.08× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,590.0 | 390.0 | 4.08× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,300.0 | 1,300.0 | 4.08× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,300.0 | 1,300.0 | 4.08× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,300.0 | 1,300.0 | 4.08× faster |
| Array method: all | 3 elements | 622.9 | 152.4 | 4.09× faster |
| repeat | 1,024 elements | 1,862.5 | 455.5 | 4.09× faster |
| expand dims | 3 elements | 1,188.0 | 290.5 | 4.09× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,720.0 | 420.0 | 4.10× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,375.0 | 1,800.0 | 4.10× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,700.0 | 900.0 | 4.11× faster |
| full like | 3 elements | 605.0 | 147.0 | 4.12× faster |
| full | 3 elements | 485.5 | 117.5 | 4.13× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,945.0 | 470.0 | 4.14× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,500.0 | 600.0 | 4.17× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,000.0 | 1,200.0 | 4.17× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,500.0 | 600.0 | 4.17× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,600.0 | 1,100.0 | 4.18× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,600.0 | 1,100.0 | 4.18× faster |
| Arguments: var correction | 512 × 3, float64 | 14,430.1 | 3,450.0 | 4.18× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,980.0 | 950.0 | 4.19× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,100.0 | 500.0 | 4.20× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,100.0 | 500.0 | 4.20× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,100.0 | 500.0 | 4.20× faster |
| broadcast to | 3 elements | 1,618.5 | 384.5 | 4.21× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 9,700.0 | 2,300.0 | 4.22× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,800.0 | 900.0 | 4.22× faster |
| broadcast to | 1,024 elements | 1,614.0 | 381.5 | 4.23× faster |
| zeros like: dtype=bool | 8 elements | 805.0 | 190.0 | 4.24× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,840.0 | 670.0 | 4.24× faster |
| array split | 1,024 elements | 4,380.5 | 1,031.5 | 4.25× faster |
| integer divide | 1,024 elements, int64 | 1,278.4 | 301.0 | 4.25× faster |
| Array protocol: iter | 1,024 int64 elements | 22,661.0 | 5,332.4 | 4.25× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,100.0 | 1,200.0 | 4.25× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 11,900.0 | 2,800.0 | 4.25× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,490.0 | 350.0 | 4.26× faster |
| Array protocol: reversed | 1,024 int64 elements | 21,558.0 | 5,058.5 | 4.26× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,790.0 | 420.0 | 4.26× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,700.0 | 1,100.0 | 4.27× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 3,000.0 | 700.0 | 4.29× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,345.5 | 312.8 | 4.30× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,620.1 | 840.0 | 4.31× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 12,100.0 | 2,800.0 | 4.32× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,900.0 | 900.0 | 4.33× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,900.0 | 900.0 | 4.33× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,600.0 | 600.0 | 4.33× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,900.0 | 900.0 | 4.33× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,900.0 | 900.0 | 4.33× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,900.0 | 900.0 | 4.33× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,900.0 | 900.0 | 4.33× faster |
| unique: return index | 512 elements | 8,560.0 | 1,970.0 | 4.35× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 10,000.0 | 2,300.0 | 4.35× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,800.0 | 1,100.0 | 4.36× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,790.0 | 410.0 | 4.37× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 29,425.0 | 6,715.0 | 4.38× faster |
| repeat | 3 elements | 644.5 | 147.0 | 4.38× faster |
| array split | 3 elements | 3,755.0 | 856.0 | 4.39× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 12,300.0 | 2,800.0 | 4.39× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,200.0 | 500.0 | 4.40× faster |
| in-place mod | 1,024 elements | 2,200.0 | 500.0 | 4.40× faster |
| cumsum | 1,024 elements | 4,466.5 | 1,013.5 | 4.41× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 26,385.0 | 5,965.0 | 4.42× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| split | 1,024 elements | 4,906.5 | 1,107.5 | 4.43× faster |
| clip | 1,024 elements | 1,613.7 | 363.8 | 4.44× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,530.0 | 570.1 | 4.44× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,000.0 | 900.0 | 4.44× faster |
| hypot | 1,024 elements | 4,297.8 | 967.0 | 4.44× faster |
| Output reuse: stack | 512 × 3, float64 | 4,720.0 | 1,060.0 | 4.45× faster |
| Output reuse: amax | 512 × 3, float64 | 8,960.0 | 2,010.0 | 4.46× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 29,940.0 | 6,710.0 | 4.46× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,250.0 | 280.0 | 4.46× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,800.0 | 850.0 | 4.47× faster |
| meshgrid | two 3-element vectors | 7,198.5 | 1,609.5 | 4.47× faster |
| zeros like: dtype=bool | 512 elements | 850.0 | 190.0 | 4.47× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,485.0 | 1,000.0 | 4.49× faster |
| interp.unordered | 3 elements | 543.0 | 121.0 | 4.49× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 800.0 | 4.50× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,600.0 | 800.0 | 4.50× faster |
| linspace: endpoint=False | 512 samples | 2,895.0 | 640.0 | 4.52× faster |
| vecdot | 1,024 elements | 846.5 | 186.0 | 4.55× faster |
| 2D vector cross product | pre-existing rows | 333.1 | 73.1 | 4.56× faster |
| round | 1,024 elements | 848.5 | 186.0 | 4.56× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,420.0 | 530.0 | 4.57× faster |
| split | 3 elements | 4,401.5 | 960.5 | 4.58× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,900.0 | 850.0 | 4.59× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 27,780.0 | 6,010.0 | 4.62× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,700.0 | 800.0 | 4.62× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,700.0 | 800.0 | 4.62× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 3,700.0 | 800.0 | 4.62× faster |
| interp | 3 elements | 546.5 | 118.0 | 4.63× faster |
| around | 1,024 elements | 925.0 | 198.5 | 4.66× faster |
| operator.matmul | 3 elements | 442.5 | 94.5 | 4.68× faster |
| Output reuse: prod | 512 × 3, float64 | 4,520.0 | 960.0 | 4.71× faster |
| argwhere | 1,024 elements | 3,476.6 | 736.0 | 4.72× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,800.0 | 800.0 | 4.75× faster |
| zeros like: dtype=int | 8 elements | 810.0 | 170.0 | 4.76× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,400.0 | 500.0 | 4.80× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 11,050.0 | 2,300.0 | 4.80× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,780.0 | 370.0 | 4.81× faster |
| zeros like: dtype=float | 8 elements | 820.0 | 170.0 | 4.82× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,270.0 | 470.0 | 4.83× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,585.0 | 535.0 | 4.83× faster |
| unique with inverse indices | 512 elements, int64, reversed | 11,600.0 | 2,400.0 | 4.83× faster |
| Output reuse: logical and | 512 × 3, float64 | 1,840.0 | 380.0 | 4.84× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,750.0 | 980.0 | 4.85× faster |
| zeros like: dtype=float | 512 elements | 970.0 | 200.0 | 4.85× faster |
| amin | 1,024 elements | 1,043.4 | 214.6 | 4.86× faster |
| Output reuse: take | 512 × 3, float64 | 2,045.0 | 420.0 | 4.87× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,900.0 | 800.0 | 4.88× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,900.0 | 800.0 | 4.88× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,440.0 | 500.0 | 4.88× faster |
| distance | 1,024 elements | 1,811.3 | 370.4 | 4.89× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 9,300.0 | 1,900.0 | 4.89× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,995.0 | 610.0 | 4.91× faster |
| dot | 3 elements | 361.7 | 73.6 | 4.91× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,900.0 | 1,200.0 | 4.92× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,400.0 | 1,300.0 | 4.92× faster |
| prod | 1,024 elements | 2,202.5 | 443.5 | 4.97× faster |
| interp | 1,024 elements | 3,454.0 | 695.0 | 4.97× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,770.0 | 355.0 | 4.99× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,500.0 | 900.0 | 5.00× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,500.0 | 900.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 500.0 | 5.00× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 9,500.0 | 1,900.0 | 5.00× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,500.0 | 500.0 | 5.00× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,080.0 | 215.0 | 5.02× faster |
| inner | 1,024 elements | 887.5 | 176.5 | 5.03× faster |
| operator.matmul | 1,024 elements | 874.0 | 173.5 | 5.04× faster |
| zeros like: dtype=int | 512 elements | 1,010.0 | 200.0 | 5.05× faster |
| dot | 1,024 elements | 840.3 | 165.7 | 5.07× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,100.0 | 1,200.0 | 5.08× faster |
| inner | 3 elements | 453.5 | 89.0 | 5.10× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,705.0 | 920.0 | 5.11× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,560.0 | 500.0 | 5.12× faster |
| 3D vector dot product | pre-existing rows | 376.4 | 73.5 | 5.12× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,280.0 | 640.0 | 5.12× faster |
| Array method: mean | 1,024 elements | 1,615.5 | 315.0 | 5.13× faster |
| amax | 1,024 elements | 1,054.8 | 205.5 | 5.13× faster |
| bincount | 1,024 elements | 1,248.0 | 242.5 | 5.15× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 9,800.0 | 1,900.0 | 5.16× faster |
| 2D vector dot product | pre-existing rows | 378.8 | 73.0 | 5.19× faster |
| array | 1,024 elements | 19,429.1 | 3,741.0 | 5.19× faster |
| Output reuse: round | 8 × 3, float64 | 780.0 | 150.0 | 5.20× faster |
| nonzero | 1,024 elements | 2,327.0 | 442.0 | 5.26× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,690.0 | 320.0 | 5.28× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,700.0 | 700.0 | 5.29× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,800.0 | 2,400.0 | 5.33× faster |
| squared length | 1,024 elements | 826.6 | 154.9 | 5.34× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,230.0 | 230.0 | 5.35× faster |
| flatnonzero | 1,024 elements | 2,700.0 | 501.0 | 5.39× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 500.0 | 5.40× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,700.0 | 500.0 | 5.40× faster |
| hstack | 3 elements | 949.2 | 175.3 | 5.41× faster |
| Output reuse: sum | 8 × 3, float64 | 1,300.0 | 240.0 | 5.42× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,630.0 | 670.0 | 5.42× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,800.0 | 700.0 | 5.43× faster |
| determinant | 32 × 32 | 6,376.4 | 1,171.1 | 5.44× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,525.0 | 280.0 | 5.45× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,310.0 | 240.0 | 5.46× faster |
| 3D vector squared length | pre-existing rows | 395.7 | 72.0 | 5.50× faster |
| linalg.det | 32 × 32 | 6,551.4 | 1,181.6 | 5.54× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 12,200.0 | 2,200.0 | 5.55× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,000.0 | 180.0 | 5.56× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,500.1 | 1,710.0 | 5.56× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 500.0 | 5.60× faster |
| Array method: mean | 3 elements | 1,462.5 | 259.0 | 5.65× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,845.0 | 500.0 | 5.69× faster |
| Array protocol: contains | 1,024 int64 elements | 1,180.2 | 206.7 | 5.71× faster |
| Output reuse: prod | 8 × 3, float64 | 1,260.0 | 220.0 | 5.73× faster |
| diagflat | 32 elements | 2,597.5 | 453.0 | 5.73× faster |
| 2D vector squared length | pre-existing rows | 394.5 | 68.8 | 5.73× faster |
| Output reuse: logical xor | 8 × 3, float64 | 980.0 | 170.0 | 5.76× faster |
| argmin | 1,024 elements | 1,060.0 | 183.5 | 5.78× faster |
| isclose | 1,024 elements | 10,201.0 | 1,764.5 | 5.78× faster |
| unique: return index, return counts, return inverse | 512 elements | 16,925.0 | 2,920.0 | 5.80× faster |
| ones | 3 elements | 549.6 | 94.4 | 5.82× faster |
| Output reuse: logical or | 8 × 3, float64 | 995.0 | 170.0 | 5.85× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,055.0 | 180.0 | 5.86× faster |
| Output reuse: amax | 8 × 3, float64 | 1,380.0 | 235.0 | 5.87× faster |
| Output reuse: nansum | 512 × 3, float64 | 7,410.0 | 1,260.0 | 5.88× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 10,000.0 | 1,700.0 | 5.88× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 3,000.0 | 510.0 | 5.88× faster |
| squared length | 3 elements | 411.8 | 69.7 | 5.91× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 10,900.0 | 1,840.0 | 5.92× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,900.1 | 320.0 | 5.94× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 10,580.0 | 1,770.0 | 5.98× faster |
| ravel multi index | 1,024 elements | 3,853.5 | 644.0 | 5.98× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 10,130.0 | 1,690.0 | 5.99× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,300.0 | 550.0 | 6.00× faster |
| around | 3 elements | 734.0 | 122.0 | 6.02× faster |
| Arguments: unique options | 512 elements | 17,390.1 | 2,885.0 | 6.03× faster |
| Output reuse: take | 8 × 3, float64 | 1,090.0 | 180.0 | 6.06× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,850.0 | 470.0 | 6.06× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,700.0 | 280.0 | 6.07× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 3,040.0 | 500.0 | 6.08× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,680.0 | 440.0 | 6.09× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,040.0 | 170.0 | 6.12× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 1,800.0 | 6.17× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 12,400.0 | 2,000.0 | 6.20× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 12,100.0 | 1,950.0 | 6.21× faster |
| Arguments: sort descending | 512 × 3, float64 | 6,920.0 | 1,115.0 | 6.21× faster |
| zeros like | 1,024 elements | 931.5 | 148.5 | 6.27× faster |
| Output reuse: any | 8 × 3, float64 | 1,320.0 | 210.0 | 6.29× faster |
| unique: return index | 8 elements | 2,770.0 | 440.0 | 6.30× faster |
| Output reuse: amin | 8 × 3, float64 | 1,385.0 | 220.0 | 6.30× faster |
| Output reuse: amin | 512 × 3, float64 | 8,955.0 | 1,420.0 | 6.31× faster |
| Output reuse: all | 8 × 3, float64 | 1,325.0 | 210.0 | 6.31× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 12,000.0 | 1,900.0 | 6.32× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,800.0 | 600.0 | 6.33× faster |
| argmax | 3 elements | 767.0 | 121.0 | 6.34× faster |
| mean | 1,024 elements | 1,892.5 | 296.0 | 6.39× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,800.0 | 2,000.0 | 6.40× faster |
| argmin | 3 elements | 780.0 | 121.5 | 6.42× faster |
| linspace: dtype=int64 | 8 samples | 3,285.0 | 510.0 | 6.44× faster |
| outer | 3 elements | 1,093.0 | 169.0 | 6.47× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,900.0 | 600.0 | 6.50× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,900.0 | 600.0 | 6.50× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,900.0 | 600.0 | 6.50× faster |
| Output reuse: isneginf | 8 × 3, float64 | 910.0 | 140.0 | 6.50× faster |
| diagflat | 3 elements | 2,273.0 | 349.0 | 6.51× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,270.0 | 1,115.1 | 6.52× faster |
| sum | 1,024 elements | 1,142.6 | 175.1 | 6.53× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,200.0 | 1,100.0 | 6.55× faster |
| linspace: dtype=float64 | 8 samples | 2,895.0 | 440.0 | 6.58× faster |
| linspace | 1,024 elements | 3,304.7 | 500.8 | 6.60× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 15,585.0 | 2,360.0 | 6.60× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 11,900.0 | 1,800.0 | 6.61× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,490.0 | 830.0 | 6.61× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,000.0 | 600.0 | 6.67× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,000.0 | 600.0 | 6.67× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,400.0 | 210.0 | 6.67× faster |
| random.uniform | 3 elements | 1,178.5 | 176.5 | 6.68× faster |
| ones like | 3 elements | 790.0 | 118.0 | 6.69× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 28,660.0 | 4,280.0 | 6.70× faster |
| searchsorted | 3 elements | 653.5 | 97.5 | 6.70× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,050.0 | 600.0 | 6.75× faster |
| argsort | 3 elements, non-monotonic | 897.0 | 132.5 | 6.77× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,510.0 | 4,050.0 | 6.79× faster |
| linspace: retstep=True | 8 samples | 2,650.0 | 390.0 | 6.79× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,800.0 | 1,000.0 | 6.80× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 7,500.0 | 1,100.0 | 6.82× faster |
| tile | 1,024 elements | 2,222.5 | 325.5 | 6.83× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 5,500.0 | 800.0 | 6.88× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 11,700.0 | 1,700.0 | 6.88× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,900.0 | 1,000.0 | 6.90× faster |
| linspace: dtype=bool | 8 samples | 3,120.0 | 450.0 | 6.93× faster |
| allclose | 1,024 elements | 11,419.0 | 1,645.5 | 6.94× faster |
| ptp | 3 elements | 1,396.0 | 200.0 | 6.98× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 5,600.0 | 800.0 | 7.00× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,050.0 | 150.0 | 7.00× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,270.0 | 180.0 | 7.06× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,270.0 | 180.0 | 7.06× faster |
| Arguments: argsort descending | 512 × 3, float64 | 7,870.0 | 1,115.0 | 7.06× faster |
| round | 3 elements | 701.1 | 99.0 | 7.08× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 12,050.0 | 1,700.0 | 7.09× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 7,100.0 | 1,000.0 | 7.10× faster |
| unique with inverse indices | 512 elements, float64, reversed | 12,200.0 | 1,700.0 | 7.18× faster |
| linspace: endpoint=False | 8 samples | 2,440.0 | 340.0 | 7.18× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,200.0 | 1,000.0 | 7.20× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,200.0 | 1,000.0 | 7.20× faster |
| Arguments: prod dtype | 512 × 3, float64 | 6,710.0 | 930.0 | 7.22× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,770.0 | 245.0 | 7.22× faster |
| Arguments: interp period | 8 elements | 5,780.0 | 800.0 | 7.22× faster |
| zeros like | 3 elements | 695.6 | 96.1 | 7.24× faster |
| any | 3 elements | 1,209.5 | 164.0 | 7.38× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,480.0 | 470.0 | 7.40× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,660.0 | 3,460.0 | 7.42× faster |
| interp.unordered | 1,024 elements | 44,689.6 | 5,994.0 | 7.46× faster |
| cumsum | 3 elements | 1,019.0 | 136.5 | 7.47× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 6,000.0 | 800.0 | 7.50× faster |
| isneginf | 3 elements | 837.0 | 111.0 | 7.54× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,850.0 | 900.0 | 7.61× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,760.0 | 230.0 | 7.65× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,900.0 | 900.0 | 7.67× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,435.0 | 3,430.0 | 7.71× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,200.0 | 800.0 | 7.75× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,200.0 | 800.0 | 7.75× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,055.0 | 3,490.0 | 7.75× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 26,475.0 | 3,410.0 | 7.76× faster |
| nansum | 1,024 elements, finite/NaN | 4,337.0 | 557.5 | 7.78× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 6,250.0 | 800.0 | 7.81× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 27,055.0 | 3,450.0 | 7.84× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,420.0 | 180.0 | 7.89× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,900.0 | 1,000.0 | 7.90× faster |
| indices | 2 × 2 | 1,678.5 | 210.5 | 7.97× faster |
| amax | 3 elements | 914.8 | 114.7 | 7.98× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,000.0 | 500.0 | 8.00× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 29,175.0 | 3,630.0 | 8.04× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,300.0 | 900.0 | 8.11× faster |
| 3D vector squared distance | pre-existing rows | 619.8 | 76.3 | 8.12× faster |
| prod | 3 elements | 1,010.0 | 123.5 | 8.18× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 13,360.0 | 1,620.0 | 8.25× faster |
| cumprod | 3 elements | 966.7 | 117.2 | 8.25× faster |
| any | 1,024 elements | 1,345.5 | 162.5 | 8.28× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,830.0 | 220.0 | 8.32× faster |
| 2D vector squared distance | pre-existing rows | 640.0 | 76.4 | 8.38× faster |
| interp.periodic | 3 elements | 5,970.0 | 703.5 | 8.49× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,850.0 | 800.0 | 8.56× faster |
| var | 1,024 elements | 5,571.0 | 649.5 | 8.58× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,300.0 | 850.0 | 8.59× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,900.0 | 800.0 | 8.62× faster |
| sum | 3 elements | 962.0 | 111.2 | 8.65× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,400.0 | 850.0 | 8.71× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,920.0 | 220.0 | 8.73× faster |
| squared distance | 3 elements | 634.1 | 72.5 | 8.75× faster |
| amin | 3 elements | 963.1 | 108.5 | 8.88× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,880.0 | 210.0 | 8.95× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,300.0 | 700.0 | 9.00× faster |
| 3D vector length (norm) | pre-existing rows | 754.3 | 83.7 | 9.01× faster |
| 2D vector length (norm) | pre-existing rows | 760.6 | 83.8 | 9.08× faster |
| roll | 1,024 elements | 4,487.5 | 493.0 | 9.10× faster |
| cross | 1,024 × 3 | 16,379.6 | 1,797.0 | 9.11× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,300.0 | 800.0 | 9.12× faster |
| std | 1,024 elements | 6,043.5 | 661.5 | 9.14× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,400.0 | 700.0 | 9.14× faster |
| isposinf | 3 elements | 1,018.5 | 110.5 | 9.22× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,660.0 | 180.0 | 9.22× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,375.0 | 255.0 | 9.31× faster |
| clip | 3 elements | 1,341.6 | 143.7 | 9.34× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,350.0 | 250.0 | 9.40× faster |
| linalg.norm | 3 elements | 753.8 | 79.3 | 9.51× faster |
| fabs | 1,024 elements | 2,126.0 | 219.0 | 9.71× faster |
| Output reuse: logical or | 512 × 3, float64 | 1,950.0 | 200.0 | 9.75× faster |
| Output reuse: mean | 8 × 3, float64 | 2,350.0 | 240.0 | 9.79× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,400.0 | 650.0 | 9.85× faster |
| sin | 1,024 elements | 4,147.5 | 417.0 | 9.95× faster |
| Output reuse: any | 512 × 3, float64 | 5,180.0 | 520.0 | 9.96× faster |
| 2D vector distance | pre-existing rows | 1,077.0 | 108.0 | 9.97× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 8,440.0 | 840.0 | 10.05× faster |
| distance | 3 elements | 1,091.4 | 108.4 | 10.07× faster |
| cos | 1,024 elements | 4,277.2 | 422.2 | 10.13× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,100.0 | 600.0 | 10.17× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 6,200.0 | 600.0 | 10.33× faster |
| unique with inverse indices | 8 elements, int64, reversed | 6,200.0 | 600.0 | 10.33× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 19,641.6 | 1,889.0 | 10.40× faster |
| all | 3 elements | 1,193.8 | 114.7 | 10.41× faster |
| 3D vector distance | pre-existing rows | 1,090.5 | 103.5 | 10.54× faster |
| tan | 1,024 elements | 4,456.5 | 422.0 | 10.56× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 7,400.0 | 700.0 | 10.57× faster |
| nansum | 3 elements, finite/NaN | 2,339.0 | 214.5 | 10.90× faster |
| determinant | 3 × 3 | 1,484.5 | 135.0 | 11.00× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,990.0 | 180.0 | 11.06× faster |
| mean | 3 elements | 1,702.5 | 153.5 | 11.09× faster |
| unique with inverse indices | 8 elements, float64, reversed | 6,700.0 | 600.0 | 11.17× faster |
| sort | 1,024 elements, non-monotonic, repeated | 18,744.1 | 1,674.0 | 11.20× faster |
| linspace: array endpoints, axis=1 | 512 samples | 12,190.0 | 1,080.0 | 11.29× faster |
| Output reuse: var | 8 × 3, float64 | 5,235.0 | 460.0 | 11.38× faster |
| linalg.det | 3 × 3 | 1,484.6 | 129.3 | 11.48× faster |
| Output reuse: std | 8 × 3, float64 | 5,510.0 | 470.0 | 11.72× faster |
| linspace | 3 elements | 2,463.8 | 209.4 | 11.77× faster |
| random.randint | 3 elements | 2,752.0 | 230.0 | 11.97× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,245.1 | 270.0 | 12.02× faster |
| unique: return counts | 8 elements | 5,045.0 | 410.0 | 12.30× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,780.0 | 225.0 | 12.36× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 27,470.0 | 2,210.0 | 12.43× faster |
| normalize | 3 elements | 1,147.0 | 91.3 | 12.56× faster |
| 2D vector normalization | pre-existing rows | 1,199.6 | 94.6 | 12.68× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 27,820.0 | 2,185.0 | 12.73× faster |
| 3D vector normalization | pre-existing rows | 1,182.0 | 92.6 | 12.76× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 28,110.0 | 2,160.0 | 13.01× faster |
| Arguments: unique equal nan | 8 elements | 4,970.1 | 380.0 | 13.08× faster |
| mean method: out | 512 × 4 × 3, float64 | 28,890.0 | 2,200.0 | 13.13× faster |
| Output reuse: all | 512 × 3, float64 | 6,265.1 | 470.0 | 13.33× faster |
| roll | 3 elements | 4,251.0 | 318.0 | 13.37× faster |
| mean function: out | 512 × 4 × 3, float64 | 29,300.0 | 2,170.0 | 13.50× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 28,925.0 | 2,130.0 | 13.58× faster |
| linspace: array endpoints, axis=1 | 8 samples | 7,820.0 | 570.0 | 13.72× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,635.0 | 550.0 | 13.88× faster |
| tile | 3 elements | 1,988.5 | 142.0 | 14.00× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 31,965.0 | 2,280.0 | 14.02× faster |
| argwhere | 3 elements | 1,639.4 | 116.2 | 14.11× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,440.0 | 380.0 | 14.32× faster |
| unique: return index, return counts, return inverse | 8 elements | 8,810.0 | 610.0 | 14.44× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 32,605.0 | 2,240.0 | 14.56× faster |
| Arguments: var correction | 8 × 3, float64 | 5,380.0 | 360.0 | 14.94× faster |
| Arguments: unique options | 8 elements | 8,850.0 | 585.0 | 15.13× faster |
| nanmax | 3 elements, finite/NaN | 1,659.0 | 108.0 | 15.36× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,720.0 | 370.0 | 15.46× faster |
| nanmin | 3 elements, finite/NaN | 1,671.5 | 105.0 | 15.92× faster |
| sum function: out | 512 × 4 × 3, float64 | 26,380.0 | 1,640.0 | 16.09× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,640.0 | 350.0 | 16.11× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 25,815.0 | 1,600.0 | 16.13× faster |
| sum method: out | 512 × 4 × 3, float64 | 27,090.0 | 1,670.0 | 16.22× faster |
| Arguments: std correction | 8 × 3, float64 | 5,680.0 | 350.0 | 16.23× faster |
| Array protocol: contains | 3 int64 elements | 1,052.7 | 64.7 | 16.27× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,340.0 | 325.0 | 16.43× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 26,470.0 | 1,570.0 | 16.86× faster |
| unique | 1,024 elements | 8,273.6 | 473.0 | 17.49× faster |
| Output reuse: ptp | 512 × 3, float64 | 16,260.0 | 810.0 | 20.07× faster |
| unique | 3 elements | 4,700.0 | 232.7 | 20.20× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 19,605.1 | 670.0 | 29.26× faster |
| unique: axis=0, return counts | 512 × 2 | 136,875.0 | 4,540.0 | 30.15× faster |
| unique: axis=0, return index | 8 × 2 | 16,020.0 | 515.0 | 31.11× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 23,045.0 | 730.0 | 31.57× faster |
| isclose | 3 elements | 8,318.5 | 261.5 | 31.81× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 156,880.0 | 4,805.0 | 32.65× faster |
| std | 3 elements | 5,151.5 | 156.5 | 32.92× faster |
| unique: axis=0, return counts | 8 × 2 | 18,105.0 | 530.0 | 34.16× faster |
| unique: axis=0, return index | 512 × 2 | 140,965.0 | 3,870.0 | 36.43× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 202,280.5 | 5,050.0 | 40.06× faster |
| var | 3 elements | 4,829.0 | 115.0 | 41.99× faster |
| allclose | 3 elements | 9,463.5 | 149.0 | 63.51× faster |
| cross | 3 elements | 11,044.0 | 100.1 | 110.33× faster |
| 3D vector cross product | pre-existing rows | 11,079.5 | 95.8 | 115.65× faster |
| Array protocol: repr | 3 int64 elements | 12,956.0 | 107.8 | 120.19× faster |
| coplanar | 4 points | 13,604.5 | 51.0 | 266.75× faster |
| coplanar | 1,024 points | 701,089.7 | 981.0 | 714.67× faster |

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
