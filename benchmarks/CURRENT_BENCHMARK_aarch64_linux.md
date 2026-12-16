# nvarray full benchmark (aarch64, linux)

**2026-12-16 12:06 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1991/1997**
Median nvarray vs NumPy: **2.77× faster** · Average nvarray vs NumPy: **4.32× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| ascontiguousarray **NumPy wins** | 1,024 elements | 70.0 | 72.5 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 70.5 | 73.0 | 1.04× slower |
| asarray **NumPy wins** | 1,024 elements | 70.0 | 71.5 | 1.02× slower |
| asarray **NumPy wins** | 3 elements | 70.0 | 71.0 | 1.01× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 56.3 | 56.4 | 1.00× slower |
| Array protocol: len | 1,024 int64 elements | 56.3 | 56.3 | same speed |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 74,730.0 | 73,817.5 | 1.01× faster |
| Array method: tolist | 3 elements | 135.9 | 132.3 | 1.03× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 87,640.5 | 83,523.5 | 1.05× faster |
| Array method: tolist | 1,024 elements | 17,309.5 | 16,455.5 | 1.05× faster |
| Array method: tobytes | 1,024 elements | 224.7 | 212.0 | 1.06× faster |
| Arguments: array copy | 8 × 3, float64 | 140.0 | 130.0 | 1.08× faster |
| Arguments: asarray copy | 8 × 3, float64 | 140.0 | 130.0 | 1.08× faster |
| Arguments: asarray copy | 512 × 3, float64 | 140.0 | 130.0 | 1.08× faster |
| Array protocol: reversed | 3 int64 elements | 266.1 | 241.0 | 1.10× faster |
| Array method: tobytes | 3 elements | 102.6 | 92.5 | 1.11× faster |
| Array method: reshape | 1,024 elements | 175.4 | 158.0 | 1.11× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 59,290.5 | 52,546.5 | 1.13× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,395.2 | 1,226.8 | 1.14× faster |
| Array method: tolist.rows | 3 × 3 float64 | 218.0 | 190.5 | 1.14× faster |
| Arguments: array copy | 512 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| Array method: transpose | 3 elements | 189.0 | 163.0 | 1.16× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 76,640.0 | 66,059.0 | 1.16× faster |
| zeros | 1,024 elements | 222.5 | 188.1 | 1.18× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,274.3 | 1,071.2 | 1.19× faster |
| Array method: transpose | 1,024 elements | 192.5 | 161.0 | 1.20× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 142.5 | 119.0 | 1.20× faster |
| Array method: ravel | 1,024 elements | 120.3 | 97.8 | 1.23× faster |
| Arguments: astype copy | 8 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| Arguments: astype copy | 512 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| Array method: ravel | 3 elements | 121.6 | 95.5 | 1.27× faster |
| integer subtract | 1,024 elements, int64 | 498.5 | 389.2 | 1.28× faster |
| Output reuse: sqrt | 512 × 3, float64 | 790.0 | 610.0 | 1.30× faster |
| integer operator.subtract | 1,024 elements, int64 | 507.4 | 390.6 | 1.30× faster |
| zeros | 3 elements | 130.9 | 100.7 | 1.30× faster |
| Array method: reshape | 3 elements | 176.3 | 134.6 | 1.31× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 800.0 | 600.0 | 1.33× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 750.0 | 1.33× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,200.0 | 900.0 | 1.33× faster |
| nvarray | 3 elements | 136.8 | 102.0 | 1.34× faster |
| empty | 1,024 elements | 156.4 | 115.3 | 1.36× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 13,210.0 | 9,700.0 | 1.36× faster |
| multiply | 1,024 elements | 429.4 | 313.9 | 1.37× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 13,120.0 | 9,450.0 | 1.39× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,250.0 | 900.0 | 1.39× faster |
| empty | 3 elements | 124.7 | 89.6 | 1.39× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 700.0 | 500.0 | 1.40× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,400.0 | 1,000.0 | 1.40× faster |
| random.seed | seed value | 1,404.5 | 1,001.5 | 1.40× faster |
| nvarray | 1,024 elements | 228.4 | 162.5 | 1.41× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,000.0 | 700.0 | 1.43× faster |
| sqrt | 1,024 elements | 603.9 | 421.9 | 1.43× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 14,010.0 | 9,690.0 | 1.45× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 800.0 | 550.0 | 1.45× faster |
| Output reuse: isfinite | 512 × 3, float64 | 430.0 | 290.0 | 1.48× faster |
| integer greater equal | 1,024 elements, int64 | 436.9 | 294.1 | 1.49× faster |
| integer less equal | 1,024 elements, int64 | 406.9 | 273.6 | 1.49× faster |
| array | 3 elements | 228.6 | 153.0 | 1.49× faster |
| equal | 1,024 elements | 404.8 | 270.0 | 1.50× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,050.0 | 700.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 600.0 | 400.0 | 1.50× faster |
| in-place power | 3 elements | 600.0 | 400.0 | 1.50× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,775.2 | 1,839.8 | 1.51× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,700.0 | 3,100.0 | 1.52× faster |
| Arguments: empty like shape | 8 × 3, float64 | 350.0 | 230.0 | 1.52× faster |
| Arguments: empty like shape | 512 × 3, float64 | 350.0 | 230.0 | 1.52× faster |
| remainder | 3 elements | 263.0 | 172.8 | 1.52× faster |
| integer equal | 1,024 elements, int64 | 394.9 | 259.2 | 1.52× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 2,100.0 | 1.52× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,300.0 | 850.0 | 1.53× faster |
| float64 | scalar 3 | 122.5 | 80.0 | 1.53× faster |
| integer greater | 1,024 elements, int64 | 407.5 | 265.8 | 1.53× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,150.0 | 750.0 | 1.53× faster |
| mod | 3 elements | 263.4 | 171.2 | 1.54× faster |
| Output reuse: add | 512 × 3, float64 | 640.0 | 415.0 | 1.54× faster |
| Output reuse: subtract | 512 × 3, float64 | 650.0 | 420.0 | 1.55× faster |
| integer operator.greater equal | 1,024 elements, int64 | 440.5 | 284.2 | 1.55× faster |
| float64 | scalar 1,024 | 122.5 | 79.0 | 1.55× faster |
| integer less | 1,024 elements, int64 | 402.0 | 258.6 | 1.55× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 700.0 | 450.0 | 1.56× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 900.0 | 1.56× faster |
| arctan | 1,024 elements | 3,398.0 | 2,179.0 | 1.56× faster |
| less | 1,024 elements | 423.1 | 271.1 | 1.56× faster |
| greater equal | 1,024 elements | 403.6 | 258.4 | 1.56× faster |
| sqrt out | 512 elements | 470.0 | 300.0 | 1.57× faster |
| deg2rad | 3 elements | 225.8 | 144.1 | 1.57× faster |
| less equal | 1,024 elements | 405.6 | 258.6 | 1.57× faster |
| Output reuse: divmod | 8 × 3, float64 | 800.0 | 510.0 | 1.57× faster |
| Output reuse: arctan | 512 × 3, float64 | 4,960.0 | 3,160.0 | 1.57× faster |
| greater | 1,024 elements | 407.9 | 259.7 | 1.57× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 2,100.0 | 1.57× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 700.0 | 1.57× faster |
| iterable | 1,024 elements | 110.0 | 70.0 | 1.57× faster |
| radians | 3 elements | 226.6 | 143.5 | 1.58× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 950.0 | 600.0 | 1.58× faster |
| Output reuse: multiply | 512 × 3, float64 | 650.0 | 410.0 | 1.59× faster |
| indices | 32 × 32 | 2,369.5 | 1,494.5 | 1.59× faster |
| iterable | 3 elements | 112.0 | 70.5 | 1.59× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 5,855.0 | 3,685.0 | 1.59× faster |
| sin out | 8 elements | 310.0 | 195.0 | 1.59× faster |
| random.rand | 1,024 elements | 3,846.5 | 2,411.0 | 1.60× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 15,500.0 | 9,700.0 | 1.60× faster |
| integer operator.less | 1,024 elements, int64 | 431.5 | 269.7 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 800.0 | 500.0 | 1.60× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 500.0 | 1.60× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,600.0 | 1,000.0 | 1.60× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 500.0 | 1.60× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,905.0 | 3,685.0 | 1.60× faster |
| Output reuse: isnan | 512 × 3, float64 | 450.0 | 280.0 | 1.61× faster |
| Output reuse: isinf | 512 × 3, float64 | 450.0 | 280.0 | 1.61× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 486.4 | 302.3 | 1.61× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,050.0 | 650.0 | 1.62× faster |
| floor divide | 1,024 elements | 4,825.7 | 2,983.3 | 1.62× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,700.0 | 2,900.0 | 1.62× faster |
| Output reuse: square | 512 × 3, float64 | 470.0 | 290.0 | 1.62× faster |
| Array method: all | 1,024 elements | 837.8 | 516.8 | 1.62× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,300.0 | 800.0 | 1.62× faster |
| Array method: copy | 3 elements | 179.0 | 109.7 | 1.63× faster |
| integer operator.multiply | 1,024 elements, int64 | 642.0 | 393.4 | 1.63× faster |
| integer multiply | 1,024 elements, int64 | 645.2 | 395.1 | 1.63× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 900.0 | 550.0 | 1.64× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 900.0 | 550.0 | 1.64× faster |
| integer operator.greater | 1,024 elements, int64 | 451.8 | 276.0 | 1.64× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,700.0 | 5,900.0 | 1.64× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 560.0 | 340.0 | 1.65× faster |
| Output reuse: radians | 8 × 3, float64 | 330.0 | 200.0 | 1.65× faster |
| integer operator.equal | 1,024 elements, int64 | 449.8 | 271.1 | 1.66× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,800.0 | 5,900.0 | 1.66× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,230.1 | 740.0 | 1.66× faster |
| Array method: copy | 1,024 elements | 339.8 | 204.4 | 1.66× faster |
| Array method: flatten | 3 elements | 182.9 | 109.8 | 1.67× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,000.0 | 600.0 | 1.67× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| integer operator.less equal | 1,024 elements, int64 | 441.3 | 264.0 | 1.67× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 9,900.0 | 5,900.0 | 1.68× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 9,900.0 | 5,900.0 | 1.68× faster |
| integer not equal | 1,024 elements, int64 | 453.0 | 269.9 | 1.68× faster |
| Output reuse: abs | 512 × 3, float64 | 470.0 | 280.0 | 1.68× faster |
| Output reuse: trunc | 512 × 3, float64 | 470.0 | 280.0 | 1.68× faster |
| Output reuse: minimum | 512 × 3, float64 | 840.0 | 500.0 | 1.68× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 370.0 | 220.0 | 1.68× faster |
| isnan | 1,024 elements | 362.5 | 215.0 | 1.69× faster |
| isinf | 1,024 elements | 362.5 | 214.5 | 1.69× faster |
| arcsinh | 1,024 elements | 6,844.5 | 4,047.0 | 1.69× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 650.0 | 1.69× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 650.0 | 1.69× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 650.0 | 1.69× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 650.0 | 1.69× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 650.0 | 1.69× faster |
| true divide | 3 elements | 249.2 | 146.9 | 1.70× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 850.0 | 500.0 | 1.70× faster |
| Output reuse: rint | 512 × 3, float64 | 460.0 | 270.0 | 1.70× faster |
| bitwise xor | 1,024 elements | 490.9 | 288.1 | 1.70× faster |
| logical or | 1,024 elements | 751.5 | 440.9 | 1.70× faster |
| Output reuse: concatenate | 8 × 3, float64 | 580.0 | 340.0 | 1.71× faster |
| bitwise or | 1,024 elements | 516.0 | 302.1 | 1.71× faster |
| not equal | 1,024 elements | 461.8 | 269.6 | 1.71× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,200.0 | 700.0 | 1.71× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,200.0 | 700.0 | 1.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,200.0 | 700.0 | 1.71× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 600.0 | 350.0 | 1.71× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 480.0 | 280.0 | 1.71× faster |
| bitwise and | 1,024 elements | 518.0 | 301.9 | 1.72× faster |
| Array protocol: unpickle | 3 int64 elements | 2,649.7 | 1,542.1 | 1.72× faster |
| Arguments: bincount weights | 512 elements | 980.0 | 570.0 | 1.72× faster |
| Output reuse: maximum | 512 × 3, float64 | 860.0 | 500.0 | 1.72× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 232.6 | 135.1 | 1.72× faster |
| floor divide | 3 elements | 252.5 | 146.6 | 1.72× faster |
| Output reuse: divide | 512 × 3, float64 | 710.0 | 410.0 | 1.73× faster |
| divide | 3 elements | 236.5 | 136.4 | 1.73× faster |
| integer operator.not equal | 1,024 elements, int64 | 487.6 | 280.5 | 1.74× faster |
| Output reuse: floor | 512 × 3, float64 | 470.0 | 270.0 | 1.74× faster |
| Output reuse: ceil | 512 × 3, float64 | 470.0 | 270.0 | 1.74× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,360.0 | 780.0 | 1.74× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,600.0 | 5,500.0 | 1.75× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 516.3 | 295.4 | 1.75× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,050.0 | 600.0 | 1.75× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,050.0 | 600.0 | 1.75× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,050.0 | 600.0 | 1.75× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,400.0 | 800.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 700.0 | 400.0 | 1.75× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 730.0 | 415.0 | 1.76× faster |
| Array method: flatten | 1,024 elements | 359.7 | 204.4 | 1.76× faster |
| fabs | 3 elements | 231.5 | 131.5 | 1.76× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,990.0 | 1,130.0 | 1.76× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 9,700.0 | 5,500.0 | 1.76× faster |
| trunc | 3 elements | 236.5 | 134.0 | 1.76× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 10,530.0 | 5,960.0 | 1.77× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,300.0 | 1,300.0 | 1.77× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,300.0 | 1,300.0 | 1.77× faster |
| rad2deg | 3 elements | 226.6 | 128.0 | 1.77× faster |
| logical xor | 3 elements | 242.7 | 137.0 | 1.77× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,570.4 | 2,579.8 | 1.77× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 390.0 | 220.0 | 1.77× faster |
| where(condition): 1d | 8 elements | 320.0 | 180.0 | 1.78× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,600.0 | 900.0 | 1.78× faster |
| divide | 1,024 elements | 454.8 | 255.4 | 1.78× faster |
| Output reuse: log1p | 8 × 3, float64 | 410.0 | 230.0 | 1.78× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,400.0 | 1.79× faster |
| logical and | 1,024 elements | 752.7 | 421.4 | 1.79× faster |
| trunc | 1,024 elements | 380.5 | 212.5 | 1.79× faster |
| degrees | 3 elements | 232.0 | 129.5 | 1.79× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 610.0 | 340.0 | 1.79× faster |
| integer add | 3 elements, int64 | 267.9 | 149.2 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 900.0 | 500.0 | 1.80× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 500.0 | 1.80× faster |
| Output reuse: tan | 512 × 3, float64 | 5,800.0 | 3,220.0 | 1.80× faster |
| Output reuse: equal | 512 × 3, float64 | 595.0 | 330.0 | 1.80× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,800.0 | 2,100.0 | 1.81× faster |
| Output reuse: arctan | 8 × 3, float64 | 380.0 | 210.0 | 1.81× faster |
| sqrt out | 8 elements | 290.0 | 160.0 | 1.81× faster |
| Output reuse: negative | 512 × 3, float64 | 490.0 | 270.0 | 1.81× faster |
| subtract | 1,024 elements | 450.2 | 247.8 | 1.82× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 550.0 | 1.82× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 550.0 | 1.82× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 550.0 | 1.82× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 550.0 | 1.82× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 550.0 | 1.82× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 550.0 | 1.82× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 550.0 | 1.82× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,000.0 | 1,100.0 | 1.82× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 600.0 | 330.0 | 1.82× faster |
| sinh | 3 elements | 250.0 | 137.5 | 1.82× faster |
| integer maximum | 1,024 elements, int64 | 478.9 | 263.2 | 1.82× faster |
| integer multiply | 3 elements, int64 | 253.6 | 139.3 | 1.82× faster |
| concatenate | 1,024 elements | 687.0 | 376.5 | 1.82× faster |
| fromiter | 3 elements | 436.0 | 238.5 | 1.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,100.0 | 600.0 | 1.83× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,850.0 | 2,100.0 | 1.83× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| in-place bitwise and | 1,024 elements | 1,100.0 | 600.0 | 1.83× faster |
| in-place bitwise or | 1,024 elements | 1,100.0 | 600.0 | 1.83× faster |
| Output reuse: degrees | 8 × 3, float64 | 330.0 | 180.0 | 1.83× faster |
| Output reuse: clip | 512 × 3, float64 | 1,900.0 | 1,030.0 | 1.84× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 650.0 | 1.85× faster |
| integer subtract | 3 elements, int64 | 258.2 | 139.8 | 1.85× faster |
| Arguments: fromiter count | 8 Python integers | 610.0 | 330.0 | 1.85× faster |
| arcsin | 3 elements | 237.5 | 128.0 | 1.86× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,300.0 | 700.0 | 1.86× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,300.0 | 700.0 | 1.86× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,300.0 | 700.0 | 1.86× faster |
| hypot | 3 elements | 243.6 | 131.0 | 1.86× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 410.0 | 220.0 | 1.86× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 410.0 | 220.0 | 1.86× faster |
| Output reuse: signbit | 512 × 3, float64 | 410.0 | 220.0 | 1.86× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,500.0 | 1.87× faster |
| Arguments: take clip | 512 × 3, float64 | 1,960.0 | 1,050.0 | 1.87× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 10,100.0 | 5,400.0 | 1.87× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 10,100.0 | 5,400.0 | 1.87× faster |
| integer minimum | 1,024 elements, int64 | 492.3 | 263.0 | 1.87× faster |
| arctan2 | 3 elements | 279.2 | 149.1 | 1.87× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,250.0 | 1,200.0 | 1.88× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 750.0 | 400.0 | 1.88× faster |
| true divide | 1,024 elements | 481.9 | 256.9 | 1.88× faster |
| 3D vector component-wise division | pre-existing rows | 258.3 | 137.4 | 1.88× faster |
| operator.divmod | 3 elements | 609.5 | 324.2 | 1.88× faster |
| unique: return counts | 512 elements | 7,620.0 | 4,050.0 | 1.88× faster |
| Output reuse: exp | 512 × 3, float64 | 4,610.0 | 2,450.0 | 1.88× faster |
| where(condition): 2d | 8 × 2 | 490.0 | 260.0 | 1.88× faster |
| empty like | 3 elements | 216.0 | 114.5 | 1.89× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,700.0 | 900.0 | 1.89× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,100.0 | 2,700.0 | 1.89× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,100.0 | 2,700.0 | 1.89× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 10,200.0 | 5,400.0 | 1.89× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 10,200.0 | 5,400.0 | 1.89× faster |
| Arguments: astype dtype | 8 × 3, float64 | 265.0 | 140.0 | 1.89× faster |
| exp | 1,024 elements | 3,160.5 | 1,669.5 | 1.89× faster |
| integer divmod | 3 elements, int64 | 565.9 | 298.9 | 1.89× faster |
| ndim | 3 elements | 160.0 | 84.5 | 1.89× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 890.0 | 470.0 | 1.89× faster |
| arcsinh | 3 elements | 258.0 | 136.0 | 1.90× faster |
| in-place power | 1,024 elements | 950.0 | 500.0 | 1.90× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,635.0 | 860.0 | 1.90× faster |
| Arguments: bincount weights | 8 elements | 400.0 | 210.0 | 1.90× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 800.0 | 420.0 | 1.90× faster |
| Array method: max | 1,024 elements | 485.3 | 254.5 | 1.91× faster |
| Output reuse: fmax | 512 × 3, float64 | 840.0 | 440.0 | 1.91× faster |
| Output reuse: fmin | 512 × 3, float64 | 840.0 | 440.0 | 1.91× faster |
| fmin | 1,024 elements | 446.0 | 233.0 | 1.91× faster |
| ndim | 1,024 elements | 160.0 | 83.5 | 1.92× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,150.0 | 600.0 | 1.92× faster |
| Output reuse: sign | 512 × 3, float64 | 960.0 | 500.0 | 1.92× faster |
| Array method: astype | 3 elements | 239.2 | 124.4 | 1.92× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D vector component-wise division | pre-existing rows | 259.1 | 134.7 | 1.92× faster |
| logical not | 1,024 elements | 708.8 | 367.7 | 1.93× faster |
| integer pow | 3 elements, int64 | 249.3 | 129.2 | 1.93× faster |
| random.uniform | 1,024 elements | 4,767.5 | 2,469.0 | 1.93× faster |
| fmax | 1,024 elements | 448.0 | 232.0 | 1.93× faster |
| integer negative | 1,024 elements, int64 | 394.5 | 204.1 | 1.93× faster |
| Output reuse: invert | 8 × 3, int64 | 290.0 | 150.0 | 1.93× faster |
| Output reuse: invert | 512 × 3, int64 | 580.0 | 300.0 | 1.93× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 1,600.0 | 1.94× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 1,600.0 | 1.94× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 1,600.0 | 1.94× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 1,600.0 | 1.94× faster |
| Arguments: tobytes order | 8 × 3, float64 | 310.0 | 160.0 | 1.94× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 13,000.0 | 6,700.0 | 1.94× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 720.0 | 370.0 | 1.95× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 790.0 | 405.0 | 1.95× faster |
| where(condition): 1d | 512 elements | 1,200.0 | 615.0 | 1.95× faster |
| integer operator.add | 3 elements, int64 | 273.6 | 140.2 | 1.95× faster |
| logical or | 3 elements | 247.6 | 126.5 | 1.96× faster |
| cos | 3 elements | 217.8 | 111.2 | 1.96× faster |
| add | 1,024 elements | 464.5 | 236.7 | 1.96× faster |
| log1p | 3 elements | 241.5 | 123.0 | 1.96× faster |
| log10 | 3 elements | 244.5 | 124.5 | 1.96× faster |
| right shift | 3 elements | 260.1 | 132.4 | 1.96× faster |
| maximum | 1,024 elements | 461.0 | 234.6 | 1.97× faster |
| integer less equal | 3 elements, int64 | 239.9 | 122.0 | 1.97× faster |
| Output reuse: square | 8 × 3, float64 | 315.0 | 160.0 | 1.97× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,300.0 | 660.0 | 1.97× faster |
| Output reuse: arcsin | 8 × 3, float64 | 395.0 | 200.0 | 1.97× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 16,200.0 | 8,200.0 | 1.98× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,310.0 | 3,700.0 | 1.98× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 870.0 | 440.0 | 1.98× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 950.0 | 480.0 | 1.98× faster |
| absolute | 1,024 elements | 380.4 | 192.1 | 1.98× faster |
| expm1 | 1,024 elements | 3,792.5 | 1,914.5 | 1.98× faster |
| arctan | 3 elements | 234.0 | 118.0 | 1.98× faster |
| floor | 1,024 elements | 384.2 | 193.7 | 1.98× faster |
| Array method: min | 1,024 elements | 490.9 | 247.4 | 1.98× faster |
| minimum | 1,024 elements | 470.9 | 237.3 | 1.98× faster |
| integer not equal | 3 elements, int64 | 243.5 | 122.6 | 1.99× faster |
| left shift | 3 elements | 242.0 | 121.7 | 1.99× faster |
| equal | 3 elements | 246.9 | 124.1 | 1.99× faster |
| integer less | 3 elements, int64 | 245.5 | 123.2 | 1.99× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,800.0 | 900.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 600.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 600.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 600.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 550.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 550.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,000.0 | 500.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| in-place floor divide | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place mod | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise and | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise or | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise xor | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place left shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place right shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 580.0 | 290.0 | 2.00× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 400.0 | 200.0 | 2.00× faster |
| Arguments: transpose axes | 512 × 3, float64 | 440.0 | 220.0 | 2.00× faster |
| Output reuse: cos | 8 × 3, float64 | 400.0 | 200.0 | 2.00× faster |
| Output reuse: log | 8 × 3, float64 | 380.0 | 190.0 | 2.00× faster |
| Output reuse: ceil | 8 × 3, float64 | 320.0 | 160.0 | 2.00× faster |
| Output reuse: logical not | 8 × 3, float64 | 320.0 | 160.0 | 2.00× faster |
| Output reuse: less | 512 × 3, float64 | 640.0 | 320.0 | 2.00× faster |
| Output reuse: less equal | 512 × 3, float64 | 640.0 | 320.0 | 2.00× faster |
| Output reuse: greater equal | 512 × 3, float64 | 640.0 | 320.0 | 2.00× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 840.0 | 420.0 | 2.00× faster |
| integer operator.subtract | 3 elements, int64 | 271.6 | 135.3 | 2.01× faster |
| arccos | 3 elements | 218.8 | 108.9 | 2.01× faster |
| Array protocol: pickle | 3 int64 elements | 3,859.8 | 1,917.1 | 2.01× faster |
| bitwise xor | 3 elements | 240.8 | 119.6 | 2.01× faster |
| square | 1,024 elements | 393.0 | 195.0 | 2.02× faster |
| copy | 1,024 elements | 456.5 | 226.5 | 2.02× faster |
| log2 | 3 elements | 235.0 | 116.5 | 2.02× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,320.0 | 1,150.0 | 2.02× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 21,800.0 | 10,800.0 | 2.02× faster |
| bitwise or | 3 elements | 246.1 | 121.9 | 2.02× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 880.0 | 435.0 | 2.02× faster |
| integer minimum | 3 elements, int64 | 270.5 | 133.5 | 2.03× faster |
| Output reuse: sqrt | 8 × 3, float64 | 305.0 | 150.0 | 2.03× faster |
| Output reuse: rint | 8 × 3, float64 | 305.0 | 150.0 | 2.03× faster |
| expm1 | 3 elements | 245.5 | 120.5 | 2.04× faster |
| integer greater | 3 elements, int64 | 253.5 | 124.2 | 2.04× faster |
| Output reuse: sinh | 8 × 3, float64 | 450.0 | 220.0 | 2.05× faster |
| fmin.different | 1,024 elements | 420.5 | 205.5 | 2.05× faster |
| Output reuse: log2 | 8 × 3, float64 | 390.0 | 190.0 | 2.05× faster |
| Output reuse: exp | 8 × 3, float64 | 380.0 | 185.0 | 2.05× faster |
| bitwise and | 3 elements | 256.3 | 124.7 | 2.06× faster |
| sin | 3 elements | 227.8 | 110.8 | 2.06× faster |
| sign | 1,024 elements | 737.4 | 358.4 | 2.06× faster |
| exp | 3 elements | 239.0 | 116.0 | 2.06× faster |
| Output reuse: sign | 8 × 3, float64 | 330.0 | 160.0 | 2.06× faster |
| Output reuse: greater | 512 × 3, float64 | 640.0 | 310.0 | 2.06× faster |
| log1p | 1,024 elements | 5,186.5 | 2,510.5 | 2.07× faster |
| Output reuse: negative | 8 × 3, float64 | 310.0 | 150.0 | 2.07× faster |
| Output reuse: positive | 8 × 3, float64 | 310.0 | 150.0 | 2.07× faster |
| Output reuse: trunc | 8 × 3, float64 | 310.0 | 150.0 | 2.07× faster |
| Output reuse: floor | 8 × 3, float64 | 310.0 | 150.0 | 2.07× faster |
| Output reuse: isnan | 8 × 3, float64 | 310.0 | 150.0 | 2.07× faster |
| Output reuse: isinf | 8 × 3, float64 | 310.0 | 150.0 | 2.07× faster |
| Output reuse: isfinite | 8 × 3, float64 | 310.0 | 150.0 | 2.07× faster |
| Output reuse: signbit | 8 × 3, float64 | 310.0 | 150.0 | 2.07× faster |
| integer floor divide | 3 elements, int64 | 251.4 | 121.6 | 2.07× faster |
| minimum | 3 elements | 245.2 | 118.6 | 2.07× faster |
| tan | 3 elements | 229.8 | 111.1 | 2.07× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 399.5 | 193.0 | 2.07× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,300.0 | 2.08× faster |
| Output reuse: remainder | 8 × 3, float64 | 540.0 | 260.0 | 2.08× faster |
| isfinite | 1,024 elements | 349.5 | 168.0 | 2.08× faster |
| log | 3 elements | 243.5 | 117.0 | 2.08× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,250.0 | 600.0 | 2.08× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,250.0 | 600.0 | 2.08× faster |
| concatenate | 3 elements | 395.0 | 189.5 | 2.08× faster |
| Output reuse: expm1 | 512 × 3, float64 | 5,830.0 | 2,790.0 | 2.09× faster |
| integer equal | 3 elements, int64 | 254.1 | 121.5 | 2.09× faster |
| Output reuse: power | 512 × 3, float64 | 10,140.0 | 4,845.0 | 2.09× faster |
| less | 3 elements | 247.6 | 118.2 | 2.09× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,800.0 | 5,150.0 | 2.10× faster |
| integer power | 3 elements, int64 | 257.5 | 122.7 | 2.10× faster |
| negative | 1,024 elements | 392.5 | 187.0 | 2.10× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,050.0 | 500.0 | 2.10× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,050.0 | 500.0 | 2.10× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,470.0 | 700.0 | 2.10× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 14,300.0 | 6,800.0 | 2.10× faster |
| integer operator.negative | 1,024 elements, int64 | 393.6 | 187.0 | 2.10× faster |
| Output reuse: tan | 8 × 3, float64 | 400.0 | 190.0 | 2.11× faster |
| Output reuse: expm1 | 8 × 3, float64 | 400.0 | 190.0 | 2.11× faster |
| operator.right shift | 1,024 elements | 587.6 | 278.8 | 2.11× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,140.0 | 540.0 | 2.11× faster |
| greater equal | 3 elements | 248.3 | 117.5 | 2.11× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,750.0 | 1,300.0 | 2.12× faster |
| Output reuse: floor divide | 8 × 3, float64 | 550.0 | 260.0 | 2.12× faster |
| abs | 1,024 elements | 373.7 | 176.6 | 2.12× faster |
| greater | 3 elements | 249.1 | 117.6 | 2.12× faster |
| integer operator.multiply | 3 elements, int64 | 277.9 | 130.8 | 2.12× faster |
| not equal | 3 elements | 250.5 | 117.9 | 2.12× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,550.0 | 1,200.0 | 2.12× faster |
| rint | 1,024 elements | 378.5 | 178.0 | 2.13× faster |
| logical and | 3 elements | 266.5 | 125.2 | 2.13× faster |
| signbit | 1,024 elements | 330.0 | 155.0 | 2.13× faster |
| integer negative | 3 elements, int64 | 230.7 | 108.3 | 2.13× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 11,300.0 | 5,300.0 | 2.13× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 11,300.0 | 5,300.0 | 2.13× faster |
| left shift | 1,024 elements | 504.2 | 236.4 | 2.13× faster |
| Output reuse: abs | 8 × 3, float64 | 320.0 | 150.0 | 2.13× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,580.0 | 740.0 | 2.14× faster |
| integer add | 1,024 elements, int64 | 493.1 | 230.9 | 2.14× faster |
| sqrt | 3 elements | 212.5 | 99.4 | 2.14× faster |
| right shift | 1,024 elements | 575.0 | 268.4 | 2.14× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,400.0 | 2.14× faster |
| Arguments: transpose axes | 8 × 3, float64 | 450.0 | 210.0 | 2.14× faster |
| integer remainder | 3 elements, int64 | 245.8 | 114.6 | 2.14× faster |
| maximum | 3 elements | 258.3 | 120.4 | 2.15× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,030.0 | 480.0 | 2.15× faster |
| column stack | 1,024 elements | 1,685.0 | 783.5 | 2.15× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,300.0 | 2.15× faster |
| less equal | 3 elements | 248.4 | 115.2 | 2.16× faster |
| bitwise invert | 3 elements | 223.5 | 103.6 | 2.16× faster |
| Output reuse: sin | 8 × 3, float64 | 410.0 | 190.0 | 2.16× faster |
| Output reuse: arccos | 8 × 3, float64 | 410.0 | 190.0 | 2.16× faster |
| invert | 3 elements | 224.4 | 103.6 | 2.17× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,300.0 | 600.0 | 2.17× faster |
| integer abs | 3 elements, int64 | 223.9 | 103.3 | 2.17× faster |
| signbit | 3 elements | 236.5 | 109.0 | 2.17× faster |
| integer maximum | 3 elements, int64 | 269.7 | 124.2 | 2.17× faster |
| integer mod | 3 elements, int64 | 250.5 | 115.3 | 2.17× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,700.0 | 1,700.0 | 2.18× faster |
| isscalar | 3 elements | 529.0 | 243.0 | 2.18× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,200.0 | 1,010.0 | 2.18× faster |
| sign | 3 elements | 230.5 | 105.8 | 2.18× faster |
| isscalar | 1,024 elements | 527.5 | 242.0 | 2.18× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,900.0 | 5,000.0 | 2.18× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 550.0 | 2.18× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,400.0 | 1,100.0 | 2.18× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,400.0 | 1,100.0 | 2.18× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,400.0 | 1,100.0 | 2.18× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,700.0 | 4,900.0 | 2.18× faster |
| Arguments: astype dtype | 512 × 3, float64 | 590.0 | 270.0 | 2.19× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,600.0 | 4,850.0 | 2.19× faster |
| Output reuse: not equal | 512 × 3, float64 | 700.0 | 320.0 | 2.19× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,030.0 | 470.0 | 2.19× faster |
| integer operator.less equal | 3 elements, int64 | 268.7 | 122.6 | 2.19× faster |
| frombuffer.writable | 3 elements | 184.5 | 84.0 | 2.20× faster |
| Output reuse: cos | 512 × 3, float64 | 5,515.0 | 2,510.0 | 2.20× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| in-place bitwise xor | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| in-place left shift | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| in-place right shift | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| Output reuse: fabs | 8 × 3, float64 | 330.0 | 150.0 | 2.20× faster |
| frombuffer.writable | 1,024 elements | 185.0 | 84.0 | 2.20× faster |
| operator.left shift | 1,024 elements | 564.6 | 255.7 | 2.21× faster |
| ceil | 1,024 elements | 389.2 | 176.2 | 2.21× faster |
| squeeze | 1 × 16 × 64 | 236.5 | 107.0 | 2.21× faster |
| empty like | 1,024 elements | 247.0 | 111.5 | 2.22× faster |
| bitwise not | 3 elements | 223.7 | 100.7 | 2.22× faster |
| operator.right shift | 3 elements | 285.5 | 128.5 | 2.22× faster |
| integer greater equal | 3 elements, int64 | 275.0 | 123.4 | 2.23× faster |
| size | 3 elements | 199.5 | 89.5 | 2.23× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,300.0 | 2.23× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,300.0 | 2.23× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,300.0 | 2.23× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,300.0 | 2.23× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,300.0 | 2.23× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,300.0 | 2.23× faster |
| size | 1,024 elements | 200.0 | 89.5 | 2.23× faster |
| rint | 3 elements | 232.5 | 104.0 | 2.24× faster |
| arcsin | 1,024 elements | 4,077.0 | 1,823.0 | 2.24× faster |
| integer operator.bitwise and | 3 elements, int64 | 274.5 | 122.7 | 2.24× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,250.0 | 2.24× faster |
| operator.xor | 3 elements | 281.6 | 125.6 | 2.24× faster |
| interp.periodic | 1,024 elements | 24,776.5 | 11,049.0 | 2.24× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,110.0 | 495.0 | 2.24× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 14,150.0 | 6,300.0 | 2.25× faster |
| Array method: astype | 1,024 elements | 512.9 | 228.3 | 2.25× faster |
| integer operator.equal | 3 elements, int64 | 272.3 | 121.2 | 2.25× faster |
| integer absolute | 3 elements, int64 | 226.3 | 100.7 | 2.25× faster |
| integer operator.power | 3 elements, int64 | 283.6 | 126.1 | 2.25× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 7,200.0 | 3,200.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| positive | 3 elements | 227.7 | 101.1 | 2.25× faster |
| integer operator.add | 1,024 elements, int64 | 507.1 | 225.1 | 2.25× faster |
| integer operator.greater | 3 elements, int64 | 282.0 | 125.1 | 2.25× faster |
| Output reuse: fmax | 8 × 3, float64 | 440.0 | 195.0 | 2.26× faster |
| Output reuse: vecdot | 8 × 3, float64 | 700.0 | 310.0 | 2.26× faster |
| Output reuse: log10 | 8 × 3, float64 | 430.0 | 190.0 | 2.26× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 22,200.0 | 9,800.0 | 2.27× faster |
| isnan | 3 elements | 247.0 | 109.0 | 2.27× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,100.0 | 4,450.0 | 2.27× faster |
| integer operator.not equal | 3 elements, int64 | 278.3 | 122.6 | 2.27× faster |
| isinf | 3 elements | 244.5 | 107.5 | 2.27× faster |
| square | 3 elements | 243.5 | 107.0 | 2.28× faster |
| integer operator.bitwise or | 3 elements, int64 | 282.5 | 123.9 | 2.28× faster |
| sinh | 1,024 elements | 6,421.5 | 2,813.5 | 2.28× faster |
| copysign | 1,024 elements | 706.0 | 309.0 | 2.28× faster |
| arccos | 1,024 elements | 4,353.3 | 1,905.3 | 2.28× faster |
| integer divmod | 1,024 elements, int64 | 1,905.2 | 833.1 | 2.29× faster |
| isfinite | 3 elements | 247.0 | 108.0 | 2.29× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,750.0 | 1,200.0 | 2.29× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,900.0 | 1,700.0 | 2.29× faster |
| ceil | 3 elements | 217.1 | 94.6 | 2.29× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,150.0 | 500.0 | 2.30× faster |
| integer operator.remainder | 3 elements, int64 | 263.7 | 114.6 | 2.30× faster |
| copy | 3 elements | 303.0 | 131.5 | 2.30× faster |
| logical not | 3 elements | 234.8 | 101.8 | 2.31× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,000.0 | 1,300.0 | 2.31× faster |
| integer operator.greater equal | 3 elements, int64 | 288.5 | 125.0 | 2.31× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,300.0 | 4,450.0 | 2.31× faster |
| Output reuse: fmin | 8 × 3, float64 | 440.0 | 190.0 | 2.32× faster |
| integer positive | 3 elements, int64 | 245.3 | 105.9 | 2.32× faster |
| power | 3 elements | 272.3 | 117.4 | 2.32× faster |
| integer operator.less | 3 elements, int64 | 284.1 | 122.0 | 2.33× faster |
| integer abs | 1,024 elements, int64 | 456.1 | 195.8 | 2.33× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 11,020.0 | 4,730.0 | 2.33× faster |
| pow | 1,024 elements | 7,001.9 | 3,002.1 | 2.33× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 20,300.0 | 8,700.0 | 2.33× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| atleast 1d | 3 elements | 206.5 | 88.5 | 2.33× faster |
| power | 1,024 elements | 7,285.2 | 3,120.8 | 2.33× faster |
| atleast 1d | 1,024 elements | 205.5 | 88.0 | 2.34× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,200.0 | 2,650.0 | 2.34× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,300.0 | 4,400.0 | 2.34× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,560.0 | 1,520.0 | 2.34× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,290.0 | 550.0 | 2.35× faster |
| integer absolute | 1,024 elements, int64 | 458.2 | 195.3 | 2.35× faster |
| 3D vector absolute value | pre-existing rows | 228.8 | 97.3 | 2.35× faster |
| absolute | 3 elements | 217.9 | 92.5 | 2.36× faster |
| 3D vector unary plus | pre-existing rows | 235.1 | 99.8 | 2.36× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 1,100.0 | 2.36× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,600.0 | 1,100.0 | 2.36× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,600.0 | 4,900.0 | 2.37× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,800.0 | 1,600.0 | 2.38× faster |
| Output reuse: divmod | 512 × 3, float64 | 7,505.0 | 3,160.0 | 2.38× faster |
| operator.divmod | 1,024 elements | 2,048.8 | 861.5 | 2.38× faster |
| floor | 3 elements | 229.2 | 96.3 | 2.38× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,440.0 | 2,705.0 | 2.38× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,000.0 | 4,200.0 | 2.38× faster |
| pow | 3 elements | 257.7 | 108.2 | 2.38× faster |
| Arguments: tobytes order | 512 × 3, float64 | 810.0 | 340.0 | 2.38× faster |
| negative | 3 elements | 232.8 | 97.7 | 2.38× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,100.0 | 1,300.0 | 2.38× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,100.0 | 1,300.0 | 2.38× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,100.0 | 1,300.0 | 2.38× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,100.0 | 1,300.0 | 2.38× faster |
| copysign | 3 elements | 261.5 | 109.5 | 2.39× faster |
| Output reuse: copysign | 8 × 3, float64 | 430.0 | 180.0 | 2.39× faster |
| integer positive | 1,024 elements, int64 | 475.4 | 198.5 | 2.39× faster |
| abs | 3 elements | 232.2 | 96.9 | 2.40× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 500.0 | 2.40× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,200.0 | 500.0 | 2.40× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 500.0 | 2.40× faster |
| 2D vector absolute value | pre-existing rows | 227.3 | 94.7 | 2.40× faster |
| arange | 3 elements | 294.2 | 122.5 | 2.40× faster |
| result type | 1,024 elements | 174.2 | 72.4 | 2.41× faster |
| integer floor divide | 1,024 elements, int64 | 1,189.9 | 493.4 | 2.41× faster |
| result type | 3 elements | 174.9 | 72.5 | 2.41× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,900.0 | 1,200.0 | 2.42× faster |
| atleast 2d | 1,024 elements | 379.5 | 157.0 | 2.42× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 2,925.0 | 1,210.0 | 2.42× faster |
| Output reuse: divide | 8 × 3, float64 | 460.0 | 190.0 | 2.42× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,150.0 | 1,300.0 | 2.42× faster |
| vstack | 1,024 elements | 1,594.0 | 656.5 | 2.43× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 7,300.0 | 3,000.0 | 2.43× faster |
| integer operator.invert | 3 elements, int64 | 255.7 | 105.0 | 2.44× faster |
| operator.floordiv | 3 elements | 312.8 | 128.3 | 2.44× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,585.0 | 650.0 | 2.44× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 20,000.0 | 8,200.0 | 2.44× faster |
| searchsorted | 1,024 elements | 9,139.5 | 3,747.0 | 2.44× faster |
| bitwise invert | 1,024 elements | 455.2 | 186.3 | 2.44× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,100.0 | 450.0 | 2.44× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,100.0 | 450.0 | 2.44× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,100.0 | 450.0 | 2.44× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,250.0 | 4,600.0 | 2.45× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 465.0 | 190.0 | 2.45× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,450.0 | 1,000.0 | 2.45× faster |
| integer operator.negative | 3 elements, int64 | 236.7 | 96.6 | 2.45× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 760.0 | 310.0 | 2.45× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,300.0 | 4,200.0 | 2.45× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,550.0 | 4,300.0 | 2.45× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,700.0 | 1,100.0 | 2.45× faster |
| integer operator.absolute | 1,024 elements, int64 | 491.5 | 199.8 | 2.46× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,200.0 | 1,300.0 | 2.46× faster |
| operator.xor | 1,024 elements | 768.7 | 312.2 | 2.46× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,100.0 | 4,100.0 | 2.46× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,110.0 | 450.0 | 2.47× faster |
| 2D vector unary plus | pre-existing rows | 236.0 | 95.6 | 2.47× faster |
| Arguments: reshape copy | 8 × 3, float64 | 790.0 | 320.0 | 2.47× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 470.0 | 190.0 | 2.47× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,600.0 | 1,050.0 | 2.48× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,040.0 | 420.0 | 2.48× faster |
| integer operator.absolute | 3 elements, int64 | 247.6 | 99.6 | 2.49× faster |
| fmax | 3 elements | 267.5 | 107.5 | 2.49× faster |
| atleast 2d | 3 elements | 387.5 | 155.5 | 2.49× faster |
| invert | 1,024 elements | 461.1 | 184.9 | 2.49× faster |
| fmin | 3 elements | 268.5 | 107.5 | 2.50× faster |
| reshape | 1,024 elements | 503.5 | 201.5 | 2.50× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 12,000.0 | 4,800.0 | 2.50× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,250.0 | 1,300.0 | 2.50× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,750.0 | 1,100.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,250.0 | 500.0 | 2.50× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,500.0 | 1,400.0 | 2.50× faster |
| integer operator.positive | 1,024 elements, int64 | 461.0 | 184.1 | 2.50× faster |
| bitwise not | 1,024 elements | 443.5 | 177.1 | 2.50× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,180.0 | 470.0 | 2.51× faster |
| add | 3 elements | 258.4 | 102.9 | 2.51× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,220.0 | 485.0 | 2.52× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,350.0 | 4,500.0 | 2.52× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 4,400.0 | 2.52× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 4,400.0 | 2.52× faster |
| Output reuse: log | 512 × 3, float64 | 5,280.0 | 2,090.0 | 2.53× faster |
| Output reuse: log2 | 512 × 3, float64 | 5,300.0 | 2,095.0 | 2.53× faster |
| unravel index | 3 elements | 505.0 | 199.0 | 2.54× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,300.0 | 1,300.0 | 2.54× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,300.0 | 1,300.0 | 2.54× faster |
| Output reuse: power | 8 × 3, float64 | 635.0 | 250.0 | 2.54× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,500.0 | 4,900.0 | 2.55× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,710.0 | 670.0 | 2.55× faster |
| integer operator.positive | 3 elements, int64 | 245.8 | 96.3 | 2.55× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,300.0 | 900.0 | 2.56× faster |
| Output reuse: add | 8 × 3, float64 | 460.0 | 180.0 | 2.56× faster |
| Output reuse: subtract | 8 × 3, float64 | 460.0 | 180.0 | 2.56× faster |
| unravel index | 1,024 elements | 1,784.0 | 697.5 | 2.56× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,000.0 | 3,900.0 | 2.56× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,950.0 | 1,150.0 | 2.57× faster |
| divmod | 1,024 elements | 5,485.1 | 2,136.3 | 2.57× faster |
| bincount | 3 elements | 241.5 | 94.0 | 2.57× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,800.0 | 700.0 | 2.57× faster |
| bool | scalar 3 | 183.0 | 71.0 | 2.58× faster |
| where(condition): 2d | 512 × 2 | 4,335.0 | 1,680.0 | 2.58× faster |
| log2 | 1,024 elements | 3,644.5 | 1,412.0 | 2.58× faster |
| operator.floordiv | 1,024 elements | 1,334.1 | 516.7 | 2.58× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 1,200.0 | 2.58× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 1,200.0 | 2.58× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 1,200.0 | 2.58× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 3,100.0 | 1,200.0 | 2.58× faster |
| bool | scalar 1,024 | 183.5 | 71.0 | 2.58× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 7,500.0 | 2,900.0 | 2.59× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 3,940.0 | 1,520.0 | 2.59× faster |
| column stack | 3 elements | 1,122.5 | 433.0 | 2.59× faster |
| around.decimals | 1,024 elements | 2,167.5 | 836.0 | 2.59× faster |
| diag | 32 elements | 952.5 | 367.0 | 2.60× faster |
| Array method: min | 3 elements | 397.3 | 152.9 | 2.60× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 1,000.0 | 2.60× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,300.0 | 500.0 | 2.60× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,300.0 | 500.0 | 2.60× faster |
| Output reuse: sin | 512 × 3, float64 | 5,850.0 | 2,250.0 | 2.60× faster |
| Arguments: unique equal nan | 512 elements | 7,000.0 | 2,690.0 | 2.60× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,650.0 | 1,400.0 | 2.61× faster |
| divmod | 3 elements | 543.9 | 208.6 | 2.61× faster |
| Output reuse: floor divide | 512 × 3, float64 | 7,120.0 | 2,730.0 | 2.61× faster |
| log | 1,024 elements | 3,649.0 | 1,398.5 | 2.61× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,750.0 | 4,500.0 | 2.61× faster |
| array equiv | 1,024 elements | 1,261.0 | 482.5 | 2.61× faster |
| full | 1,024 elements | 741.0 | 283.5 | 2.61× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,400.0 | 1,300.0 | 2.62× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,300.0 | 2.62× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,300.0 | 2.62× faster |
| Output reuse: hypot | 8 × 3, float64 | 550.0 | 210.0 | 2.62× faster |
| Array method: max | 3 elements | 417.5 | 159.2 | 2.62× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,205.0 | 840.0 | 2.62× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 800.0 | 2.62× faster |
| shape | 1,024 elements | 182.0 | 69.0 | 2.64× faster |
| array equal | 1,024 elements | 1,058.0 | 400.5 | 2.64× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,500.0 | 4,350.0 | 2.64× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,900.0 | 4,500.0 | 2.64× faster |
| 2D vector negation | pre-existing rows | 239.9 | 90.6 | 2.65× faster |
| Array method: prod | 3 elements | 453.0 | 171.0 | 2.65× faster |
| round.decimals | 1,024 elements | 2,213.5 | 835.5 | 2.65× faster |
| Output reuse: right shift | 512 × 3, int64 | 795.0 | 300.0 | 2.65× faster |
| round.decimals | 3 elements | 1,570.0 | 592.0 | 2.65× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,170.0 | 440.0 | 2.66× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,250.0 | 470.0 | 2.66× faster |
| 3D vector negation | pre-existing rows | 246.9 | 92.7 | 2.66× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,400.0 | 900.0 | 2.67× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,400.0 | 900.0 | 2.67× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 13,100.0 | 4,900.0 | 2.67× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,300.0 | 860.0 | 2.67× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,450.0 | 4,650.0 | 2.68× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,400.0 | 4,250.0 | 2.68× faster |
| shape | 3 elements | 182.5 | 68.0 | 2.68× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,200.0 | 3,800.0 | 2.68× faster |
| Arguments: index range | 512 × 3, float64 | 17,085.0 | 6,350.0 | 2.69× faster |
| variable-count repeat | 512 elements, float64, reversed | 10,500.0 | 3,900.0 | 2.69× faster |
| variable-count repeat | 512 elements, int64, reversed | 10,500.0 | 3,900.0 | 2.69× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,300.0 | 2.69× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,500.0 | 1,300.0 | 2.69× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,500.0 | 1,300.0 | 2.69× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,450.0 | 4,250.0 | 2.69× faster |
| nonzero | 3 elements | 411.5 | 152.5 | 2.70× faster |
| sin out | 512 elements | 2,240.0 | 830.0 | 2.70× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,350.0 | 500.0 | 2.70× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,700.0 | 4,700.0 | 2.70× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,300.0 | 4,550.0 | 2.70× faster |
| multiply | 3 elements | 247.7 | 91.6 | 2.70× faster |
| Output reuse: multiply | 8 × 3, float64 | 460.0 | 170.0 | 2.71× faster |
| Output reuse: maximum | 8 × 3, float64 | 460.0 | 170.0 | 2.71× faster |
| Output reuse: minimum | 8 × 3, float64 | 460.0 | 170.0 | 2.71× faster |
| integer operator.invert | 1,024 elements, int64 | 475.0 | 175.5 | 2.71× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 286.0 | 105.5 | 2.71× faster |
| ones | 1,024 elements | 836.3 | 308.3 | 2.71× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| subtract | 3 elements | 264.7 | 97.3 | 2.72× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,700.0 | 4,300.0 | 2.72× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,450.0 | 900.0 | 2.72× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,560.0 | 940.0 | 2.72× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,880.0 | 690.0 | 2.72× faster |
| Output reuse: sinh | 512 × 3, float64 | 9,740.0 | 3,570.0 | 2.73× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,550.0 | 1,300.0 | 2.73× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 410.0 | 150.0 | 2.73× faster |
| vstack | 3 elements | 1,241.5 | 454.0 | 2.73× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,900.0 | 4,350.0 | 2.74× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 12,050.0 | 4,400.0 | 2.74× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,800.0 | 1,750.0 | 2.74× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,100.0 | 400.0 | 2.75× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,200.0 | 800.0 | 2.75× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,950.0 | 4,700.0 | 2.76× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,200.0 | 3,700.0 | 2.76× faster |
| Output reuse: left shift | 512 × 3, int64 | 830.0 | 300.0 | 2.77× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,300.0 | 2.77× faster |
| outer | 1,024 elements | 6,383.0 | 2,299.0 | 2.78× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,500.0 | 900.0 | 2.78× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,500.0 | 900.0 | 2.78× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,500.0 | 4,500.0 | 2.78× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,500.0 | 900.0 | 2.78× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,500.0 | 900.0 | 2.78× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,400.0 | 2,300.0 | 2.78× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,920.0 | 690.0 | 2.78× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 373.2 | 134.1 | 2.78× faster |
| 3D vector addition | pre-existing rows | 265.9 | 95.4 | 2.79× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,300.0 | 1,900.0 | 2.79× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,750.0 | 1,700.0 | 2.79× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,910.0 | 1,040.0 | 2.80× faster |
| 2D vector addition | pre-existing rows | 273.8 | 97.8 | 2.80× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,600.0 | 4,500.0 | 2.80× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,600.0 | 4,500.0 | 2.80× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,600.0 | 4,500.0 | 2.80× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,000.0 | 2.80× faster |
| frombuffer | 3 elements | 220.0 | 78.5 | 2.80× faster |
| normalize | 1,024 elements | 1,976.3 | 703.8 | 2.81× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,250.0 | 800.0 | 2.81× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,140.0 | 760.0 | 2.82× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,100.0 | 1,100.0 | 2.82× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,700.0 | 4,500.0 | 2.82× faster |
| stack | 1,024 elements | 1,868.1 | 660.9 | 2.83× faster |
| 2D vector component-wise multiplication | pre-existing rows | 265.4 | 93.7 | 2.83× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| around.decimals | 3 elements | 1,609.0 | 567.0 | 2.84× faster |
| frombuffer | 1,024 elements | 221.5 | 78.0 | 2.84× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,400.0 | 1,900.0 | 2.84× faster |
| eye | 32 × 32 | 989.0 | 347.5 | 2.85× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,700.0 | 1,300.0 | 2.85× faster |
| Array method: any | 3 elements | 723.0 | 254.0 | 2.85× faster |
| Output reuse: logical not | 512 × 3, float64 | 940.0 | 330.0 | 2.85× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,850.0 | 1,000.0 | 2.85× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,850.0 | 1,000.0 | 2.85× faster |
| diag | 3 elements | 739.0 | 259.0 | 2.85× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,000.0 | 1,400.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,430.0 | 850.0 | 2.86× faster |
| count nonzero | 3 elements | 223.0 | 78.0 | 2.86× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,300.0 | 4,300.0 | 2.86× faster |
| Output reuse: equal | 8 × 3, float64 | 460.0 | 160.0 | 2.88× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 7,200.0 | 2,500.0 | 2.88× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 7,200.0 | 2,500.0 | 2.88× faster |
| reshape | 3 elements | 528.5 | 183.5 | 2.88× faster |
| arctan2 | 1,024 elements | 9,147.0 | 3,174.1 | 2.88× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,750.0 | 1,300.0 | 2.88× faster |
| Array protocol: iter | 3 int64 elements | 452.9 | 157.0 | 2.88× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 900.0 | 2.89× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 900.0 | 2.89× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,300.0 | 450.0 | 2.89× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,600.0 | 900.0 | 2.89× faster |
| full like | 1,024 elements | 901.5 | 312.0 | 2.89× faster |
| transpose | 16 × 64 | 306.5 | 106.0 | 2.89× faster |
| Output reuse: positive | 512 × 3, float64 | 810.0 | 280.0 | 2.89× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,300.0 | 4,250.0 | 2.89× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,900.0 | 1,000.0 | 2.90× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 1,000.0 | 2.90× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 17,400.0 | 6,000.0 | 2.90× faster |
| nanmax | 1,024 elements, finite/NaN | 1,781.5 | 613.5 | 2.90× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,350.0 | 4,250.0 | 2.91× faster |
| Output reuse: less equal | 8 × 3, float64 | 465.1 | 160.0 | 2.91× faster |
| 3D vector component-wise multiplication | pre-existing rows | 265.2 | 91.2 | 2.91× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,400.0 | 2,200.0 | 2.91× faster |
| operator.left shift | 3 elements | 396.0 | 136.0 | 2.91× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,200.0 | 2.92× faster |
| logical xor | 1,024 elements | 866.9 | 297.0 | 2.92× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,800.0 | 1,300.0 | 2.92× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,800.0 | 1,300.0 | 2.92× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,050.0 | 700.0 | 2.93× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,750.0 | 2,300.0 | 2.93× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,900.0 | 2,350.0 | 2.94× faster |
| Output reuse: not equal | 8 × 3, float64 | 470.0 | 160.0 | 2.94× faster |
| Output reuse: less | 8 × 3, float64 | 470.0 | 160.0 | 2.94× faster |
| Output reuse: greater | 8 × 3, float64 | 470.0 | 160.0 | 2.94× faster |
| Output reuse: clip | 8 × 3, float64 | 1,410.0 | 480.0 | 2.94× faster |
| transpose | 1 × 3 | 312.5 | 106.0 | 2.95× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 1,050.0 | 2.95× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,395.0 | 810.0 | 2.96× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 7,100.0 | 2,400.0 | 2.96× faster |
| arange | 1,024 elements | 656.8 | 222.0 | 2.96× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 7,400.0 | 2,500.0 | 2.96× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,400.0 | 2,500.0 | 2.96× faster |
| Array method: sum | 1,024 elements | 563.2 | 190.2 | 2.96× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,850.0 | 1,300.0 | 2.96× faster |
| integer power | 1,024 elements, int64 | 1,488.8 | 502.6 | 2.96× faster |
| eye | 2 × 2 | 773.5 | 260.5 | 2.97× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,950.0 | 2,000.0 | 2.97× faster |
| nanmin | 1,024 elements, finite/NaN | 1,815.0 | 610.0 | 2.98× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,250.0 | 2,100.0 | 2.98× faster |
| 2D vector subtraction | pre-existing rows | 263.9 | 88.4 | 2.99× faster |
| 3D vector subtraction | pre-existing rows | 269.0 | 90.0 | 2.99× faster |
| array equiv | 3 elements | 1,038.0 | 347.0 | 2.99× faster |
| sort | 3 elements, non-monotonic | 577.0 | 192.5 | 3.00× faster |
| Arguments: interp period | 512 elements | 10,075.0 | 3,360.0 | 3.00× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,900.0 | 1,300.0 | 3.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,900.0 | 2,300.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,700.0 | 900.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,200.0 | 400.0 | 3.00× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,900.0 | 1,300.0 | 3.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,300.0 | 1,100.0 | 3.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 700.0 | 3.00× faster |
| Output reuse: greater equal | 8 × 3, float64 | 480.0 | 160.0 | 3.00× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 16,100.0 | 5,350.0 | 3.01× faster |
| diagonal | 1 × 3 | 503.0 | 167.0 | 3.01× faster |
| fmin.different | 3 elements | 238.0 | 79.0 | 3.01× faster |
| int64 | scalar 1,024 | 211.0 | 70.0 | 3.01× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 16,150.0 | 5,350.0 | 3.02× faster |
| diagonal | 32 × 32 | 506.0 | 167.0 | 3.03× faster |
| Output reuse: std | 512 × 3, float64 | 15,555.0 | 5,125.0 | 3.04× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,750.0 | 4,200.0 | 3.04× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,300.0 | 2,400.0 | 3.04× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,700.0 | 2,200.0 | 3.05× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,100.0 | 2,000.0 | 3.05× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,750.0 | 900.0 | 3.06× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,750.0 | 900.0 | 3.06× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,650.0 | 2,500.0 | 3.06× faster |
| intp | scalar 3 | 213.0 | 69.5 | 3.06× faster |
| Output reuse: stack | 8 × 3, float64 | 1,720.0 | 560.0 | 3.07× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,045.0 | 340.0 | 3.07× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,000.0 | 1,300.0 | 3.08× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,000.0 | 1,300.0 | 3.08× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 650.0 | 3.08× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 16,000.0 | 5,200.0 | 3.08× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,700.0 | 2,500.0 | 3.08× faster |
| intp | scalar 1,024 | 216.0 | 70.0 | 3.09× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,900.0 | 5,150.0 | 3.09× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,400.0 | 1,100.0 | 3.09× faster |
| int64 | scalar 3 | 218.0 | 70.5 | 3.09× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,500.0 | 2,100.0 | 3.10× faster |
| all | 1,024 elements | 1,448.5 | 467.8 | 3.10× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,100.0 | 1,000.0 | 3.10× faster |
| take | 1,024 elements | 1,395.0 | 450.0 | 3.10× faster |
| matmul | 3 elements | 463.7 | 149.5 | 3.10× faster |
| flip | 1,024 elements | 346.0 | 111.5 | 3.10× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 900.0 | 3.11× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,800.0 | 900.0 | 3.11× faster |
| flip | 3 elements | 347.0 | 111.5 | 3.11× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,850.0 | 2,200.0 | 3.11× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,850.0 | 2,200.0 | 3.11× faster |
| integer pow | 1,024 elements, int64 | 1,567.6 | 501.8 | 3.12× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 5,000.0 | 1,600.0 | 3.12× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 500.0 | 160.0 | 3.12× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 500.0 | 160.0 | 3.12× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 500.0 | 160.0 | 3.12× faster |
| Output reuse: left shift | 8 × 3, int64 | 500.0 | 160.0 | 3.12× faster |
| Output reuse: right shift | 8 × 3, int64 | 500.0 | 160.0 | 3.12× faster |
| trace | 32 × 32 | 755.0 | 241.5 | 3.13× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,450.0 | 1,100.0 | 3.14× faster |
| stack | 3 elements | 1,378.3 | 438.0 | 3.15× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,100.0 | 1,300.0 | 3.15× faster |
| isneginf | 1,024 elements | 1,098.5 | 348.0 | 3.16× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 16,100.0 | 5,100.0 | 3.16× faster |
| Arguments: std correction | 512 × 3, float64 | 15,650.0 | 4,950.0 | 3.16× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,800.0 | 2,150.0 | 3.16× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,800.0 | 1,200.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,800.0 | 1,200.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| in-place floor divide | 1,024 elements | 1,900.0 | 600.0 | 3.17× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,280.0 | 720.0 | 3.17× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,500.0 | 2,050.0 | 3.17× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,700.0 | 4,950.0 | 3.17× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,300.0 | 2,300.0 | 3.17× faster |
| random.randint | 1,024 elements | 9,289.5 | 2,925.0 | 3.18× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,500.0 | 1,100.0 | 3.18× faster |
| count nonzero | 1,024 elements | 512.0 | 160.5 | 3.19× faster |
| Output reuse: sum | 512 × 3, float64 | 5,470.0 | 1,710.0 | 3.20× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,200.0 | 1,000.0 | 3.20× faster |
| trace | 1 × 3 | 744.0 | 232.0 | 3.21× faster |
| integer operator.power | 1,024 elements, int64 | 1,597.1 | 497.5 | 3.21× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,400.0 | 2,300.0 | 3.22× faster |
| array equal | 3 elements | 842.5 | 261.5 | 3.22× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 900.0 | 3.22× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 900.0 | 3.22× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,100.0 | 650.0 | 3.23× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,100.0 | 650.0 | 3.23× faster |
| Array protocol: repr | 1,024 int64 elements | 18,574.0 | 5,748.3 | 3.23× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,800.0 | 2,100.0 | 3.24× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,945.0 | 600.0 | 3.24× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,900.5 | 4,900.0 | 3.25× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,950.0 | 600.0 | 3.25× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,950.0 | 600.0 | 3.25× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,950.0 | 600.0 | 3.25× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,080.0 | 640.0 | 3.25× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,950.0 | 600.0 | 3.25× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,950.0 | 600.0 | 3.25× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,300.0 | 400.0 | 3.25× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,900.0 | 1,500.0 | 3.27× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,930.0 | 590.0 | 3.27× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,800.0 | 550.0 | 3.27× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,411.7 | 431.3 | 3.27× faster |
| linspace: dtype=float64 | 512 samples | 3,470.0 | 1,060.0 | 3.27× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,550.0 | 2,000.0 | 3.27× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 16,050.0 | 4,900.0 | 3.28× faster |
| ix  | 1,024 elements | 1,672.9 | 510.4 | 3.28× faster |
| Arguments: take clip | 8 × 3, float64 | 820.0 | 250.0 | 3.28× faster |
| positive | 1,024 elements | 642.3 | 195.6 | 3.28× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,170.0 | 660.0 | 3.29× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 850.0 | 3.29× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,800.0 | 850.0 | 3.29× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,300.0 | 1,000.0 | 3.30× faster |
| cumprod | 1,024 elements | 4,740.0 | 1,436.2 | 3.30× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 522.5 | 158.3 | 3.30× faster |
| Arguments: std dtype | 512 × 3, float64 | 15,565.0 | 4,710.0 | 3.30× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 502.7 | 151.8 | 3.31× faster |
| Arguments: index range | 8 × 3, float64 | 1,525.0 | 460.0 | 3.32× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,300.0 | 2,200.0 | 3.32× faster |
| random.rand | 3 elements | 418.5 | 126.0 | 3.32× faster |
| Output reuse: remainder | 512 × 3, float64 | 7,080.0 | 2,130.0 | 3.32× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,000.0 | 1,200.0 | 3.33× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,000.0 | 1,200.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,500.0 | 1,050.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 900.0 | 3.33× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,500.0 | 1,050.0 | 3.33× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 16,000.0 | 4,800.0 | 3.33× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,000.0 | 600.0 | 3.33× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,100.0 | 330.0 | 3.33× faster |
| Arguments: std ddof | 512 × 3, float64 | 16,560.0 | 4,965.0 | 3.34× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,270.0 | 680.0 | 3.34× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 520.7 | 155.9 | 3.34× faster |
| 2D vector addition | indexed row, tuple as left operand | 504.5 | 150.8 | 3.35× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 506.7 | 151.4 | 3.35× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,040.0 | 310.0 | 3.35× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,880.0 | 560.0 | 3.36× faster |
| Arguments: take wrap | 8 × 3, float64 | 840.0 | 250.0 | 3.36× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,185.0 | 650.0 | 3.36× faster |
| mod | 1,024 elements | 4,863.0 | 1,446.6 | 3.36× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,700.0 | 1,100.0 | 3.36× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,400.0 | 2,200.0 | 3.36× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,698.0 | 504.4 | 3.37× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,400.0 | 1,900.0 | 3.37× faster |
| Array method: prod | 1,024 elements | 1,649.5 | 489.5 | 3.37× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 800.0 | 3.38× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,890.0 | 560.0 | 3.38× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,900.0 | 1,150.0 | 3.39× faster |
| Output reuse: log10 | 512 × 3, float64 | 7,585.0 | 2,235.0 | 3.39× faster |
| squeeze | 1 × 3 | 234.5 | 69.0 | 3.40× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 500.0 | 3.40× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,700.0 | 500.0 | 3.40× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 1,700.0 | 500.0 | 3.40× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,400.0 | 1,000.0 | 3.40× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 534.8 | 157.1 | 3.40× faster |
| fliplr | 3 elements | 276.0 | 81.0 | 3.41× faster |
| ix  | 3 elements | 1,746.6 | 511.7 | 3.41× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,050.0 | 600.0 | 3.42× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,050.0 | 600.0 | 3.42× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,500.0 | 1,900.0 | 3.42× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 520.4 | 151.8 | 3.43× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,600.0 | 1,050.0 | 3.43× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,600.0 | 1,050.0 | 3.43× faster |
| 2D vector addition | indexed row, tuple as right operand | 516.7 | 150.7 | 3.43× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,130.0 | 620.0 | 3.44× faster |
| integer mod | 1,024 elements, int64 | 1,665.0 | 484.5 | 3.44× faster |
| Output reuse: round | 512 × 3, float64 | 1,015.0 | 295.0 | 3.44× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,100.0 | 900.0 | 3.44× faster |
| fliplr | 1,024 elements | 279.0 | 81.0 | 3.44× faster |
| integer remainder | 1,024 elements, int64 | 1,708.9 | 495.9 | 3.45× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,310.0 | 380.0 | 3.45× faster |
| Array method: sum | 3 elements | 385.5 | 111.7 | 3.45× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 550.0 | 3.45× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,800.0 | 1,100.0 | 3.45× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 550.0 | 3.45× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 550.0 | 3.45× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,800.0 | 1,100.0 | 3.45× faster |
| argmax | 1,024 elements | 1,054.0 | 305.0 | 3.46× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 900.0 | 260.0 | 3.46× faster |
| linalg.norm | 1,024 elements | 1,212.4 | 349.9 | 3.46× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,300.0 | 950.0 | 3.47× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,675.0 | 1,345.0 | 3.48× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 506.6 | 145.7 | 3.48× faster |
| 3D vector addition | indexed row, tuple as left operand | 527.1 | 151.3 | 3.48× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,200.0 | 1,200.0 | 3.50× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,750.0 | 500.0 | 3.50× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 800.0 | 3.50× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 800.0 | 3.50× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 800.0 | 3.50× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,100.0 | 600.0 | 3.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,500.0 | 1,000.0 | 3.50× faster |
| 3D vector addition | indexed row, tuple as right operand | 531.7 | 151.8 | 3.50× faster |
| log10 | 1,024 elements | 5,246.5 | 1,494.0 | 3.51× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 541.7 | 154.0 | 3.52× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 550.5 | 156.1 | 3.53× faster |
| frombuffer.offset | 3 elements | 411.0 | 116.5 | 3.53× faster |
| argwhere | 1,024 elements | 3,744.1 | 1,060.1 | 3.53× faster |
| Arguments: ones like shape | 8 × 3, float64 | 920.1 | 260.0 | 3.54× faster |
| squared distance | 1,024 elements | 1,326.8 | 374.8 | 3.54× faster |
| moveaxis | 1 × 3 | 2,013.0 | 568.0 | 3.54× faster |
| Output reuse: hypot | 512 × 3, float64 | 5,000.0 | 1,410.0 | 3.55× faster |
| remainder | 1,024 elements | 5,133.8 | 1,447.1 | 3.55× faster |
| Arguments: fromiter count | 512 Python integers | 6,955.0 | 1,960.0 | 3.55× faster |
| broadcast arrays | 3 elements | 930.0 | 262.0 | 3.55× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,550.0 | 1,000.0 | 3.55× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 2,850.0 | 800.0 | 3.56× faster |
| Array method: any | 1,024 elements | 845.0 | 237.0 | 3.57× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,250.0 | 350.0 | 3.57× faster |
| Arguments: clip bounds | 512 × 3, float64 | 1,790.0 | 500.0 | 3.58× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,040.0 | 290.0 | 3.59× faster |
| broadcast arrays | 1,024 elements | 928.0 | 258.5 | 3.59× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 790.0 | 220.0 | 3.59× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,780.0 | 1,330.0 | 3.59× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 16,900.0 | 4,700.0 | 3.60× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,900.0 | 1,640.0 | 3.60× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 500.0 | 3.60× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,800.0 | 500.0 | 3.60× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 500.0 | 3.60× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,800.0 | 500.0 | 3.60× faster |
| integer divide | 3 elements, int64 | 546.8 | 151.8 | 3.60× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 551.9 | 153.1 | 3.60× faster |
| fromiter | 1,024 elements | 13,476.5 | 3,738.0 | 3.61× faster |
| where | 3 elements | 510.4 | 141.3 | 3.61× faster |
| ones like | 1,024 elements | 1,073.5 | 297.0 | 3.61× faster |
| diff | 1,024 elements | 1,585.0 | 438.5 | 3.61× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 550.4 | 152.2 | 3.62× faster |
| moveaxis | 16 × 64 | 2,008.0 | 553.5 | 3.63× faster |
| integer true divide | 3 elements, int64 | 556.0 | 153.2 | 3.63× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 4,000.0 | 1,100.0 | 3.64× faster |
| Output reuse: argmin | 8 × 3, float64 | 800.0 | 220.0 | 3.64× faster |
| Output reuse: argmax | 8 × 3, float64 | 800.0 | 220.0 | 3.64× faster |
| Arguments: full like shape | 8 × 3, float64 | 910.0 | 250.0 | 3.64× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 850.0 | 3.65× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 850.0 | 3.65× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,100.0 | 850.0 | 3.65× faster |
| 2D vector addition | existing row, tuple as left operand | 430.2 | 117.9 | 3.65× faster |
| flatnonzero | 3 elements | 769.0 | 210.5 | 3.65× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,830.0 | 500.0 | 3.66× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,200.0 | 600.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 900.0 | 3.67× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,200.0 | 600.0 | 3.67× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,200.0 | 600.0 | 3.67× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,200.0 | 600.0 | 3.67× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,200.0 | 600.0 | 3.67× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 4,400.0 | 1,200.0 | 3.67× faster |
| frombuffer.offset | 1,024 elements | 430.5 | 117.0 | 3.68× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 420.5 | 114.0 | 3.69× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 556.4 | 150.8 | 3.69× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,700.0 | 1,000.0 | 3.70× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,850.0 | 500.0 | 3.70× faster |
| 2D vector subtraction | existing row, tuple as left operand | 431.6 | 116.6 | 3.70× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,265.0 | 610.0 | 3.71× faster |
| linspace: retstep=True | 512 samples | 3,235.0 | 870.0 | 3.72× faster |
| Output reuse: nanmax | 512 × 3, float64 | 9,075.0 | 2,440.0 | 3.72× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 4,100.0 | 1,100.0 | 3.73× faster |
| Arguments: searchsorted right | 512 elements | 820.0 | 220.0 | 3.73× faster |
| vecdot | 3 elements | 408.5 | 109.5 | 3.73× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 2,800.0 | 750.0 | 3.73× faster |
| identity | 32 × 32 | 1,359.5 | 364.0 | 3.73× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,500.0 | 1,200.0 | 3.75× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,250.0 | 600.0 | 3.75× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,000.0 | 800.0 | 3.75× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,000.0 | 800.0 | 3.75× faster |
| linspace: dtype=int64 | 512 samples | 4,210.0 | 1,120.0 | 3.76× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,200.0 | 850.0 | 3.76× faster |
| linspace: dtype=bool | 512 samples | 3,840.0 | 1,020.0 | 3.76× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 415.3 | 110.3 | 3.77× faster |
| where | 1,024 elements | 1,127.7 | 298.6 | 3.78× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,400.0 | 900.0 | 3.78× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,400.0 | 900.0 | 3.78× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,400.0 | 900.0 | 3.78× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,400.0 | 900.0 | 3.78× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,300.0 | 1,400.0 | 3.79× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 437.4 | 115.4 | 3.79× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,550.0 | 1,200.0 | 3.79× faster |
| 3D vector addition | existing row, tuple as right operand | 449.5 | 118.3 | 3.80× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,800.0 | 1,000.0 | 3.80× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,800.0 | 1,000.0 | 3.80× faster |
| integer operator.matmul | 3 elements, int64 | 509.9 | 134.1 | 3.80× faster |
| radians | 1,024 elements | 1,242.1 | 326.6 | 3.80× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,370.0 | 360.0 | 3.81× faster |
| 3D vector addition | existing row, tuple as left operand | 450.8 | 118.4 | 3.81× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,050.0 | 800.0 | 3.81× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,200.0 | 1,100.0 | 3.82× faster |
| Output reuse: radians | 512 × 3, float64 | 1,680.0 | 440.0 | 3.82× faster |
| meshgrid | two 32-element vectors | 7,853.5 | 2,055.5 | 3.82× faster |
| diff | 3 elements | 1,368.0 | 357.0 | 3.83× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,450.0 | 900.0 | 3.83× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,300.0 | 600.0 | 3.83× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,300.0 | 600.0 | 3.83× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 600.0 | 3.83× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,300.0 | 600.0 | 3.83× faster |
| in-place mod | 1,024 elements | 2,300.0 | 600.0 | 3.83× faster |
| 2D vector subtraction | existing row, tuple as right operand | 427.9 | 111.3 | 3.84× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,000.0 | 1,300.0 | 3.85× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,000.0 | 1,300.0 | 3.85× faster |
| deg2rad | 1,024 elements | 1,243.5 | 323.3 | 3.85× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,850.0 | 1,000.0 | 3.85× faster |
| ravel multi index | 3 elements | 657.0 | 170.5 | 3.85× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,390.0 | 360.0 | 3.86× faster |
| 2D vector addition | existing row, tuple as right operand | 452.2 | 117.1 | 3.86× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 457.6 | 118.3 | 3.87× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 6,975.0 | 1,800.0 | 3.88× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,250.0 | 580.0 | 3.88× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,500.0 | 900.0 | 3.89× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,500.0 | 900.0 | 3.89× faster |
| broadcast shapes | 1,024 elements | 877.5 | 225.5 | 3.89× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,450.0 | 1,400.0 | 3.89× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,900.0 | 1,000.0 | 3.90× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 446.1 | 114.3 | 3.90× faster |
| hstack | 1,024 elements | 1,473.4 | 377.3 | 3.91× faster |
| Output reuse: mean | 512 × 3, float64 | 6,680.0 | 1,710.0 | 3.91× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,100.0 | 3.91× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,100.0 | 3.91× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,500.0 | 1,150.0 | 3.91× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 5,500.0 | 1,400.0 | 3.93× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 5,500.0 | 1,400.0 | 3.93× faster |
| broadcast shapes | 3 elements | 887.0 | 225.5 | 3.93× faster |
| Output reuse: var | 512 × 3, float64 | 15,030.0 | 3,820.0 | 3.93× faster |
| isposinf | 1,024 elements | 1,346.0 | 342.0 | 3.94× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,875.0 | 475.0 | 3.95× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 3,950.5 | 1,000.0 | 3.95× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,025.0 | 1,270.0 | 3.96× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 451.6 | 113.5 | 3.98× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 445.0 | 111.6 | 3.99× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,400.0 | 600.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 4,400.0 | 1,100.0 | 4.00× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,000.0 | 500.0 | 4.00× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,600.0 | 1,400.0 | 4.00× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,600.0 | 900.0 | 4.00× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 600.0 | 150.0 | 4.00× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,680.0 | 420.0 | 4.00× faster |
| integer operator.true divide | 3 elements, int64 | 568.1 | 141.1 | 4.03× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 450.4 | 111.7 | 4.03× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,045.0 | 1,250.0 | 4.04× faster |
| expand dims | 1,024 elements | 1,156.5 | 286.5 | 4.04× faster |
| matmul | 1,024 elements | 927.1 | 229.2 | 4.04× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,790.0 | 440.0 | 4.07× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,700.0 | 1,400.0 | 4.07× faster |
| rad2deg | 1,024 elements | 1,250.6 | 306.6 | 4.08× faster |
| degrees | 1,024 elements | 1,250.0 | 305.9 | 4.09× faster |
| expand dims | 3 elements | 1,170.5 | 286.0 | 4.09× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 12,300.0 | 3,000.0 | 4.10× faster |
| Arguments: var correction | 512 × 3, float64 | 15,090.1 | 3,680.0 | 4.10× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,600.0 | 390.0 | 4.10× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,900.0 | 950.0 | 4.11× faster |
| identity | 2 × 2 | 1,100.5 | 268.0 | 4.11× faster |
| rollaxis | 1 × 3 | 505.5 | 123.0 | 4.11× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,700.0 | 900.0 | 4.11× faster |
| integer true divide | 1,024 elements, int64 | 1,303.9 | 317.0 | 4.11× faster |
| 3D vector subtraction | existing row, tuple as left operand | 462.1 | 112.3 | 4.11× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 30,370.0 | 7,370.0 | 4.12× faster |
| integer divide | 1,024 elements, int64 | 1,306.8 | 317.0 | 4.12× faster |
| rollaxis | 16 × 64 | 506.0 | 122.5 | 4.13× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 12,400.0 | 3,000.0 | 4.13× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 700.0 | 4.14× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 12,700.0 | 3,050.0 | 4.16× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,500.0 | 600.0 | 4.17× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,500.0 | 600.0 | 4.17× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,000.0 | 1,200.0 | 4.17× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 12,500.0 | 3,000.0 | 4.17× faster |
| unique: return index | 512 elements | 9,050.0 | 2,170.0 | 4.17× faster |
| take | 3 elements | 683.5 | 163.5 | 4.18× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,600.0 | 1,100.0 | 4.18× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 550.0 | 4.18× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 4,600.0 | 1,100.0 | 4.18× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,255.0 | 300.0 | 4.18× faster |
| Arguments: searchsorted right | 8 elements | 795.0 | 190.0 | 4.18× faster |
| Arguments: array split axis | 512 × 3, float64 | 4,210.0 | 1,005.0 | 4.19× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,100.0 | 500.0 | 4.20× faster |
| Array method: all | 3 elements | 673.5 | 160.3 | 4.20× faster |
| 3D vector subtraction | existing row, tuple as right operand | 468.6 | 111.4 | 4.21× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 30,840.1 | 7,320.0 | 4.21× faster |
| repeat | 1,024 elements | 1,870.0 | 443.0 | 4.22× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,770.0 | 890.0 | 4.24× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 3,015.0 | 710.0 | 4.25× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,100.0 | 1,200.0 | 4.25× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 10,200.0 | 2,400.0 | 4.25× faster |
| Output reuse: stack | 512 × 3, float64 | 4,755.0 | 1,110.0 | 4.28× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 3,000.0 | 700.0 | 4.29× faster |
| 2D vector cross product | pre-existing rows | 331.7 | 77.2 | 4.30× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,900.0 | 900.0 | 4.33× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,900.0 | 900.0 | 4.33× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,900.0 | 900.0 | 4.33× faster |
| Array protocol: reversed | 1,024 int64 elements | 23,033.0 | 5,311.5 | 4.34× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,910.0 | 440.0 | 4.34× faster |
| Arguments: var ddof | 512 × 3, float64 | 16,055.0 | 3,695.0 | 4.35× faster |
| Arguments: var dtype | 512 × 3, float64 | 15,085.0 | 3,470.0 | 4.35× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 10,000.0 | 2,300.0 | 4.35× faster |
| zeros like: dtype=float | 8 elements | 830.0 | 190.0 | 4.37× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,300.7 | 297.3 | 4.38× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 2,060.0 | 470.0 | 4.38× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,340.0 | 990.0 | 4.38× faster |
| cumsum | 1,024 elements | 4,423.0 | 1,007.5 | 4.39× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,550.0 | 580.0 | 4.40× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,200.0 | 500.0 | 4.40× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 27,815.0 | 6,300.0 | 4.42× faster |
| zeros like: dtype=bool | 8 elements | 840.0 | 190.0 | 4.42× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| Arguments: array split axis | 8 × 3, float64 | 4,220.0 | 950.0 | 4.44× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,000.0 | 1,350.0 | 4.44× faster |
| Output reuse: amax | 512 × 3, float64 | 8,940.0 | 2,010.0 | 4.45× faster |
| linspace: endpoint=False | 512 samples | 3,025.0 | 680.0 | 4.45× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,900.0 | 1,100.0 | 4.45× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,800.0 | 850.0 | 4.47× faster |
| zeros like: dtype=int | 8 elements | 850.0 | 190.0 | 4.47× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,330.0 | 520.0 | 4.48× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,250.0 | 500.0 | 4.50× faster |
| zeros like: dtype=bool | 512 elements | 905.0 | 200.0 | 4.53× faster |
| ptp | 1,024 elements | 1,581.0 | 348.0 | 4.54× faster |
| Output reuse: take | 512 × 3, float64 | 2,060.0 | 450.0 | 4.58× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 27,070.0 | 5,910.0 | 4.58× faster |
| Array protocol: iter | 1,024 int64 elements | 23,183.0 | 5,056.4 | 4.58× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,900.0 | 850.0 | 4.59× faster |
| array split | 1,024 elements | 4,343.0 | 945.5 | 4.59× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 500.0 | 4.60× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,300.0 | 500.0 | 4.60× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,565.0 | 340.0 | 4.60× faster |
| broadcast to | 1,024 elements | 1,583.5 | 342.5 | 4.62× faster |
| full like | 3 elements | 652.0 | 141.0 | 4.62× faster |
| unique with inverse indices | 512 elements, int64, reversed | 11,100.0 | 2,400.0 | 4.62× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,700.0 | 800.0 | 4.62× faster |
| full | 3 elements | 503.0 | 108.5 | 4.64× faster |
| dot | 3 elements | 348.4 | 74.7 | 4.66× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,200.0 | 900.0 | 4.67× faster |
| broadcast to | 3 elements | 1,646.0 | 351.5 | 4.68× faster |
| 3D vector dot product | pre-existing rows | 365.9 | 77.9 | 4.70× faster |
| Output reuse: prod | 512 × 3, float64 | 4,520.0 | 960.0 | 4.71× faster |
| around | 1,024 elements | 922.5 | 195.5 | 4.72× faster |
| interp | 1,024 elements | 3,275.0 | 692.0 | 4.73× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,890.0 | 1,030.0 | 4.75× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,800.0 | 800.0 | 4.75× faster |
| round | 1,024 elements | 884.1 | 185.0 | 4.78× faster |
| 2D vector dot product | pre-existing rows | 371.9 | 77.8 | 4.78× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 11,000.0 | 2,300.0 | 4.78× faster |
| hypot | 1,024 elements | 4,440.7 | 923.4 | 4.81× faster |
| interp | 3 elements | 548.5 | 114.0 | 4.81× faster |
| interp.unordered | 3 elements | 548.5 | 114.0 | 4.81× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,310.0 | 480.0 | 4.81× faster |
| operator.matmul | 3 elements | 443.0 | 92.0 | 4.82× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,060.0 | 220.0 | 4.82× faster |
| meshgrid | two 3-element vectors | 7,211.0 | 1,494.5 | 4.83× faster |
| clip | 1,024 elements | 1,833.5 | 379.4 | 4.83× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,465.0 | 510.0 | 4.83× faster |
| repeat | 3 elements | 637.0 | 131.0 | 4.86× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,900.0 | 800.0 | 4.88× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,900.0 | 800.0 | 4.88× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,900.0 | 800.0 | 4.88× faster |
| prod | 1,024 elements | 2,206.0 | 451.0 | 4.89× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 9,800.0 | 2,000.0 | 4.90× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,450.0 | 500.0 | 4.90× faster |
| array split | 3 elements | 3,834.5 | 781.0 | 4.91× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,400.0 | 1,300.0 | 4.92× faster |
| Output reuse: round | 8 × 3, float64 | 740.0 | 150.0 | 4.93× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,950.0 | 800.0 | 4.94× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,680.0 | 340.0 | 4.94× faster |
| operator.matmul | 1,024 elements | 870.0 | 176.0 | 4.94× faster |
| split | 1,024 elements | 4,955.0 | 1,002.0 | 4.95× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 6,200.0 | 1,250.0 | 4.96× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 10,000.0 | 2,000.0 | 5.00× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,500.0 | 500.0 | 5.00× faster |
| vecdot | 1,024 elements | 916.5 | 183.0 | 5.01× faster |
| split | 3 elements | 4,322.5 | 862.0 | 5.01× faster |
| Output reuse: logical and | 512 × 3, float64 | 1,910.0 | 380.0 | 5.03× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,365.0 | 470.0 | 5.03× faster |
| inner | 3 elements | 453.5 | 90.0 | 5.04× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,520.0 | 300.0 | 5.07× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,775.0 | 350.0 | 5.07× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 12,200.0 | 2,400.0 | 5.08× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,830.0 | 360.0 | 5.08× faster |
| inner | 1,024 elements | 882.0 | 173.0 | 5.10× faster |
| array | 1,024 elements | 19,463.0 | 3,815.4 | 5.10× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,600.0 | 900.0 | 5.11× faster |
| distance | 1,024 elements | 1,992.7 | 389.6 | 5.11× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,710.0 | 920.0 | 5.12× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,100.0 | 800.0 | 5.12× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,600.0 | 700.0 | 5.14× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,450.0 | 670.0 | 5.15× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 9,800.0 | 1,900.0 | 5.16× faster |
| amin | 1,024 elements | 1,061.8 | 205.6 | 5.16× faster |
| bincount | 1,024 elements | 1,250.0 | 241.5 | 5.18× faster |
| dot | 1,024 elements | 787.9 | 151.7 | 5.19× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 500.0 | 5.20× faster |
| zeros like: dtype=int | 512 elements | 1,040.0 | 200.0 | 5.20× faster |
| zeros like: dtype=float | 512 elements | 1,040.0 | 200.0 | 5.20× faster |
| Array method: mean | 1,024 elements | 1,582.0 | 303.5 | 5.21× faster |
| nonzero | 1,024 elements | 2,281.5 | 436.5 | 5.23× faster |
| 2D vector squared length | pre-existing rows | 381.5 | 72.8 | 5.24× faster |
| squared length | 1,024 elements | 860.1 | 163.3 | 5.27× faster |
| amax | 1,024 elements | 1,123.2 | 213.2 | 5.27× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,700.0 | 2,400.0 | 5.29× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 5,170.0 | 975.0 | 5.30× faster |
| flatnonzero | 1,024 elements | 2,615.5 | 491.0 | 5.33× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,750.0 | 700.0 | 5.36× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,750.0 | 700.0 | 5.36× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,810.0 | 710.0 | 5.37× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,300.0 | 800.0 | 5.38× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,690.0 | 500.0 | 5.38× faster |
| hstack | 3 elements | 951.2 | 176.7 | 5.38× faster |
| linalg.det | 32 × 32 | 6,804.1 | 1,245.8 | 5.46× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 3,150.0 | 570.0 | 5.53× faster |
| 3D vector squared length | pre-existing rows | 385.7 | 69.6 | 5.54× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,900.0 | 520.0 | 5.58× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,545.0 | 1,710.0 | 5.58× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,900.0 | 340.0 | 5.59× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 500.0 | 5.60× faster |
| determinant | 32 × 32 | 7,042.4 | 1,252.1 | 5.62× faster |
| squared length | 3 elements | 407.3 | 72.2 | 5.64× faster |
| Array method: mean | 3 elements | 1,381.0 | 244.5 | 5.65× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 10,200.0 | 1,800.0 | 5.67× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,360.0 | 240.0 | 5.67× faster |
| Output reuse: isneginf | 8 × 3, float64 | 850.0 | 150.0 | 5.67× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,850.0 | 500.0 | 5.70× faster |
| ones | 3 elements | 579.8 | 101.5 | 5.71× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,260.0 | 220.0 | 5.73× faster |
| Output reuse: sum | 8 × 3, float64 | 1,375.0 | 240.0 | 5.73× faster |
| Arguments: unique options | 512 elements | 17,395.0 | 3,010.0 | 5.78× faster |
| Array protocol: contains | 1,024 int64 elements | 1,248.1 | 215.6 | 5.79× faster |
| argmin | 1,024 elements | 1,053.5 | 181.0 | 5.82× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,050.0 | 180.0 | 5.83× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,110.0 | 190.0 | 5.84× faster |
| isclose | 1,024 elements | 10,212.0 | 1,741.0 | 5.87× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,700.0 | 800.0 | 5.88× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,765.0 | 470.0 | 5.88× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,060.0 | 180.0 | 5.89× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,060.0 | 180.0 | 5.89× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 10,180.0 | 1,720.0 | 5.92× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,850.0 | 480.0 | 5.94× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 10,670.0 | 1,790.0 | 5.96× faster |
| ravel multi index | 1,024 elements | 3,792.0 | 636.0 | 5.96× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,800.0 | 800.0 | 6.00× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 500.0 | 6.00× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 12,000.0 | 2,000.0 | 6.00× faster |
| unique: return index, return counts, return inverse | 512 elements | 17,840.0 | 2,965.0 | 6.02× faster |
| Output reuse: prod | 8 × 3, float64 | 1,325.0 | 220.0 | 6.02× faster |
| Output reuse: take | 8 × 3, float64 | 1,090.0 | 180.0 | 6.06× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 10,665.0 | 1,760.0 | 6.06× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,910.0 | 480.0 | 6.06× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,915.0 | 480.0 | 6.07× faster |
| Output reuse: amax | 8 × 3, float64 | 1,460.0 | 240.0 | 6.08× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 15,300.0 | 2,500.0 | 6.12× faster |
| diagflat | 32 elements | 2,550.0 | 416.5 | 6.12× faster |
| zeros like | 1,024 elements | 973.7 | 158.6 | 6.14× faster |
| Output reuse: nansum | 512 × 3, float64 | 7,815.0 | 1,270.0 | 6.15× faster |
| Output reuse: all | 8 × 3, float64 | 1,360.0 | 220.0 | 6.18× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 12,400.0 | 2,000.0 | 6.20× faster |
| Arguments: sort descending | 512 × 3, float64 | 6,945.0 | 1,120.0 | 6.20× faster |
| unique: return index | 8 elements | 2,940.0 | 470.0 | 6.26× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,280.0 | 840.0 | 6.29× faster |
| around | 3 elements | 729.5 | 116.0 | 6.29× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,070.0 | 170.0 | 6.29× faster |
| Output reuse: amin | 512 × 3, float64 | 8,940.0 | 1,420.0 | 6.30× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 12,600.0 | 2,000.0 | 6.30× faster |
| Output reuse: amin | 8 × 3, float64 | 1,450.0 | 230.0 | 6.30× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,800.0 | 600.0 | 6.33× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,800.0 | 600.0 | 6.33× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,790.0 | 280.0 | 6.39× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 7,050.0 | 1,100.0 | 6.41× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 12,200.0 | 1,900.0 | 6.42× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,285.0 | 1,130.0 | 6.45× faster |
| Arguments: argsort descending | 512 × 3, float64 | 7,250.0 | 1,120.0 | 6.47× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,950.0 | 2,000.0 | 6.48× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,900.0 | 600.0 | 6.50× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,900.0 | 600.0 | 6.50× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 11,700.0 | 1,800.0 | 6.50× faster |
| sum | 1,024 elements | 1,175.7 | 180.7 | 6.51× faster |
| Output reuse: any | 8 × 3, float64 | 1,405.0 | 215.0 | 6.53× faster |
| linspace | 1,024 elements | 3,245.4 | 494.7 | 6.56× faster |
| linspace: dtype=float64 | 8 samples | 3,020.0 | 460.0 | 6.57× faster |
| argmin | 3 elements | 779.5 | 118.5 | 6.58× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,320.0 | 200.0 | 6.60× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 7,300.0 | 1,100.0 | 6.64× faster |
| random.uniform | 3 elements | 1,086.5 | 163.5 | 6.65× faster |
| linspace: dtype=int64 | 8 samples | 3,465.0 | 520.0 | 6.66× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,000.0 | 600.0 | 6.67× faster |
| argmax | 3 elements | 780.0 | 116.5 | 6.70× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,700.0 | 550.0 | 6.73× faster |
| round | 3 elements | 694.6 | 102.1 | 6.80× faster |
| argsort | 3 elements, non-monotonic | 879.0 | 129.0 | 6.81× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 12,300.0 | 1,800.0 | 6.83× faster |
| allclose | 1,024 elements | 11,364.0 | 1,656.0 | 6.86× faster |
| searchsorted | 3 elements | 631.5 | 92.0 | 6.86× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,900.0 | 1,000.0 | 6.90× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,600.0 | 1,100.0 | 6.91× faster |
| tile | 1,024 elements | 2,255.0 | 323.0 | 6.98× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,700.0 | 1,100.0 | 7.00× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,050.0 | 150.0 | 7.00× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,340.0 | 190.0 | 7.05× faster |
| linspace: dtype=bool | 8 samples | 3,255.0 | 460.0 | 7.08× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,275.0 | 180.0 | 7.08× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,800.0 | 1,100.0 | 7.09× faster |
| outer | 3 elements | 1,100.5 | 155.0 | 7.10× faster |
| unique with inverse indices | 512 elements, float64, reversed | 12,100.0 | 1,700.0 | 7.12× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 7,150.0 | 1,000.0 | 7.15× faster |
| linspace: retstep=True | 8 samples | 2,800.0 | 390.0 | 7.18× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,795.0 | 250.0 | 7.18× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 30,570.0 | 4,230.0 | 7.23× faster |
| linspace: endpoint=False | 8 samples | 2,550.0 | 350.0 | 7.29× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,500.0 | 480.0 | 7.29× faster |
| diagflat | 3 elements | 2,282.0 | 311.5 | 7.33× faster |
| zeros like | 3 elements | 742.4 | 100.6 | 7.38× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,775.0 | 240.0 | 7.40× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 11,900.0 | 1,600.0 | 7.44× faster |
| Arguments: interp period | 8 elements | 6,185.0 | 820.0 | 7.54× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,800.0 | 900.0 | 7.56× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,800.0 | 500.0 | 7.60× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,600.0 | 1,000.0 | 7.60× faster |
| ptp | 3 elements | 1,385.0 | 182.0 | 7.61× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,900.0 | 500.0 | 7.80× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 28,370.1 | 3,630.0 | 7.82× faster |
| isneginf | 3 elements | 835.0 | 106.5 | 7.84× faster |
| cumsum | 3 elements | 1,001.0 | 127.0 | 7.88× faster |
| any | 3 elements | 1,209.5 | 153.0 | 7.91× faster |
| amax | 3 elements | 955.2 | 119.0 | 8.03× faster |
| prod | 3 elements | 956.0 | 119.0 | 8.03× faster |
| nansum | 1,024 elements, finite/NaN | 4,357.5 | 541.0 | 8.05× faster |
| cumprod | 3 elements | 1,004.3 | 124.1 | 8.09× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,300.0 | 900.0 | 8.11× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,460.0 | 180.0 | 8.11× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,900.0 | 850.0 | 8.12× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 29,830.0 | 3,660.0 | 8.15× faster |
| Output reuse: vecdot | 512 × 3, float64 | 9,530.0 | 1,160.0 | 8.22× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 14,150.0 | 1,720.0 | 8.23× faster |
| var | 1,024 elements | 5,573.5 | 669.0 | 8.33× faster |
| interp.unordered | 1,024 elements | 42,262.5 | 5,072.0 | 8.33× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,500.0 | 900.0 | 8.33× faster |
| 3D vector squared distance | pre-existing rows | 607.0 | 72.7 | 8.35× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,700.0 | 800.0 | 8.38× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 30,470.0 | 3,610.0 | 8.44× faster |
| squared distance | 3 elements | 644.0 | 76.0 | 8.47× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 29,865.0 | 3,515.0 | 8.50× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 29,720.0 | 3,495.0 | 8.50× faster |
| 2D vector squared distance | pre-existing rows | 622.2 | 72.7 | 8.56× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,890.0 | 220.0 | 8.59× faster |
| amin | 3 elements | 962.4 | 111.7 | 8.62× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,900.0 | 800.0 | 8.62× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,340.0 | 270.0 | 8.67× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,915.0 | 220.0 | 8.70× faster |
| sum | 3 elements | 1,002.2 | 114.9 | 8.72× faster |
| mean | 1,024 elements | 1,844.5 | 210.0 | 8.78× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 31,730.0 | 3,610.0 | 8.79× faster |
| std | 1,024 elements | 5,921.0 | 672.5 | 8.80× faster |
| indices | 2 × 2 | 1,681.5 | 190.0 | 8.85× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,950.0 | 220.0 | 8.86× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 6,700.0 | 750.0 | 8.93× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,300.0 | 700.0 | 9.00× faster |
| clip | 3 elements | 1,364.7 | 151.4 | 9.01× faster |
| cross | 1,024 × 3 | 17,105.0 | 1,881.7 | 9.09× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,300.0 | 800.0 | 9.12× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,300.0 | 800.0 | 9.12× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,400.0 | 700.0 | 9.14× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 31,845.1 | 3,460.0 | 9.20× faster |
| any | 1,024 elements | 1,408.5 | 152.5 | 9.24× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,355.0 | 250.0 | 9.42× faster |
| isposinf | 3 elements | 1,021.5 | 108.0 | 9.46× faster |
| roll | 1,024 elements | 4,603.0 | 484.0 | 9.51× faster |
| Output reuse: logical or | 512 × 3, float64 | 1,910.0 | 200.0 | 9.55× faster |
| interp.periodic | 3 elements | 5,540.0 | 580.0 | 9.55× faster |
| ones like | 3 elements | 1,128.5 | 118.0 | 9.56× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,770.0 | 185.0 | 9.57× faster |
| unique with inverse indices | 8 elements, float64, reversed | 6,700.0 | 700.0 | 9.57× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,700.0 | 700.0 | 9.57× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,800.0 | 700.0 | 9.71× faster |
| sin | 1,024 elements | 4,261.9 | 437.0 | 9.75× faster |
| linalg.norm | 3 elements | 767.8 | 78.6 | 9.77× faster |
| 3D vector distance | pre-existing rows | 1,052.2 | 107.2 | 9.82× faster |
| 2D vector length (norm) | pre-existing rows | 794.8 | 80.8 | 9.84× faster |
| fabs | 1,024 elements | 2,129.0 | 215.0 | 9.90× faster |
| Output reuse: any | 512 × 3, float64 | 5,150.0 | 520.0 | 9.90× faster |
| tan | 1,024 elements | 4,601.4 | 463.0 | 9.94× faster |
| all | 3 elements | 1,153.2 | 114.9 | 10.04× faster |
| cos | 1,024 elements | 4,463.7 | 440.7 | 10.13× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 6,100.0 | 600.0 | 10.17× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 8,920.0 | 870.0 | 10.25× faster |
| Output reuse: mean | 8 × 3, float64 | 2,490.0 | 240.0 | 10.38× faster |
| distance | 3 elements | 1,112.3 | 106.7 | 10.42× faster |
| 3D vector length (norm) | pre-existing rows | 832.1 | 79.5 | 10.47× faster |
| unique with inverse indices | 8 elements, int64, reversed | 6,350.0 | 600.0 | 10.58× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 19,630.5 | 1,830.5 | 10.72× faster |
| 2D vector distance | pre-existing rows | 1,106.1 | 102.3 | 10.81× faster |
| Output reuse: all | 512 × 3, float64 | 5,270.0 | 480.0 | 10.98× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 6,800.0 | 600.0 | 11.33× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,080.0 | 270.0 | 11.41× faster |
| mean | 3 elements | 1,661.0 | 145.5 | 11.42× faster |
| sort | 1,024 elements, non-monotonic, repeated | 18,711.5 | 1,632.0 | 11.47× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 2,180.0 | 190.0 | 11.47× faster |
| nansum | 3 elements, finite/NaN | 2,307.0 | 200.5 | 11.51× faster |
| determinant | 3 × 3 | 1,589.7 | 135.8 | 11.71× faster |
| Output reuse: var | 8 × 3, float64 | 5,280.0 | 450.0 | 11.73× faster |
| linalg.det | 3 × 3 | 1,607.8 | 137.0 | 11.74× faster |
| Output reuse: std | 8 × 3, float64 | 5,540.0 | 465.0 | 11.91× faster |
| linspace | 3 elements | 2,565.0 | 210.1 | 12.21× faster |
| Arguments: unique equal nan | 8 elements | 5,080.0 | 415.0 | 12.24× faster |
| unique: return counts | 8 elements | 5,345.0 | 430.0 | 12.43× faster |
| normalize | 3 elements | 1,242.1 | 99.6 | 12.47× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,925.0 | 230.0 | 12.72× faster |
| argwhere | 3 elements | 1,575.7 | 123.2 | 12.79× faster |
| 3D vector normalization | pre-existing rows | 1,186.7 | 92.1 | 12.88× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 28,415.0 | 2,160.0 | 13.16× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 28,175.0 | 2,110.0 | 13.35× faster |
| mean method: out | 512 × 4 × 3, float64 | 28,190.0 | 2,110.0 | 13.36× faster |
| 2D vector normalization | pre-existing rows | 1,249.2 | 92.9 | 13.45× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 30,320.0 | 2,250.0 | 13.48× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 30,380.0 | 2,180.0 | 13.94× faster |
| mean function: out | 512 × 4 × 3, float64 | 28,780.0 | 2,060.0 | 13.97× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 8,055.0 | 575.0 | 14.01× faster |
| random.randint | 3 elements | 2,763.5 | 197.0 | 14.03× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 30,500.0 | 2,170.0 | 14.06× faster |
| linspace: array endpoints, axis=1 | 8 samples | 8,305.0 | 590.0 | 14.08× faster |
| unique: return index, return counts, return inverse | 8 elements | 9,260.0 | 650.0 | 14.25× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,685.0 | 390.0 | 14.58× faster |
| tile | 3 elements | 1,945.0 | 130.5 | 14.90× faster |
| roll | 3 elements | 4,298.0 | 287.0 | 14.98× faster |
| linspace: array endpoints, axis=1 | 512 samples | 17,100.0 | 1,130.0 | 15.13× faster |
| Arguments: var correction | 8 × 3, float64 | 5,635.0 | 370.0 | 15.23× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 32,770.1 | 2,130.0 | 15.39× faster |
| nanmax | 3 elements, finite/NaN | 1,650.0 | 106.5 | 15.49× faster |
| Array protocol: contains | 3 int64 elements | 1,059.6 | 68.2 | 15.54× faster |
| nanmin | 3 elements, finite/NaN | 1,665.0 | 105.0 | 15.86× faster |
| Arguments: unique options | 8 elements | 9,370.0 | 590.0 | 15.88× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,625.0 | 350.0 | 16.07× faster |
| Arguments: std ddof | 8 × 3, float64 | 6,015.0 | 370.0 | 16.26× faster |
| sum method: out | 512 × 4 × 3, float64 | 26,365.1 | 1,590.0 | 16.58× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,320.0 | 320.0 | 16.62× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 26,520.0 | 1,590.0 | 16.68× faster |
| Arguments: std correction | 8 × 3, float64 | 5,935.0 | 350.0 | 16.96× faster |
| sum function: out | 512 × 4 × 3, float64 | 28,575.0 | 1,650.0 | 17.32× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 28,815.0 | 1,660.0 | 17.36× faster |
| unique | 1,024 elements | 8,724.5 | 490.6 | 17.78× faster |
| Output reuse: ptp | 512 × 3, float64 | 17,060.0 | 810.0 | 21.06× faster |
| unique | 3 elements | 5,100.0 | 235.7 | 21.64× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 19,420.0 | 680.0 | 28.56× faster |
| unique: axis=0, return index | 8 × 2 | 16,010.0 | 530.0 | 30.21× faster |
| unique: axis=0, return counts | 512 × 2 | 141,745.1 | 4,530.0 | 31.29× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 152,980.1 | 4,605.0 | 33.22× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 24,665.0 | 740.0 | 33.33× faster |
| std | 3 elements | 5,122.0 | 153.5 | 33.37× faster |
| isclose | 3 elements | 8,344.5 | 244.5 | 34.13× faster |
| unique: axis=0, return counts | 8 × 2 | 19,020.0 | 530.0 | 35.89× faster |
| unique: axis=0, return index | 512 × 2 | 146,500.1 | 3,890.0 | 37.66× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 200,860.0 | 5,060.0 | 39.70× faster |
| var | 3 elements | 4,777.5 | 116.5 | 41.01× faster |
| allclose | 3 elements | 9,515.5 | 143.0 | 66.54× faster |
| 3D vector cross product | pre-existing rows | 10,991.0 | 94.8 | 115.94× faster |
| cross | 3 elements | 11,197.0 | 95.0 | 117.86× faster |
| Array protocol: repr | 3 int64 elements | 13,662.0 | 113.0 | 120.90× faster |
| coplanar | 4 points | 13,497.0 | 52.0 | 259.56× faster |
| coplanar | 1,024 points | 736,698.2 | 977.5 | 753.66× faster |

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
