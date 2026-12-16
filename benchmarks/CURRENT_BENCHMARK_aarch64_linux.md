# nvarray full benchmark (aarch64, linux)

**2026-12-16 08:49 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1989/1997**
Median nvarray vs NumPy: **2.75× faster** · Average nvarray vs NumPy: **4.31× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| ascontiguousarray **NumPy wins** | 1,024 elements | 66.0 | 69.5 | 1.05× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 66.5 | 69.5 | 1.05× slower |
| asarray **NumPy wins** | 3 elements | 65.5 | 68.0 | 1.04× slower |
| asarray **NumPy wins** | 1,024 elements | 66.0 | 68.0 | 1.03× slower |
| Array method: tolist.rows **NumPy wins** | 1,024 × 3 float64 | 84,633.3 | 85,082.8 | 1.01× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 53.4 | 53.5 | 1.00× slower |
| Array protocol: len | 1,024 int64 elements | 53.4 | 53.4 | same speed |
| Arguments: array copy | 8 × 3, float64 | 140.0 | 140.0 | same speed |
| Array method: tobytes | 1,024 elements | 210.3 | 204.9 | 1.03× faster |
| Array method: tolist | 3 elements | 128.5 | 123.7 | 1.04× faster |
| Arguments: asarray copy | 8 × 3, float64 | 140.0 | 130.0 | 1.08× faster |
| Array method: tolist | 1,024 elements | 16,772.1 | 15,464.1 | 1.08× faster |
| Array method: tobytes | 3 elements | 96.7 | 87.4 | 1.11× faster |
| Arguments: array copy | 512 × 3, float64 | 150.0 | 135.0 | 1.11× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 71,821.2 | 64,576.1 | 1.11× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 57,172.0 | 51,262.5 | 1.12× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 76,802.2 | 68,199.1 | 1.13× faster |
| Array method: tolist.rows | 3 × 3 float64 | 218.0 | 191.5 | 1.14× faster |
| Arguments: asarray copy | 512 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,405.0 | 1,217.5 | 1.15× faster |
| Array protocol: reversed | 3 int64 elements | 268.4 | 227.8 | 1.18× faster |
| Arguments: astype copy | 8 × 3, float64 | 160.0 | 135.0 | 1.19× faster |
| Array method: reshape | 1,024 elements | 168.1 | 141.1 | 1.19× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 149.0 | 124.5 | 1.20× faster |
| Arguments: astype copy | 512 × 3, float64 | 170.0 | 140.0 | 1.21× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,296.5 | 1,065.2 | 1.22× faster |
| Array method: transpose | 3 elements | 198.0 | 158.5 | 1.25× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 500.0 | 400.0 | 1.25× faster |
| in-place power | 3 elements | 500.0 | 400.0 | 1.25× faster |
| Array method: transpose | 1,024 elements | 202.0 | 158.0 | 1.28× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| zeros | 1,024 elements | 212.4 | 163.6 | 1.30× faster |
| Output reuse: sqrt | 512 × 3, float64 | 800.0 | 610.0 | 1.31× faster |
| Array method: ravel | 1,024 elements | 113.9 | 86.2 | 1.32× faster |
| Array method: ravel | 3 elements | 114.1 | 86.1 | 1.33× faster |
| zeros | 3 elements | 135.1 | 101.7 | 1.33× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| Array method: reshape | 3 elements | 167.5 | 123.3 | 1.36× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,100.0 | 800.0 | 1.38× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 550.0 | 400.0 | 1.38× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 700.0 | 500.0 | 1.40× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 13,070.1 | 9,325.1 | 1.40× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 13,075.1 | 9,295.0 | 1.41× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 13,315.1 | 9,410.0 | 1.41× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 500.0 | 350.5 | 1.43× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,000.0 | 700.0 | 1.43× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,300.0 | 900.0 | 1.44× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 800.0 | 550.0 | 1.45× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,728.4 | 1,865.6 | 1.46× faster |
| random.seed | seed value | 1,470.5 | 1,002.5 | 1.47× faster |
| nvarray | 3 elements | 129.3 | 87.6 | 1.48× faster |
| Output reuse: radians | 8 × 3, float64 | 310.0 | 210.0 | 1.48× faster |
| sqrt | 1,024 elements | 589.0 | 395.1 | 1.49× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 900.0 | 600.0 | 1.50× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 750.0 | 500.0 | 1.50× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,050.0 | 700.0 | 1.50× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,400.0 | 1,600.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 600.0 | 400.0 | 1.50× faster |
| nvarray | 1,024 elements | 205.0 | 136.3 | 1.50× faster |
| Output reuse: hypot | 512 × 3, float64 | 4,990.0 | 3,310.1 | 1.51× faster |
| empty | 3 elements | 131.7 | 86.9 | 1.52× faster |
| Output reuse: isfinite | 512 × 3, float64 | 440.0 | 290.0 | 1.52× faster |
| integer less equal | 1,024 elements, int64 | 396.2 | 260.4 | 1.52× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 2,100.0 | 1.52× faster |
| random.rand | 1,024 elements | 3,794.5 | 2,489.0 | 1.52× faster |
| float64 | scalar 3 | 123.5 | 80.5 | 1.53× faster |
| float64 | scalar 1,024 | 124.0 | 80.0 | 1.55× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,400.0 | 900.0 | 1.56× faster |
| Output reuse: multiply | 512 × 3, float64 | 640.0 | 410.0 | 1.56× faster |
| iterable | 3 elements | 110.5 | 70.5 | 1.57× faster |
| arctan | 1,024 elements | 3,437.0 | 2,188.5 | 1.57× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 2,100.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 700.0 | 1.57× faster |
| Output reuse: arctan | 512 × 3, float64 | 4,970.1 | 3,160.0 | 1.57× faster |
| Array method: all | 1,024 elements | 791.6 | 501.7 | 1.58× faster |
| empty | 1,024 elements | 159.9 | 101.1 | 1.58× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,825.1 | 3,680.0 | 1.58× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 950.0 | 600.0 | 1.58× faster |
| Output reuse: add | 512 × 3, float64 | 650.0 | 410.0 | 1.59× faster |
| Output reuse: subtract | 512 × 3, float64 | 650.0 | 410.0 | 1.59× faster |
| greater equal | 1,024 elements | 406.5 | 256.4 | 1.59× faster |
| iterable | 1,024 elements | 111.0 | 70.0 | 1.59× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 5,840.0 | 3,680.0 | 1.59× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 14,700.0 | 9,200.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 800.0 | 500.0 | 1.60× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| sqrt out | 512 elements | 480.0 | 300.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 800.0 | 500.0 | 1.60× faster |
| Output reuse: degrees | 8 × 3, float64 | 320.0 | 200.0 | 1.60× faster |
| fmin.different | 1,024 elements | 420.0 | 262.0 | 1.60× faster |
| Output reuse: isnan | 512 × 3, float64 | 450.0 | 280.0 | 1.61× faster |
| indices | 32 × 32 | 2,323.5 | 1,445.5 | 1.61× faster |
| multiply | 1,024 elements | 463.0 | 287.8 | 1.61× faster |
| integer greater equal | 1,024 elements, int64 | 399.7 | 247.1 | 1.62× faster |
| deg2rad | 3 elements | 220.1 | 135.8 | 1.62× faster |
| integer equal | 1,024 elements, int64 | 401.7 | 247.7 | 1.62× faster |
| array | 3 elements | 215.1 | 132.6 | 1.62× faster |
| fmin | 1,024 elements | 449.5 | 277.0 | 1.62× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,300.0 | 800.0 | 1.62× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,300.0 | 800.0 | 1.62× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| integer less | 1,024 elements, int64 | 401.4 | 246.8 | 1.63× faster |
| integer greater | 1,024 elements, int64 | 402.3 | 246.8 | 1.63× faster |
| integer subtract | 1,024 elements, int64 | 476.6 | 292.0 | 1.63× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 550.0 | 1.64× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 360.0 | 220.0 | 1.64× faster |
| floor divide | 1,024 elements | 4,877.4 | 2,972.8 | 1.64× faster |
| less | 1,024 elements | 407.4 | 248.3 | 1.64× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,150.0 | 700.0 | 1.64× faster |
| Output reuse: isinf | 512 × 3, float64 | 460.0 | 280.0 | 1.64× faster |
| equal | 1,024 elements | 405.7 | 246.8 | 1.64× faster |
| less equal | 1,024 elements | 405.7 | 246.8 | 1.64× faster |
| isinf | 1,024 elements | 370.0 | 225.0 | 1.64× faster |
| Array method: copy | 1,024 elements | 315.9 | 191.7 | 1.65× faster |
| Arguments: empty like shape | 8 × 3, float64 | 330.0 | 200.0 | 1.65× faster |
| trunc | 3 elements | 240.5 | 145.5 | 1.65× faster |
| isnan | 1,024 elements | 369.5 | 223.5 | 1.65× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,800.0 | 2,900.0 | 1.66× faster |
| fmax | 1,024 elements | 471.0 | 284.0 | 1.66× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,300.0 | 5,600.0 | 1.66× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,300.0 | 5,600.0 | 1.66× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,500.0 | 900.0 | 1.67× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,000.0 | 600.0 | 1.67× faster |
| greater | 1,024 elements | 414.0 | 247.6 | 1.67× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,850.0 | 2,900.0 | 1.67× faster |
| bitwise and | 1,024 elements | 503.3 | 300.1 | 1.68× faster |
| integer multiply | 1,024 elements, int64 | 615.2 | 366.8 | 1.68× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 9,400.0 | 5,600.5 | 1.68× faster |
| Output reuse: trunc | 512 × 3, float64 | 470.0 | 280.0 | 1.68× faster |
| Output reuse: floor | 512 × 3, float64 | 470.0 | 280.0 | 1.68× faster |
| Output reuse: square | 512 × 3, float64 | 470.0 | 280.0 | 1.68× faster |
| Output reuse: maximum | 512 × 3, float64 | 840.1 | 500.0 | 1.68× faster |
| Array method: flatten | 1,024 elements | 322.9 | 192.1 | 1.68× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 370.0 | 220.0 | 1.68× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,350.0 | 800.0 | 1.69× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,350.0 | 800.0 | 1.69× faster |
| arcsinh | 1,024 elements | 6,850.5 | 4,055.0 | 1.69× faster |
| mod | 3 elements | 250.0 | 147.9 | 1.69× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 650.0 | 1.69× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 650.0 | 1.69× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 1,300.0 | 1.69× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 1,300.0 | 1.69× faster |
| Output reuse: square | 8 × 3, float64 | 290.0 | 170.0 | 1.71× faster |
| Output reuse: minimum | 512 × 3, float64 | 845.0 | 495.0 | 1.71× faster |
| remainder | 3 elements | 250.7 | 146.8 | 1.71× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,050.0 | 1,200.0 | 1.71× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 9,400.0 | 5,500.0 | 1.71× faster |
| Output reuse: rint | 512 × 3, float64 | 470.0 | 275.0 | 1.71× faster |
| integer operator.greater | 1,024 elements, int64 | 424.9 | 248.5 | 1.71× faster |
| integer operator.subtract | 1,024 elements, int64 | 489.8 | 286.4 | 1.71× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 512.8 | 299.6 | 1.71× faster |
| fabs | 3 elements | 236.5 | 138.0 | 1.71× faster |
| concatenate | 1,024 elements | 671.0 | 391.5 | 1.71× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| Arguments: empty like shape | 512 × 3, float64 | 360.0 | 210.0 | 1.71× faster |
| Output reuse: arctan | 8 × 3, float64 | 360.0 | 210.0 | 1.71× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,100.0 | 5,300.0 | 1.72× faster |
| Array method: copy | 3 elements | 172.0 | 100.1 | 1.72× faster |
| Output reuse: divide | 512 × 3, float64 | 705.0 | 410.0 | 1.72× faster |
| integer operator.less equal | 1,024 elements, int64 | 428.2 | 248.6 | 1.72× faster |
| trunc | 1,024 elements | 385.0 | 223.5 | 1.72× faster |
| integer operator.less | 1,024 elements, int64 | 453.9 | 263.4 | 1.72× faster |
| Array protocol: unpickle | 3 int64 elements | 2,456.2 | 1,424.5 | 1.72× faster |
| sin out | 8 elements | 320.0 | 185.0 | 1.73× faster |
| Array method: flatten | 3 elements | 174.7 | 100.9 | 1.73× faster |
| integer operator.equal | 1,024 elements, int64 | 431.7 | 248.9 | 1.73× faster |
| radians | 3 elements | 232.5 | 133.9 | 1.74× faster |
| Output reuse: ceil | 512 × 3, float64 | 470.0 | 270.0 | 1.74× faster |
| Output reuse: abs | 512 × 3, float64 | 480.0 | 275.0 | 1.75× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,050.0 | 600.0 | 1.75× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,050.0 | 600.0 | 1.75× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,050.0 | 600.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 700.0 | 400.0 | 1.75× faster |
| Arguments: tobytes order | 8 × 3, float64 | 280.0 | 160.0 | 1.75× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 595.0 | 340.0 | 1.75× faster |
| operator.xor | 1,024 elements | 487.7 | 278.6 | 1.75× faster |
| fromiter | 3 elements | 431.0 | 245.5 | 1.76× faster |
| integer not equal | 1,024 elements, int64 | 436.1 | 247.1 | 1.76× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 10,540.1 | 5,970.1 | 1.77× faster |
| integer operator.greater equal | 1,024 elements, int64 | 439.0 | 248.3 | 1.77× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,167.9 | 2,356.2 | 1.77× faster |
| fmax | 3 elements | 269.0 | 152.0 | 1.77× faster |
| Arguments: bincount weights | 512 elements | 940.0 | 530.0 | 1.77× faster |
| integer operator.multiply | 1,024 elements, int64 | 641.7 | 361.7 | 1.77× faster |
| Output reuse: divmod | 8 × 3, float64 | 800.0 | 450.0 | 1.78× faster |
| fmin | 3 elements | 266.5 | 149.5 | 1.78× faster |
| integer minimum | 1,024 elements, int64 | 430.3 | 241.3 | 1.78× faster |
| concatenate | 3 elements | 375.0 | 210.0 | 1.79× faster |
| bitwise xor | 1,024 elements | 499.0 | 279.1 | 1.79× faster |
| arcsinh | 3 elements | 253.5 | 141.5 | 1.79× faster |
| rad2deg | 3 elements | 220.2 | 122.9 | 1.79× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 11,300.0 | 6,300.0 | 1.79× faster |
| rint | 1,024 elements | 404.0 | 225.0 | 1.80× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 485.0 | 270.0 | 1.80× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,330.0 | 740.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 900.0 | 500.0 | 1.80× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 500.0 | 1.80× faster |
| in-place power | 1,024 elements | 900.0 | 500.0 | 1.80× faster |
| Output reuse: tan | 512 × 3, float64 | 5,820.0 | 3,230.0 | 1.80× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 705.0 | 390.0 | 1.81× faster |
| not equal | 1,024 elements | 449.3 | 247.8 | 1.81× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,000.0 | 2,200.0 | 1.82× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,000.0 | 550.0 | 1.82× faster |
| Output reuse: log1p | 8 × 3, float64 | 400.0 | 220.0 | 1.82× faster |
| sinh | 3 elements | 250.0 | 137.5 | 1.82× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,970.0 | 1,080.0 | 1.82× faster |
| exp | 1,024 elements | 3,374.0 | 1,846.5 | 1.83× faster |
| Output reuse: exp | 512 × 3, float64 | 4,610.0 | 2,520.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 600.5 | 1.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,650.0 | 900.0 | 1.83× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| divide | 1,024 elements | 458.1 | 249.4 | 1.84× faster |
| arctan2 | 3 elements | 271.4 | 147.7 | 1.84× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,305.0 | 710.0 | 1.84× faster |
| Arguments: fromiter count | 8 Python integers | 570.0 | 310.0 | 1.84× faster |
| Output reuse: concatenate | 8 × 3, float64 | 570.0 | 310.0 | 1.84× faster |
| ndim | 3 elements | 160.0 | 87.0 | 1.84× faster |
| empty like | 3 elements | 208.0 | 113.0 | 1.84× faster |
| log10 | 3 elements | 245.0 | 133.0 | 1.84× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 514.7 | 279.4 | 1.84× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 590.0 | 320.0 | 1.84× faster |
| logical or | 1,024 elements | 765.8 | 415.3 | 1.84× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 650.0 | 1.85× faster |
| ndim | 1,024 elements | 160.0 | 86.5 | 1.85× faster |
| Output reuse: negative | 512 × 3, float64 | 500.0 | 270.0 | 1.85× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,520.0 | 820.0 | 1.85× faster |
| integer operator.not equal | 1,024 elements, int64 | 462.3 | 249.3 | 1.85× faster |
| true divide | 1,024 elements | 460.9 | 248.3 | 1.86× faster |
| divide | 3 elements | 238.6 | 128.5 | 1.86× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,300.0 | 700.0 | 1.86× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| integer maximum | 1,024 elements, int64 | 427.6 | 229.9 | 1.86× faster |
| logical and | 1,024 elements | 761.1 | 408.9 | 1.86× faster |
| Output reuse: signbit | 512 × 3, float64 | 410.0 | 220.0 | 1.86× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 9,700.0 | 5,200.0 | 1.87× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,700.0 | 5,200.0 | 1.87× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,700.0 | 5,200.0 | 1.87× faster |
| Arguments: take clip | 512 × 3, float64 | 1,870.0 | 1,000.0 | 1.87× faster |
| Output reuse: sqrt | 8 × 3, float64 | 290.0 | 155.0 | 1.87× faster |
| copy | 1,024 elements | 458.0 | 244.5 | 1.87× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 9,650.0 | 5,150.0 | 1.87× faster |
| rint | 3 elements | 246.5 | 131.5 | 1.87× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 750.0 | 400.0 | 1.88× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,500.0 | 800.0 | 1.88× faster |
| Output reuse: ceil | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| Output reuse: logical not | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| true divide | 3 elements | 242.2 | 129.1 | 1.88× faster |
| bitwise or | 1,024 elements | 524.7 | 279.2 | 1.88× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 9,600.0 | 5,100.0 | 1.88× faster |
| Output reuse: fmax | 512 × 3, float64 | 830.0 | 440.0 | 1.89× faster |
| arcsin | 3 elements | 244.5 | 129.5 | 1.89× faster |
| degrees | 3 elements | 220.5 | 116.7 | 1.89× faster |
| fmin.different | 3 elements | 239.5 | 126.5 | 1.89× faster |
| Output reuse: exp | 8 × 3, float64 | 360.0 | 190.0 | 1.89× faster |
| unique: return counts | 512 elements | 7,255.1 | 3,820.0 | 1.90× faster |
| subtract | 1,024 elements | 435.5 | 229.3 | 1.90× faster |
| random.uniform | 1,024 elements | 4,836.0 | 2,545.5 | 1.90× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 950.0 | 500.0 | 1.90× faster |
| Arguments: bincount weights | 8 elements | 380.0 | 200.0 | 1.90× faster |
| Output reuse: expm1 | 8 × 3, float64 | 380.0 | 200.0 | 1.90× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,900.0 | 2,050.0 | 1.90× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 390.0 | 205.0 | 1.90× faster |
| Output reuse: less equal | 512 × 3, float64 | 590.0 | 310.0 | 1.90× faster |
| integer add | 3 elements, int64 | 247.1 | 129.7 | 1.91× faster |
| expm1 | 3 elements | 245.0 | 128.5 | 1.91× faster |
| frombuffer.writable | 1,024 elements | 184.0 | 96.5 | 1.91× faster |
| where(condition): 1d | 8 elements | 305.1 | 160.0 | 1.91× faster |
| exp | 3 elements | 249.0 | 130.5 | 1.91× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,100.0 | 1,100.0 | 1.91× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,100.0 | 1,100.0 | 1.91× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,100.0 | 1,100.0 | 1.91× faster |
| Arguments: transpose axes | 8 × 3, float64 | 420.0 | 220.0 | 1.91× faster |
| log2 | 3 elements | 239.5 | 125.0 | 1.92× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,150.0 | 600.0 | 1.92× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,150.0 | 600.0 | 1.92× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 690.0 | 360.0 | 1.92× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,150.5 | 600.0 | 1.92× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,150.5 | 600.0 | 1.92× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,250.0 | 1.92× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 845.0 | 440.0 | 1.92× faster |
| Output reuse: fmin | 512 × 3, float64 | 845.0 | 440.0 | 1.92× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,300.0 | 1.92× faster |
| square | 1,024 elements | 391.0 | 203.0 | 1.93× faster |
| log1p | 3 elements | 250.5 | 130.0 | 1.93× faster |
| floor divide | 3 elements | 251.5 | 130.3 | 1.93× faster |
| log | 3 elements | 240.5 | 124.5 | 1.93× faster |
| sqrt out | 8 elements | 290.0 | 150.0 | 1.93× faster |
| Output reuse: floor | 8 × 3, float64 | 290.0 | 150.0 | 1.93× faster |
| Output reuse: equal | 512 × 3, float64 | 600.0 | 310.0 | 1.94× faster |
| Output reuse: clip | 512 × 3, float64 | 1,820.0 | 940.0 | 1.94× faster |
| arctan | 3 elements | 245.0 | 126.5 | 1.94× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 1,600.0 | 1.94× faster |
| Output reuse: sign | 512 × 3, float64 | 970.0 | 500.0 | 1.94× faster |
| integer multiply | 3 elements, int64 | 241.4 | 124.3 | 1.94× faster |
| frombuffer.writable | 3 elements | 185.5 | 95.5 | 1.94× faster |
| expm1 | 1,024 elements | 3,858.0 | 1,981.5 | 1.95× faster |
| Output reuse: log2 | 8 × 3, float64 | 370.0 | 190.0 | 1.95× faster |
| Output reuse: cos | 8 × 3, float64 | 380.0 | 195.0 | 1.95× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 390.0 | 200.0 | 1.95× faster |
| Output reuse: tan | 8 × 3, float64 | 390.0 | 200.0 | 1.95× faster |
| Output reuse: arccos | 8 × 3, float64 | 390.0 | 200.0 | 1.95× faster |
| Output reuse: arcsin | 8 × 3, float64 | 390.0 | 200.0 | 1.95× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 920.0 | 470.0 | 1.96× faster |
| column stack | 1,024 elements | 1,643.0 | 839.0 | 1.96× faster |
| squeeze | 1 × 16 × 64 | 237.5 | 121.0 | 1.96× faster |
| integer negative | 1,024 elements, int64 | 365.6 | 186.1 | 1.96× faster |
| Output reuse: rint | 8 × 3, float64 | 295.0 | 150.0 | 1.97× faster |
| Output reuse: less | 512 × 3, float64 | 610.0 | 310.0 | 1.97× faster |
| Output reuse: greater | 512 × 3, float64 | 610.0 | 310.0 | 1.97× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 367.0 | 186.5 | 1.97× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 12,400.0 | 6,300.0 | 1.97× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,150.0 | 1,600.0 | 1.97× faster |
| Output reuse: sign | 8 × 3, float64 | 315.0 | 160.0 | 1.97× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 15,200.0 | 7,700.0 | 1.97× faster |
| Output reuse: floor divide | 8 × 3, float64 | 515.0 | 260.0 | 1.98× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,340.0 | 3,690.0 | 1.99× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 245.7 | 123.4 | 1.99× faster |
| integer divmod | 3 elements, int64 | 537.7 | 269.9 | 1.99× faster |
| integer subtract | 3 elements, int64 | 248.9 | 124.7 | 2.00× faster |
| Array method: astype | 3 elements | 232.6 | 116.5 | 2.00× faster |
| operator.divmod | 3 elements | 565.5 | 282.9 | 2.00× faster |
| logical xor | 3 elements | 244.7 | 122.4 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,200.0 | 600.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,200.0 | 1,600.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,200.0 | 1,600.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 550.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 600.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 550.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,000.0 | 500.0 | 2.00× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,000.0 | 500.0 | 2.00× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 550.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 550.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,000.0 | 500.0 | 2.00× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 800.0 | 400.0 | 2.00× faster |
| in-place floor divide | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise and | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise and | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| in-place bitwise or | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise or | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| in-place bitwise xor | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise xor | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| in-place left shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place left shift | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| in-place right shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place right shift | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 660.0 | 330.0 | 2.00× faster |
| Output reuse: negative | 8 × 3, float64 | 300.0 | 150.0 | 2.00× faster |
| Output reuse: positive | 8 × 3, float64 | 300.0 | 150.0 | 2.00× faster |
| Output reuse: log | 8 × 3, float64 | 380.0 | 190.0 | 2.00× faster |
| Output reuse: trunc | 8 × 3, float64 | 300.0 | 150.0 | 2.00× faster |
| Output reuse: isnan | 8 × 3, float64 | 300.0 | 150.0 | 2.00× faster |
| Output reuse: signbit | 8 × 3, float64 | 300.0 | 150.0 | 2.00× faster |
| Output reuse: greater equal | 512 × 3, float64 | 620.0 | 310.0 | 2.00× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 780.0 | 390.0 | 2.00× faster |
| copy | 3 elements | 297.0 | 148.5 | 2.00× faster |
| logical not | 1,024 elements | 679.3 | 339.3 | 2.00× faster |
| where(condition): 1d | 512 elements | 1,140.0 | 565.0 | 2.02× faster |
| minimum | 1,024 elements | 432.8 | 214.5 | 2.02× faster |
| add | 1,024 elements | 441.0 | 218.5 | 2.02× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,250.0 | 2,600.0 | 2.02× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,250.0 | 2,600.0 | 2.02× faster |
| Array method: max | 1,024 elements | 453.7 | 224.2 | 2.02× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 20,750.5 | 10,250.0 | 2.02× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 790.0 | 390.0 | 2.03× faster |
| maximum | 1,024 elements | 438.3 | 216.2 | 2.03× faster |
| Output reuse: abs | 8 × 3, float64 | 305.0 | 150.0 | 2.03× faster |
| Array method: min | 1,024 elements | 455.7 | 224.1 | 2.03× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,850.0 | 1,400.0 | 2.04× faster |
| Output reuse: remainder | 8 × 3, float64 | 510.0 | 250.0 | 2.04× faster |
| 3D vector component-wise division | pre-existing rows | 261.2 | 127.9 | 2.04× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 13,900.0 | 6,800.0 | 2.04× faster |
| Arguments: transpose axes | 512 × 3, float64 | 430.0 | 210.0 | 2.05× faster |
| Array protocol: pickle | 3 int64 elements | 3,802.0 | 1,853.6 | 2.05× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 800.0 | 390.0 | 2.05× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 390.0 | 190.0 | 2.05× faster |
| Output reuse: sin | 8 × 3, float64 | 390.0 | 190.0 | 2.05× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 905.0 | 440.0 | 2.06× faster |
| integer pow | 3 elements, int64 | 241.1 | 117.0 | 2.06× faster |
| integer power | 3 elements, int64 | 240.1 | 116.5 | 2.06× faster |
| empty like | 1,024 elements | 234.0 | 113.5 | 2.06× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,100.0 | 1,500.0 | 2.07× faster |
| Output reuse: isinf | 8 × 3, float64 | 310.0 | 150.0 | 2.07× faster |
| Output reuse: isfinite | 8 × 3, float64 | 310.0 | 150.0 | 2.07× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,220.1 | 590.0 | 2.07× faster |
| integer floor divide | 3 elements, int64 | 240.0 | 116.0 | 2.07× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 1,400.0 | 2.07× faster |
| isfinite | 1,024 elements | 354.5 | 171.0 | 2.07× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 560.0 | 270.0 | 2.07× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,300.0 | 2.08× faster |
| Arguments: astype dtype | 8 × 3, float64 | 270.0 | 130.0 | 2.08× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,250.0 | 600.0 | 2.08× faster |
| 2D vector component-wise division | pre-existing rows | 263.2 | 126.3 | 2.08× faster |
| Output reuse: power | 512 × 3, float64 | 10,135.0 | 4,850.0 | 2.09× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 1,100.0 | 2.09× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 1,100.0 | 2.09× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 1,100.0 | 2.09× faster |
| log1p | 1,024 elements | 5,639.5 | 2,690.5 | 2.10× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,050.0 | 500.0 | 2.10× faster |
| right shift | 3 elements | 244.5 | 116.3 | 2.10× faster |
| Output reuse: expm1 | 512 × 3, float64 | 5,845.1 | 2,780.0 | 2.10× faster |
| logical or | 3 elements | 253.8 | 120.7 | 2.10× faster |
| sign | 1,024 elements | 708.7 | 336.9 | 2.10× faster |
| copysign | 1,024 elements | 707.5 | 336.0 | 2.11× faster |
| signbit | 1,024 elements | 338.5 | 160.5 | 2.11× faster |
| left shift | 3 elements | 244.4 | 115.8 | 2.11× faster |
| Arguments: astype dtype | 512 × 3, float64 | 570.0 | 270.0 | 2.11× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,700.0 | 800.0 | 2.12× faster |
| not equal | 3 elements | 250.2 | 117.4 | 2.13× faster |
| Output reuse: fabs | 8 × 3, float64 | 320.0 | 150.0 | 2.13× faster |
| square | 3 elements | 239.5 | 112.0 | 2.14× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 10,700.0 | 5,000.0 | 2.14× faster |
| Output reuse: sinh | 8 × 3, float64 | 450.0 | 210.0 | 2.14× faster |
| Output reuse: invert | 8 × 3, int64 | 300.0 | 140.0 | 2.14× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 890.0 | 415.0 | 2.14× faster |
| Output reuse: invert | 512 × 3, int64 | 580.0 | 270.0 | 2.15× faster |
| integer negative | 3 elements, int64 | 218.6 | 101.6 | 2.15× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,300.0 | 2.15× faster |
| size | 1,024 elements | 196.0 | 91.0 | 2.15× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,510.0 | 700.0 | 2.16× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 410.0 | 190.0 | 2.16× faster |
| bitwise or | 3 elements | 259.5 | 120.2 | 2.16× faster |
| bitwise xor | 3 elements | 241.2 | 111.6 | 2.16× faster |
| Output reuse: not equal | 512 × 3, float64 | 670.0 | 310.0 | 2.16× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,060.0 | 490.0 | 2.16× faster |
| floor | 1,024 elements | 372.8 | 172.2 | 2.16× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| hypot | 3 elements | 247.2 | 113.9 | 2.17× faster |
| isscalar | 3 elements | 532.0 | 245.0 | 2.17× faster |
| signbit | 3 elements | 241.5 | 111.0 | 2.18× faster |
| isscalar | 1,024 elements | 533.5 | 245.0 | 2.18× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,200.0 | 550.0 | 2.18× faster |
| where(condition): 2d | 8 × 2 | 480.0 | 220.0 | 2.18× faster |
| abs | 1,024 elements | 391.9 | 179.6 | 2.18× faster |
| integer operator.multiply | 3 elements, int64 | 264.5 | 121.0 | 2.19× faster |
| integer mod | 3 elements, int64 | 242.3 | 110.8 | 2.19× faster |
| sin | 3 elements | 224.0 | 102.4 | 2.19× faster |
| absolute | 1,024 elements | 398.6 | 182.2 | 2.19× faster |
| integer less | 3 elements, int64 | 241.7 | 110.4 | 2.19× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,410.0 | 1,100.0 | 2.19× faster |
| isnan | 3 elements | 244.5 | 111.5 | 2.19× faster |
| isfinite | 3 elements | 244.0 | 111.0 | 2.20× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,100.0 | 500.0 | 2.20× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| Output reuse: fmax | 8 × 3, float64 | 440.0 | 200.0 | 2.20× faster |
| Output reuse: fmin | 8 × 3, float64 | 440.0 | 200.0 | 2.20× faster |
| integer maximum | 3 elements, int64 | 240.8 | 109.3 | 2.20× faster |
| isinf | 3 elements | 247.0 | 112.0 | 2.21× faster |
| integer minimum | 3 elements, int64 | 241.5 | 109.5 | 2.21× faster |
| interp.periodic | 1,024 elements | 24,727.2 | 11,201.6 | 2.21× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,100.0 | 950.0 | 2.21× faster |
| Output reuse: log10 | 8 × 3, float64 | 420.0 | 190.0 | 2.21× faster |
| Output reuse: divide | 8 × 3, float64 | 420.0 | 190.0 | 2.21× faster |
| size | 3 elements | 197.0 | 89.0 | 2.21× faster |
| less equal | 3 elements | 248.9 | 112.4 | 2.21× faster |
| Output reuse: cos | 512 × 3, float64 | 5,520.1 | 2,490.1 | 2.22× faster |
| ceil | 1,024 elements | 380.5 | 171.6 | 2.22× faster |
| Output reuse: hypot | 8 × 3, float64 | 510.0 | 230.0 | 2.22× faster |
| greater equal | 3 elements | 248.6 | 111.9 | 2.22× faster |
| integer remainder | 3 elements, int64 | 253.3 | 114.0 | 2.22× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,350.0 | 2.22× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,000.0 | 450.0 | 2.22× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,000.0 | 450.0 | 2.22× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,000.0 | 450.0 | 2.22× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,000.0 | 450.0 | 2.22× faster |
| integer equal | 3 elements, int64 | 242.7 | 109.0 | 2.23× faster |
| integer less equal | 3 elements, int64 | 242.7 | 109.0 | 2.23× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,700.5 | 4,800.0 | 2.23× faster |
| integer not equal | 3 elements, int64 | 243.1 | 109.0 | 2.23× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,900.0 | 1,300.0 | 2.23× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 21,000.0 | 9,400.0 | 2.23× faster |
| cos | 3 elements | 225.2 | 100.7 | 2.24× faster |
| Output reuse: copysign | 8 × 3, float64 | 425.0 | 190.0 | 2.24× faster |
| right shift | 1,024 elements | 552.4 | 246.9 | 2.24× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,240.0 | 1,000.0 | 2.24× faster |
| greater | 3 elements | 249.2 | 111.2 | 2.24× faster |
| left shift | 1,024 elements | 516.7 | 230.5 | 2.24× faster |
| equal | 3 elements | 247.9 | 110.5 | 2.24× faster |
| vstack | 1,024 elements | 1,593.0 | 709.5 | 2.25× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| bitwise and | 3 elements | 268.0 | 119.0 | 2.25× faster |
| arccos | 3 elements | 236.7 | 105.1 | 2.25× faster |
| arcsin | 1,024 elements | 4,096.5 | 1,818.0 | 2.25× faster |
| integer operator.add | 3 elements, int64 | 278.3 | 123.5 | 2.25× faster |
| integer greater equal | 3 elements, int64 | 244.6 | 108.3 | 2.26× faster |
| integer operator.negative | 1,024 elements, int64 | 410.3 | 181.5 | 2.26× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 2,950.0 | 1,300.0 | 2.27× faster |
| Output reuse: power | 8 × 3, float64 | 590.0 | 260.0 | 2.27× faster |
| logical and | 3 elements | 254.2 | 111.9 | 2.27× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,700.0 | 4,700.0 | 2.28× faster |
| sign | 3 elements | 223.1 | 97.9 | 2.28× faster |
| minimum | 3 elements | 247.3 | 108.5 | 2.28× faster |
| maximum | 3 elements | 246.3 | 108.0 | 2.28× faster |
| integer add | 1,024 elements, int64 | 484.5 | 212.4 | 2.28× faster |
| integer operator.power | 3 elements, int64 | 262.6 | 115.1 | 2.28× faster |
| tan | 3 elements | 228.3 | 99.9 | 2.29× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 13,500.0 | 5,900.0 | 2.29× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,300.0 | 4,500.0 | 2.29× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,300.0 | 4,500.0 | 2.29× faster |
| power | 1,024 elements | 6,814.8 | 2,970.4 | 2.29× faster |
| Array method: astype | 1,024 elements | 484.2 | 210.8 | 2.30× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,150.0 | 500.0 | 2.30× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,150.0 | 500.0 | 2.30× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 1,000.0 | 2.30× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,070.0 | 465.0 | 2.30× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,800.0 | 1,650.0 | 2.30× faster |
| atleast 1d | 3 elements | 205.0 | 89.0 | 2.30× faster |
| positive | 3 elements | 221.0 | 95.9 | 2.30× faster |
| reshape | 1,024 elements | 496.0 | 215.0 | 2.31× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 3,000.0 | 1,300.0 | 2.31× faster |
| copysign | 3 elements | 258.5 | 112.0 | 2.31× faster |
| integer positive | 3 elements, int64 | 216.5 | 93.8 | 2.31× faster |
| integer positive | 1,024 elements, int64 | 435.1 | 188.4 | 2.31× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,600.0 | 2.31× faster |
| bincount | 3 elements | 243.0 | 105.0 | 2.31× faster |
| operator.right shift | 1,024 elements | 567.0 | 244.3 | 2.32× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 19,300.5 | 8,300.0 | 2.33× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,560.0 | 670.0 | 2.33× faster |
| integer operator.not equal | 3 elements, int64 | 265.5 | 113.9 | 2.33× faster |
| bitwise not | 3 elements | 223.0 | 95.6 | 2.33× faster |
| invert | 3 elements | 222.6 | 95.4 | 2.33× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,100.0 | 900.0 | 2.33× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,100.0 | 900.0 | 2.33× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 900.0 | 2.33× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,100.0 | 900.0 | 2.33× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| operator.left shift | 1,024 elements | 528.7 | 226.5 | 2.33× faster |
| atleast 2d | 3 elements | 379.5 | 162.5 | 2.34× faster |
| integer operator.add | 1,024 elements, int64 | 492.0 | 210.4 | 2.34× faster |
| integer operator.subtract | 3 elements, int64 | 280.0 | 119.7 | 2.34× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 11,025.1 | 4,710.0 | 2.34× faster |
| unravel index | 3 elements | 508.0 | 217.0 | 2.34× faster |
| column stack | 3 elements | 1,135.5 | 485.0 | 2.34× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 2,850.0 | 1,215.0 | 2.35× faster |
| bitwise invert | 3 elements | 223.7 | 95.3 | 2.35× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,150.0 | 2.35× faster |
| atleast 1d | 1,024 elements | 208.0 | 88.5 | 2.35× faster |
| operator.floordiv | 3 elements | 265.6 | 113.0 | 2.35× faster |
| operator.xor | 3 elements | 267.5 | 113.8 | 2.35× faster |
| operator.right shift | 3 elements | 269.8 | 114.4 | 2.36× faster |
| integer greater | 3 elements, int64 | 256.8 | 108.7 | 2.36× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,300.0 | 550.0 | 2.36× faster |
| result type | 3 elements | 165.1 | 69.8 | 2.37× faster |
| result type | 1,024 elements | 165.3 | 69.8 | 2.37× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 450.0 | 190.0 | 2.37× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 450.0 | 190.0 | 2.37× faster |
| integer abs | 3 elements, int64 | 216.8 | 91.5 | 2.37× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,220.0 | 2,620.0 | 2.37× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 950.0 | 400.0 | 2.38× faster |
| integer abs | 1,024 elements, int64 | 439.2 | 184.7 | 2.38× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,000.0 | 420.0 | 2.38× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,100.0 | 1,300.0 | 2.38× faster |
| integer absolute | 3 elements, int64 | 218.2 | 91.5 | 2.38× faster |
| integer absolute | 1,024 elements, int64 | 467.6 | 195.9 | 2.39× faster |
| Output reuse: add | 8 × 3, float64 | 430.0 | 180.0 | 2.39× faster |
| Output reuse: multiply | 8 × 3, float64 | 430.0 | 180.0 | 2.39× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,450.1 | 2,700.0 | 2.39× faster |
| pow | 1,024 elements | 6,826.4 | 2,857.3 | 2.39× faster |
| negative | 1,024 elements | 411.9 | 172.4 | 2.39× faster |
| less | 3 elements | 266.5 | 111.2 | 2.40× faster |
| integer operator.less | 3 elements, int64 | 279.4 | 116.5 | 2.40× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 500.0 | 2.40× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,400.0 | 1,000.0 | 2.40× faster |
| operator.left shift | 3 elements | 272.9 | 113.5 | 2.40× faster |
| searchsorted | 1,024 elements | 9,267.1 | 3,850.5 | 2.41× faster |
| integer operator.bitwise or | 3 elements, int64 | 281.0 | 116.7 | 2.41× faster |
| sqrt | 3 elements | 214.2 | 88.9 | 2.41× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,900.0 | 1,200.0 | 2.42× faster |
| logical not | 3 elements | 222.4 | 92.0 | 2.42× faster |
| integer operator.bitwise and | 3 elements, int64 | 269.8 | 111.5 | 2.42× faster |
| integer operator.less equal | 3 elements, int64 | 280.1 | 115.5 | 2.43× faster |
| Output reuse: vecdot | 8 × 3, float64 | 680.0 | 280.0 | 2.43× faster |
| integer operator.equal | 3 elements, int64 | 267.6 | 110.0 | 2.43× faster |
| arccos | 1,024 elements | 4,640.2 | 1,906.5 | 2.43× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,150.0 | 2.43× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,340.0 | 550.0 | 2.44× faster |
| integer operator.greater | 3 elements, int64 | 266.9 | 109.5 | 2.44× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 7,800.0 | 3,200.0 | 2.44× faster |
| around.decimals | 3 elements | 1,561.5 | 640.5 | 2.44× faster |
| integer operator.remainder | 3 elements, int64 | 264.1 | 108.3 | 2.44× faster |
| integer operator.greater equal | 3 elements, int64 | 267.9 | 109.8 | 2.44× faster |
| hypot | 1,024 elements | 4,227.4 | 1,732.4 | 2.44× faster |
| integer floor divide | 1,024 elements, int64 | 1,185.2 | 485.6 | 2.44× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,200.0 | 900.0 | 2.44× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,100.0 | 450.0 | 2.44× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 19,100.0 | 7,800.0 | 2.45× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,800.0 | 4,000.0 | 2.45× faster |
| nonzero | 3 elements | 408.5 | 166.5 | 2.45× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,200.0 | 1,300.0 | 2.46× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,200.0 | 1,300.0 | 2.46× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,200.0 | 1,300.0 | 2.46× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,100.0 | 4,100.0 | 2.46× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,100.5 | 4,100.0 | 2.46× faster |
| 3D vector absolute value | pre-existing rows | 220.3 | 89.4 | 2.46× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,100.0 | 4,500.0 | 2.47× faster |
| diag | 32 elements | 956.0 | 386.5 | 2.47× faster |
| array equiv | 1,024 elements | 1,261.0 | 508.5 | 2.48× faster |
| isneginf | 1,024 elements | 1,218.0 | 489.0 | 2.49× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,100.0 | 4,450.5 | 2.49× faster |
| operator.floordiv | 1,024 elements | 1,225.4 | 490.6 | 2.50× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,250.0 | 900.0 | 2.50× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 10,500.0 | 4,200.0 | 2.50× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 10,500.0 | 4,200.0 | 2.50× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,750.0 | 1,100.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,100.0 | 440.0 | 2.50× faster |
| vstack | 3 elements | 1,232.5 | 492.0 | 2.51× faster |
| full | 1,024 elements | 710.5 | 283.5 | 2.51× faster |
| abs | 3 elements | 234.9 | 93.7 | 2.51× faster |
| round.decimals | 1,024 elements | 2,122.0 | 844.5 | 2.51× faster |
| around.decimals | 1,024 elements | 2,152.5 | 855.5 | 2.52× faster |
| absolute | 3 elements | 236.5 | 93.8 | 2.52× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,150.0 | 2.52× faster |
| unravel index | 1,024 elements | 1,801.0 | 714.0 | 2.52× faster |
| operator.divmod | 1,024 elements | 2,011.4 | 795.6 | 2.53× faster |
| Output reuse: subtract | 8 × 3, float64 | 430.0 | 170.0 | 2.53× faster |
| Output reuse: maximum | 8 × 3, float64 | 430.0 | 170.0 | 2.53× faster |
| integer operator.positive | 1,024 elements, int64 | 464.8 | 183.6 | 2.53× faster |
| frombuffer | 1,024 elements | 220.5 | 87.0 | 2.53× faster |
| Array method: max | 3 elements | 362.0 | 142.7 | 2.54× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,300.0 | 1,300.0 | 2.54× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,300.0 | 1,300.0 | 2.54× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,900.0 | 3,900.0 | 2.54× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,300.0 | 1,300.0 | 2.54× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,300.0 | 1,300.0 | 2.54× faster |
| frombuffer | 3 elements | 220.0 | 86.5 | 2.54× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,100.0 | 2.55× faster |
| bool | scalar 1,024 | 182.0 | 71.5 | 2.55× faster |
| round.decimals | 3 elements | 1,600.0 | 628.5 | 2.55× faster |
| Array method: prod | 3 elements | 455.5 | 178.5 | 2.55× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,700.0 | 3,800.0 | 2.55× faster |
| Output reuse: divmod | 512 × 3, float64 | 7,485.0 | 2,930.0 | 2.55× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 900.0 | 2.56× faster |
| arange | 3 elements | 274.7 | 107.4 | 2.56× faster |
| 2D vector unary plus | pre-existing rows | 235.1 | 91.8 | 2.56× faster |
| integer divmod | 1,024 elements, int64 | 1,892.2 | 738.6 | 2.56× faster |
| integer operator.negative | 3 elements, int64 | 238.6 | 93.1 | 2.56× faster |
| bool | scalar 3 | 183.5 | 71.5 | 2.57× faster |
| integer operator.absolute | 1,024 elements, int64 | 462.5 | 180.2 | 2.57× faster |
| ceil | 3 elements | 222.2 | 86.5 | 2.57× faster |
| shape | 1,024 elements | 182.5 | 71.0 | 2.57× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 1,050.0 | 2.57× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,800.0 | 4,200.0 | 2.57× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,800.0 | 4,200.0 | 2.57× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,700.0 | 1,050.0 | 2.57× faster |
| Arguments: tobytes order | 512 × 3, float64 | 850.0 | 330.0 | 2.58× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,800.0 | 3,800.0 | 2.58× faster |
| floor | 3 elements | 223.6 | 86.7 | 2.58× faster |
| bitwise not | 1,024 elements | 456.6 | 177.0 | 2.58× faster |
| 3D vector unary plus | pre-existing rows | 237.1 | 91.8 | 2.58× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,100.0 | 1,200.0 | 2.58× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,100.0 | 1,200.0 | 2.58× faster |
| divmod | 1,024 elements | 5,419.3 | 2,096.8 | 2.58× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,060.0 | 410.0 | 2.59× faster |
| log | 1,024 elements | 3,591.5 | 1,389.0 | 2.59× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,200.0 | 850.0 | 2.59× faster |
| Output reuse: minimum | 8 × 3, float64 | 440.0 | 170.0 | 2.59× faster |
| Output reuse: greater equal | 8 × 3, float64 | 440.0 | 170.0 | 2.59× faster |
| shape | 3 elements | 182.5 | 70.5 | 2.59× faster |
| log2 | 1,024 elements | 3,607.0 | 1,390.5 | 2.59× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,600.0 | 3,700.0 | 2.59× faster |
| eye | 32 × 32 | 991.5 | 382.0 | 2.60× faster |
| 2D vector absolute value | pre-existing rows | 228.3 | 87.9 | 2.60× faster |
| invert | 1,024 elements | 455.9 | 175.5 | 2.60× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,300.0 | 500.0 | 2.60× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,300.0 | 500.0 | 2.60× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,300.0 | 500.0 | 2.60× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,300.0 | 500.0 | 2.60× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,300.0 | 500.0 | 2.60× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,300.0 | 500.0 | 2.60× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,300.0 | 500.0 | 2.60× faster |
| Output reuse: log | 512 × 3, float64 | 5,285.0 | 2,030.0 | 2.60× faster |
| power | 3 elements | 267.6 | 102.7 | 2.61× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,590.0 | 610.0 | 2.61× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,095.0 | 420.0 | 2.61× faster |
| pow | 3 elements | 268.5 | 102.9 | 2.61× faster |
| Output reuse: log2 | 512 × 3, float64 | 5,300.0 | 2,030.0 | 2.61× faster |
| integer operator.positive | 3 elements, int64 | 237.6 | 91.0 | 2.61× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,350.0 | 900.0 | 2.61× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,350.0 | 900.0 | 2.61× faster |
| add | 3 elements | 244.6 | 93.6 | 2.61× faster |
| bitwise invert | 1,024 elements | 461.8 | 176.6 | 2.61× faster |
| multiply | 3 elements | 245.3 | 93.7 | 2.62× faster |
| 2D vector negation | pre-existing rows | 236.7 | 90.4 | 2.62× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,700.0 | 3,700.0 | 2.62× faster |
| negative | 3 elements | 234.3 | 89.3 | 2.62× faster |
| variable-count repeat | 512 elements, int64, reversed | 10,500.0 | 4,000.0 | 2.62× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 800.0 | 2.62× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 800.0 | 2.62× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 800.0 | 2.62× faster |
| integer operator.invert | 3 elements, int64 | 242.3 | 92.3 | 2.63× faster |
| Array method: min | 3 elements | 367.8 | 140.1 | 2.63× faster |
| Output reuse: floor divide | 512 × 3, float64 | 7,160.0 | 2,715.0 | 2.64× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,350.0 | 4,300.0 | 2.64× faster |
| array equal | 1,024 elements | 1,085.0 | 411.0 | 2.64× faster |
| where(condition): 2d | 512 × 2 | 4,145.1 | 1,570.0 | 2.64× faster |
| Output reuse: sin | 512 × 3, float64 | 5,870.0 | 2,220.0 | 2.64× faster |
| variable-count repeat | 512 elements, float64, reversed | 10,600.0 | 4,000.0 | 2.65× faster |
| 3D vector negation | pre-existing rows | 240.0 | 90.5 | 2.65× faster |
| diag | 3 elements | 785.0 | 295.0 | 2.66× faster |
| diagonal | 1 × 3 | 503.5 | 189.0 | 2.66× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,400.0 | 900.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,400.0 | 900.0 | 2.67× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,400.0 | 900.0 | 2.67× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,400.0 | 900.0 | 2.67× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,400.0 | 900.0 | 2.67× faster |
| in-place mod | 3 elements | 800.0 | 300.0 | 2.67× faster |
| Output reuse: greater | 8 × 3, float64 | 440.0 | 165.0 | 2.67× faster |
| atleast 2d | 1,024 elements | 431.0 | 161.5 | 2.67× faster |
| reshape | 3 elements | 520.0 | 194.5 | 2.67× faster |
| sinh | 1,024 elements | 6,430.0 | 2,398.5 | 2.68× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,950.0 | 1,100.0 | 2.68× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,200.0 | 3,800.5 | 2.68× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,200.0 | 3,800.0 | 2.68× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,550.5 | 4,300.0 | 2.69× faster |
| diagonal | 32 × 32 | 505.5 | 188.0 | 2.69× faster |
| Arguments: reshape copy | 8 × 3, float64 | 780.0 | 290.0 | 2.69× faster |
| integer operator.absolute | 3 elements, int64 | 239.0 | 88.8 | 2.69× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,500.0 | 1,300.0 | 2.69× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,500.0 | 1,300.0 | 2.69× faster |
| transpose | 1 × 3 | 311.0 | 115.5 | 2.69× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,350.0 | 500.0 | 2.70× faster |
| transpose | 16 × 64 | 312.5 | 115.5 | 2.71× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,300.0 | 850.0 | 2.71× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,100.0 | 4,100.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,400.0 | 4,200.0 | 2.71× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,800.0 | 1,400.0 | 2.71× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 8,150.0 | 3,000.0 | 2.72× faster |
| Output reuse: less equal | 8 × 3, float64 | 435.0 | 160.0 | 2.72× faster |
| integer operator.invert | 1,024 elements, int64 | 473.4 | 173.9 | 2.72× faster |
| nanmax | 1,024 elements, finite/NaN | 1,769.0 | 649.5 | 2.72× faster |
| subtract | 3 elements | 243.3 | 89.3 | 2.72× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,000.0 | 1,100.0 | 2.73× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,200.0 | 4,100.0 | 2.73× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,200.0 | 4,100.0 | 2.73× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,120.0 | 410.0 | 2.73× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,560.0 | 570.0 | 2.74× faster |
| sin out | 512 elements | 2,250.0 | 820.0 | 2.74× faster |
| Output reuse: sinh | 512 × 3, float64 | 9,750.1 | 3,550.1 | 2.75× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,000.0 | 4,000.0 | 2.75× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,100.0 | 400.0 | 2.75× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,100.0 | 400.0 | 2.75× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 400.0 | 2.75× faster |
| full like | 1,024 elements | 847.0 | 307.5 | 2.75× faster |
| Arguments: unique equal nan | 512 elements | 7,355.1 | 2,670.0 | 2.75× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 3,940.0 | 1,430.0 | 2.76× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,240.0 | 450.0 | 2.76× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,130.0 | 410.0 | 2.76× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 291.0 | 105.5 | 2.76× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 1,300.0 | 2.77× faster |
| arctan2 | 1,024 elements | 8,877.1 | 3,205.0 | 2.77× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,650.0 | 4,200.5 | 2.77× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,025.0 | 730.0 | 2.77× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,110.0 | 400.0 | 2.77× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,000.0 | 1,800.0 | 2.78× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,000.0 | 1,800.0 | 2.78× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,500.0 | 900.0 | 2.78× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 750.0 | 270.0 | 2.78× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,650.0 | 4,550.0 | 2.78× faster |
| Output reuse: equal | 8 × 3, float64 | 445.0 | 160.0 | 2.78× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,950.0 | 700.0 | 2.79× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,950.0 | 700.0 | 2.79× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,900.0 | 1,400.0 | 2.79× faster |
| Output reuse: left shift | 512 × 3, int64 | 780.0 | 280.0 | 2.79× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,000.0 | 4,300.0 | 2.79× faster |
| Array method: any | 3 elements | 724.5 | 259.5 | 2.79× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,770.1 | 990.0 | 2.80× faster |
| ones | 1,024 elements | 764.7 | 273.2 | 2.80× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 750.0 | 2.80× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,350.5 | 4,400.0 | 2.81× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,855.0 | 660.0 | 2.81× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,650.5 | 4,500.0 | 2.81× faster |
| Output reuse: less | 8 × 3, float64 | 450.0 | 160.0 | 2.81× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,830.0 | 650.0 | 2.82× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,100.0 | 1,100.0 | 2.82× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,400.0 | 850.0 | 2.82× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,485.0 | 880.1 | 2.82× faster |
| Arguments: index range | 512 × 3, float64 | 17,955.1 | 6,350.0 | 2.83× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,210.0 | 780.0 | 2.83× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,400.0 | 1,200.0 | 2.83× faster |
| in-place floor divide | 1,024 elements | 1,700.0 | 600.0 | 2.83× faster |
| outer | 1,024 elements | 6,463.5 | 2,276.0 | 2.84× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,500.0 | 4,400.0 | 2.84× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,250.0 | 4,300.0 | 2.85× faster |
| array equiv | 3 elements | 1,046.0 | 366.5 | 2.85× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 3D vector addition | pre-existing rows | 270.5 | 94.6 | 2.86× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,230.0 | 430.0 | 2.86× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,300.5 | 4,300.0 | 2.86× faster |
| Output reuse: concatenate | 512 × 3, float64 | 4,015.0 | 1,400.0 | 2.87× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,200.0 | 4,250.0 | 2.87× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,600.0 | 1,600.0 | 2.88× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,600.0 | 1,600.0 | 2.88× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,300.0 | 800.0 | 2.88× faster |
| Output reuse: not equal | 8 × 3, float64 | 460.0 | 160.0 | 2.88× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,100.0 | 4,200.0 | 2.88× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 17,300.0 | 6,000.0 | 2.88× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 900.0 | 2.89× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 900.0 | 2.89× faster |
| nanmin | 1,024 elements, finite/NaN | 1,851.5 | 640.5 | 2.89× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,200.0 | 760.0 | 2.89× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 1,000.0 | 2.90× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,900.0 | 1,000.0 | 2.90× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,900.0 | 4,100.0 | 2.90× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,200.0 | 4,200.0 | 2.90× faster |
| all | 1,024 elements | 1,318.2 | 453.5 | 2.91× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,200.0 | 1,100.0 | 2.91× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,200.0 | 1,100.0 | 2.91× faster |
| count nonzero | 3 elements | 225.5 | 77.5 | 2.91× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,500.0 | 1,200.0 | 2.92× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,000.0 | 4,100.0 | 2.93× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,300.0 | 4,200.0 | 2.93× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,450.0 | 4,250.0 | 2.93× faster |
| flip | 1,024 elements | 346.5 | 118.0 | 2.94× faster |
| eye | 2 × 2 | 793.5 | 270.0 | 2.94× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,650.0 | 900.0 | 2.94× faster |
| take | 1,024 elements | 1,386.0 | 470.0 | 2.95× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,800.0 | 4,000.0 | 2.95× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,100.0 | 4,100.0 | 2.95× faster |
| sort | 3 elements, non-monotonic | 570.5 | 193.0 | 2.96× faster |
| Output reuse: positive | 512 × 3, float64 | 830.0 | 280.0 | 2.96× faster |
| Output reuse: logical not | 512 × 3, float64 | 950.0 | 320.0 | 2.97× faster |
| logical xor | 1,024 elements | 853.2 | 287.2 | 2.97× faster |
| fliplr | 3 elements | 278.5 | 93.5 | 2.98× faster |
| flip | 3 elements | 348.5 | 116.5 | 2.99× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,700.0 | 900.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 700.0 | 3.00× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,600.0 | 1,200.0 | 3.00× faster |
| Arguments: take clip | 8 × 3, float64 | 780.0 | 260.0 | 3.00× faster |
| Output reuse: right shift | 512 × 3, int64 | 840.1 | 280.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,950.5 | 650.0 | 3.00× faster |
| Array method: sum | 1,024 elements | 506.0 | 168.5 | 3.00× faster |
| 2D vector addition | pre-existing rows | 269.1 | 88.9 | 3.03× faster |
| normalize | 1,024 elements | 1,872.2 | 617.9 | 3.03× faster |
| trace | 32 × 32 | 770.0 | 253.0 | 3.04× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,350.5 | 1,100.0 | 3.05× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,400.0 | 2,100.0 | 3.05× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,100.0 | 2,000.0 | 3.05× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,100.0 | 2,000.0 | 3.05× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,900.0 | 950.0 | 3.05× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 490.0 | 160.0 | 3.06× faster |
| integer operator.power | 1,024 elements, int64 | 1,513.0 | 494.0 | 3.06× faster |
| divmod | 3 elements | 567.5 | 185.0 | 3.07× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,150.0 | 700.0 | 3.07× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,300.0 | 2,050.0 | 3.07× faster |
| 3D vector component-wise multiplication | pre-existing rows | 279.9 | 91.0 | 3.08× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| squeeze | 1 × 3 | 234.0 | 76.0 | 3.08× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,850.0 | 600.0 | 3.08× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,700.0 | 1,200.0 | 3.08× faster |
| frombuffer.offset | 1,024 elements | 407.0 | 132.0 | 3.08× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,800.0 | 2,200.0 | 3.09× faster |
| array equal | 3 elements | 851.0 | 275.0 | 3.09× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,500.0 | 2,100.0 | 3.10× faster |
| fliplr | 1,024 elements | 274.0 | 88.5 | 3.10× faster |
| trace | 1 × 3 | 749.5 | 242.0 | 3.10× faster |
| Arguments: interp period | 512 elements | 9,605.1 | 3,100.0 | 3.10× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,100.0 | 1,000.0 | 3.10× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 384.5 | 123.6 | 3.11× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 900.0 | 3.11× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,850.0 | 2,200.0 | 3.11× faster |
| int64 | scalar 1,024 | 220.0 | 70.5 | 3.12× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,450.0 | 4,950.0 | 3.12× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,300.5 | 4,900.0 | 3.12× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 500.0 | 160.0 | 3.12× faster |
| Output reuse: right shift | 8 × 3, int64 | 500.0 | 160.0 | 3.12× faster |
| int64 | scalar 3 | 219.0 | 70.0 | 3.13× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,285.0 | 730.0 | 3.13× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,200.0 | 2,300.0 | 3.13× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,700.0 | 1,500.0 | 3.13× faster |
| intp | scalar 1,024 | 221.0 | 70.5 | 3.13× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,900.0 | 2,200.0 | 3.14× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,900.0 | 2,200.0 | 3.14× faster |
| stack | 1,024 elements | 1,771.9 | 564.3 | 3.14× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,100.0 | 1,300.0 | 3.15× faster |
| 3D vector subtraction | pre-existing rows | 274.5 | 87.0 | 3.16× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,830.1 | 580.0 | 3.16× faster |
| 2D vector component-wise multiplication | pre-existing rows | 268.6 | 85.1 | 3.16× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 600.0 | 190.0 | 3.16× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,800.0 | 5,000.0 | 3.16× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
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
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.5 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.5 | 600.0 | 3.17× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,300.0 | 2,300.0 | 3.17× faster |
| random.randint | 1,024 elements | 8,811.1 | 2,775.5 | 3.17× faster |
| Output reuse: clip | 8 × 3, float64 | 1,430.0 | 450.0 | 3.18× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,100.0 | 4,750.0 | 3.18× faster |
| frombuffer.offset | 3 elements | 419.0 | 131.5 | 3.19× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 510.0 | 160.0 | 3.19× faster |
| Output reuse: left shift | 8 × 3, int64 | 510.0 | 160.0 | 3.19× faster |
| arange | 1,024 elements | 624.4 | 195.4 | 3.20× faster |
| count nonzero | 1,024 elements | 508.5 | 159.0 | 3.20× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,400.0 | 2,000.0 | 3.20× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,400.0 | 2,000.0 | 3.20× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,200.0 | 1,000.0 | 3.20× faster |
| Arguments: take wrap | 8 × 3, float64 | 800.0 | 250.0 | 3.20× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,400.5 | 4,800.0 | 3.21× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,100.0 | 1,900.0 | 3.21× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,100.0 | 1,900.0 | 3.21× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,100.0 | 1,900.0 | 3.21× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,101.0 | 4,700.0 | 3.21× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 8,200.0 | 2,550.0 | 3.22× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 900.0 | 3.22× faster |
| Array protocol: repr | 1,024 int64 elements | 17,559.1 | 5,443.6 | 3.23× faster |
| intp | scalar 3 | 234.5 | 72.5 | 3.23× faster |
| 2D vector subtraction | pre-existing rows | 279.5 | 86.2 | 3.24× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,950.0 | 600.0 | 3.25× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 3,900.0 | 1,200.0 | 3.25× faster |
| Output reuse: stack | 8 × 3, float64 | 1,690.1 | 520.0 | 3.25× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,500.5 | 2,000.0 | 3.25× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,250.5 | 1,000.0 | 3.25× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,950.5 | 600.0 | 3.25× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,950.5 | 600.0 | 3.25× faster |
| Array protocol: iter | 3 int64 elements | 444.8 | 136.6 | 3.26× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,150.0 | 660.0 | 3.26× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,000.0 | 4,600.0 | 3.26× faster |
| integer power | 1,024 elements, int64 | 1,543.1 | 472.3 | 3.27× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,381.0 | 422.5 | 3.27× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,600.0 | 1,100.0 | 3.27× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,200.0 | 2,200.0 | 3.27× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 1,800.0 | 550.0 | 3.27× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 1,100.0 | 3.27× faster |
| flatnonzero | 3 elements | 752.5 | 229.0 | 3.29× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,140.0 | 650.0 | 3.29× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,150.0 | 4,600.0 | 3.29× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,600.0 | 2,000.0 | 3.30× faster |
| integer pow | 1,024 elements, int64 | 1,562.4 | 471.8 | 3.31× faster |
| positive | 1,024 elements | 611.4 | 184.5 | 3.31× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 900.0 | 3.33× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,000.0 | 600.0 | 3.33× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,000.0 | 600.0 | 3.33× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 5,000.0 | 1,500.0 | 3.33× faster |
| ix  | 1,024 elements | 1,651.3 | 494.4 | 3.34× faster |
| broadcast arrays | 1,024 elements | 915.5 | 274.0 | 3.34× faster |
| Array method: any | 1,024 elements | 857.5 | 256.5 | 3.34× faster |
| random.rand | 3 elements | 432.0 | 129.0 | 3.35× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,350.5 | 1,000.0 | 3.35× faster |
| Array method: prod | 1,024 elements | 1,689.0 | 504.0 | 3.35× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,850.5 | 850.0 | 3.35× faster |
| Output reuse: round | 512 × 3, float64 | 940.0 | 280.0 | 3.36× faster |
| Output reuse: std | 512 × 3, float64 | 17,375.1 | 5,160.0 | 3.37× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,280.0 | 380.0 | 3.37× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,200.0 | 950.0 | 3.37× faster |
| matmul | 3 elements | 448.1 | 132.8 | 3.37× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 4,050.0 | 1,200.0 | 3.38× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,050.0 | 1,200.0 | 3.38× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 800.0 | 3.38× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 800.0 | 3.38× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 800.0 | 3.38× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 800.0 | 3.38× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 800.0 | 3.38× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 800.0 | 3.38× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 800.0 | 3.38× faster |
| Output reuse: remainder | 512 × 3, float64 | 7,105.0 | 2,105.0 | 3.38× faster |
| linspace: dtype=float64 | 512 samples | 3,330.0 | 985.0 | 3.38× faster |
| Array method: sum | 3 elements | 356.8 | 105.5 | 3.38× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,600.0 | 1,950.5 | 3.38× faster |
| cumprod | 1,024 elements | 4,433.0 | 1,309.4 | 3.39× faster |
| Output reuse: log10 | 512 × 3, float64 | 7,580.1 | 2,235.0 | 3.39× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,400.0 | 1,000.0 | 3.40× faster |
| identity | 32 × 32 | 1,367.5 | 402.0 | 3.40× faster |
| log10 | 1,024 elements | 5,260.0 | 1,543.5 | 3.41× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,500.0 | 2,200.0 | 3.41× faster |
| Output reuse: sum | 512 × 3, float64 | 5,820.0 | 1,705.0 | 3.41× faster |
| diff | 1,024 elements | 1,633.0 | 478.0 | 3.42× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,050.0 | 600.0 | 3.42× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,100.0 | 1,200.0 | 3.42× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,150.5 | 1,800.0 | 3.42× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,250.0 | 950.0 | 3.42× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,500.0 | 1,900.0 | 3.42× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,500.0 | 1,900.0 | 3.42× faster |
| moveaxis | 16 × 64 | 2,016.5 | 589.0 | 3.42× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,920.0 | 560.0 | 3.43× faster |
| Arguments: index range | 8 × 3, float64 | 1,440.0 | 420.0 | 3.43× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,060.1 | 600.0 | 3.43× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 900.0 | 3.44× faster |
| moveaxis | 1 × 3 | 2,020.0 | 586.0 | 3.45× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,900.0 | 2,000.0 | 3.45× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,900.0 | 2,000.0 | 3.45× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,800.0 | 1,100.0 | 3.45× faster |
| integer remainder | 1,024 elements, int64 | 1,651.8 | 477.7 | 3.46× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 16,300.0 | 4,700.0 | 3.47× faster |
| broadcast arrays | 3 elements | 950.0 | 273.5 | 3.47× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,300.0 | 950.0 | 3.47× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,160.0 | 620.0 | 3.48× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,220.0 | 350.1 | 3.48× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,100.0 | 1,750.0 | 3.49× faster |
| Arguments: std ddof | 512 × 3, float64 | 17,485.1 | 5,015.0 | 3.49× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 800.0 | 3.50× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 800.0 | 3.50× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 800.0 | 3.50× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,150.0 | 900.0 | 3.50× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 800.0 | 3.50× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,000.0 | 2,000.0 | 3.50× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,800.0 | 800.0 | 3.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 2,800.0 | 800.0 | 3.50× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,658.8 | 473.9 | 3.50× faster |
| diff | 3 elements | 1,386.5 | 393.5 | 3.52× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 990.0 | 280.0 | 3.54× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,810.0 | 510.0 | 3.55× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,550.5 | 1,000.0 | 3.55× faster |
| integer mod | 1,024 elements, int64 | 1,705.4 | 479.7 | 3.56× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,200.0 | 900.0 | 3.56× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,780.0 | 500.0 | 3.56× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 980.1 | 275.0 | 3.56× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 515.8 | 144.6 | 3.57× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 508.6 | 142.4 | 3.57× faster |
| Arguments: searchsorted right | 512 elements | 770.0 | 215.0 | 3.58× faster |
| Arguments: fromiter count | 512 Python integers | 6,950.0 | 1,940.0 | 3.58× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 860.0 | 240.0 | 3.58× faster |
| Arguments: full like shape | 8 × 3, float64 | 860.0 | 240.0 | 3.58× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,040.0 | 290.0 | 3.59× faster |
| mod | 1,024 elements | 4,885.9 | 1,361.8 | 3.59× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,100.0 | 1,700.0 | 3.59× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,030.0 | 565.0 | 3.59× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 503.4 | 139.9 | 3.60× faster |
| meshgrid | two 32-element vectors | 8,359.1 | 2,322.0 | 3.60× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 500.0 | 3.60× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,800.0 | 500.0 | 3.60× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,800.0 | 500.0 | 3.60× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,800.0 | 500.0 | 3.60× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,250.0 | 900.5 | 3.61× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 800.0 | 3.62× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 800.0 | 3.62× faster |
| ones like | 1,024 elements | 1,037.5 | 285.5 | 3.63× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 4,000.0 | 1,100.0 | 3.64× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,000.0 | 1,100.0 | 3.64× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,000.0 | 1,100.0 | 3.64× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,110.0 | 580.0 | 3.64× faster |
| remainder | 1,024 elements | 4,939.5 | 1,357.1 | 3.64× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 525.6 | 144.2 | 3.64× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 850.0 | 3.65× faster |
| stack | 3 elements | 1,298.2 | 355.8 | 3.65× faster |
| argmax | 1,024 elements | 1,232.0 | 337.0 | 3.66× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 488.8 | 133.5 | 3.66× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,300.0 | 900.5 | 3.66× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,200.0 | 600.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 900.0 | 3.67× faster |
| Arguments: std dtype | 512 × 3, float64 | 18,350.1 | 5,000.0 | 3.67× faster |
| Arguments: std correction | 512 × 3, float64 | 18,335.2 | 4,990.0 | 3.67× faster |
| 3D vector addition | indexed row, tuple as right operand | 529.0 | 143.9 | 3.68× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,000.5 | 1,900.0 | 3.68× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,105.0 | 570.0 | 3.69× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,700.0 | 1,000.0 | 3.70× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,590.0 | 1,510.0 | 3.70× faster |
| 2D vector addition | indexed row, tuple as left operand | 534.7 | 144.4 | 3.70× faster |
| fromiter | 1,024 elements | 13,483.6 | 3,636.0 | 3.71× faster |
| Arguments: clip bounds | 512 × 3, float64 | 1,820.0 | 490.0 | 3.71× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 3,900.5 | 1,050.0 | 3.71× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 534.5 | 143.8 | 3.72× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,080.0 | 290.0 | 3.72× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,100.0 | 1,100.0 | 3.73× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,100.0 | 3.73× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,100.0 | 3.73× faster |
| ix  | 3 elements | 1,690.9 | 451.9 | 3.74× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,250.0 | 600.0 | 3.75× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,000.0 | 800.0 | 3.75× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,000.0 | 800.0 | 3.75× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 507.6 | 135.3 | 3.75× faster |
| 2D vector addition | indexed row, tuple as right operand | 511.6 | 136.3 | 3.75× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 507.5 | 135.1 | 3.76× faster |
| broadcast shapes | 3 elements | 885.5 | 235.0 | 3.77× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 508.5 | 134.9 | 3.77× faster |
| identity | 2 × 2 | 1,108.5 | 294.0 | 3.77× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,400.0 | 900.0 | 3.78× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,400.0 | 900.0 | 3.78× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,400.0 | 900.0 | 3.78× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 450.0 | 3.78× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,400.0 | 900.0 | 3.78× faster |
| Output reuse: argmax | 8 × 3, float64 | 775.0 | 205.0 | 3.78× faster |
| Arguments: ones like shape | 8 × 3, float64 | 870.0 | 230.0 | 3.78× faster |
| where | 3 elements | 493.5 | 130.4 | 3.78× faster |
| take | 3 elements | 712.5 | 188.0 | 3.79× faster |
| rollaxis | 16 × 64 | 498.5 | 131.5 | 3.79× faster |
| rollaxis | 1 × 3 | 499.5 | 131.5 | 3.80× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| linalg.norm | 1,024 elements | 1,192.5 | 313.8 | 3.80× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,050.0 | 800.0 | 3.81× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,100.0 | 3.82× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,100.0 | 3.82× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,100.0 | 3.82× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,750.1 | 1,240.0 | 3.83× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,725.0 | 450.0 | 3.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,600.5 | 1,200.0 | 3.83× faster |
| ravel multi index | 3 elements | 648.0 | 169.0 | 3.83× faster |
| vecdot | 3 elements | 447.5 | 116.5 | 3.84× faster |
| Arguments: searchsorted right | 8 elements | 730.0 | 190.0 | 3.84× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,850.0 | 1,000.0 | 3.85× faster |
| linspace: dtype=bool | 512 samples | 3,620.1 | 940.0 | 3.85× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 434.6 | 112.7 | 3.86× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 526.1 | 136.1 | 3.87× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 750.0 | 3.87× faster |
| linspace: retstep=True | 512 samples | 3,095.0 | 800.0 | 3.87× faster |
| 3D vector addition | indexed row, tuple as left operand | 528.7 | 136.5 | 3.87× faster |
| integer divide | 3 elements, int64 | 509.8 | 131.6 | 3.87× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,100.0 | 800.0 | 3.88× faster |
| broadcast shapes | 1,024 elements | 909.5 | 234.5 | 3.88× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,780.0 | 1,230.0 | 3.89× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,500.0 | 900.0 | 3.89× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,500.0 | 900.0 | 3.89× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,500.0 | 900.0 | 3.89× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 549.0 | 141.1 | 3.89× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 532.3 | 136.8 | 3.89× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,950.0 | 500.0 | 3.90× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,900.0 | 1,000.0 | 3.90× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,900.0 | 1,000.0 | 3.90× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,900.0 | 1,000.0 | 3.90× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,950.0 | 500.0 | 3.90× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,900.0 | 1,000.0 | 3.90× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,950.5 | 500.0 | 3.90× faster |
| Output reuse: nanmax | 512 × 3, float64 | 8,990.1 | 2,300.0 | 3.91× faster |
| 2D vector subtraction | existing row, tuple as right operand | 436.3 | 111.5 | 3.91× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 423.8 | 108.3 | 3.91× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,700.0 | 1,200.0 | 3.92× faster |
| integer true divide | 3 elements, int64 | 516.5 | 131.8 | 3.92× faster |
| Output reuse: argmin | 8 × 3, float64 | 785.0 | 200.0 | 3.92× faster |
| linspace: dtype=int64 | 512 samples | 4,050.0 | 1,030.0 | 3.93× faster |
| where | 1,024 elements | 1,129.5 | 284.9 | 3.96× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 450.7 | 113.4 | 3.97× faster |
| Output reuse: radians | 512 × 3, float64 | 1,690.0 | 425.0 | 3.98× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,690.0 | 425.0 | 3.98× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,110.0 | 530.0 | 3.98× faster |
| 2D vector subtraction | existing row, tuple as left operand | 448.8 | 112.6 | 3.99× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,600.0 | 900.0 | 4.00× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,600.0 | 900.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 900.0 | 4.00× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 4,400.0 | 1,100.0 | 4.00× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 900.0 | 4.00× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 700.0 | 4.00× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,600.0 | 1,400.0 | 4.00× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 5,200.0 | 1,300.0 | 4.00× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 800.0 | 200.0 | 4.00× faster |
| squared distance | 1,024 elements | 1,273.5 | 318.2 | 4.00× faster |
| hstack | 1,024 elements | 1,370.4 | 342.4 | 4.00× faster |
| matmul | 1,024 elements | 874.8 | 217.7 | 4.02× faster |
| 3D vector subtraction | existing row, tuple as right operand | 453.7 | 112.0 | 4.05× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,650.0 | 900.0 | 4.06× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,750.0 | 430.0 | 4.07× faster |
| ptp | 1,024 elements | 1,534.5 | 377.0 | 4.07× faster |
| expand dims | 1,024 elements | 1,171.0 | 287.5 | 4.07× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,300.0 | 1,300.0 | 4.08× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,300.0 | 1,300.0 | 4.08× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,900.0 | 1,200.0 | 4.08× faster |
| expand dims | 3 elements | 1,173.5 | 287.0 | 4.09× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,515.0 | 370.0 | 4.09× faster |
| 2D vector addition | existing row, tuple as left operand | 458.3 | 111.9 | 4.10× faster |
| radians | 1,024 elements | 1,189.9 | 290.5 | 4.10× faster |
| repeat | 1,024 elements | 1,873.0 | 457.0 | 4.10× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,700.0 | 900.0 | 4.11× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,700.0 | 900.0 | 4.11× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 455.9 | 110.7 | 4.12× faster |
| deg2rad | 1,024 elements | 1,251.6 | 303.7 | 4.12× faster |
| 2D vector addition | existing row, tuple as right operand | 460.8 | 111.7 | 4.13× faster |
| Array method: all | 3 elements | 608.4 | 147.4 | 4.13× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 460.8 | 111.6 | 4.13× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,350.0 | 1,780.0 | 4.13× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,100.0 | 750.0 | 4.13× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 28,805.1 | 6,960.1 | 4.14× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 470.8 | 113.7 | 4.14× faster |
| integer operator.true divide | 3 elements, int64 | 534.2 | 128.8 | 4.15× faster |
| broadcast to | 1,024 elements | 1,598.0 | 384.5 | 4.16× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,500.0 | 600.0 | 4.17× faster |
| 3D vector addition | existing row, tuple as left operand | 469.3 | 112.6 | 4.17× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,800.0 | 1,150.0 | 4.17× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,550.0 | 850.0 | 4.18× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 11,700.0 | 2,800.0 | 4.18× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 11,700.0 | 2,800.0 | 4.18× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,600.0 | 1,100.0 | 4.18× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 439.5 | 104.9 | 4.19× faster |
| isposinf | 1,024 elements | 1,462.5 | 349.0 | 4.19× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,100.0 | 500.0 | 4.20× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,100.5 | 500.0 | 4.20× faster |
| rad2deg | 1,024 elements | 1,253.1 | 297.5 | 4.21× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,390.0 | 330.0 | 4.21× faster |
| degrees | 1,024 elements | 1,189.3 | 282.3 | 4.21× faster |
| integer divide | 1,024 elements, int64 | 1,206.7 | 286.4 | 4.21× faster |
| 3D vector addition | existing row, tuple as right operand | 473.6 | 112.4 | 4.21× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 9,700.0 | 2,300.0 | 4.22× faster |
| Output reuse: mean | 512 × 3, float64 | 7,170.0 | 1,700.1 | 4.22× faster |
| integer true divide | 1,024 elements, int64 | 1,203.7 | 285.1 | 4.22× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,800.0 | 900.0 | 4.22× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,800.0 | 900.0 | 4.22× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,800.0 | 900.0 | 4.22× faster |
| integer operator.matmul | 3 elements, int64 | 509.0 | 120.3 | 4.23× faster |
| broadcast to | 3 elements | 1,608.0 | 379.0 | 4.24× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 478.3 | 112.7 | 4.24× faster |
| full like | 3 elements | 607.0 | 143.0 | 4.24× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 29,420.2 | 6,930.1 | 4.25× faster |
| Output reuse: amax | 512 × 3, float64 | 8,490.1 | 1,995.0 | 4.26× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,700.0 | 1,100.0 | 4.27× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,700.0 | 1,100.0 | 4.27× faster |
| 3D vector subtraction | existing row, tuple as left operand | 479.7 | 112.2 | 4.28× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 12,000.0 | 2,800.0 | 4.29× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 3,000.0 | 700.0 | 4.29× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,570.1 | 830.0 | 4.30× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 5,600.0 | 1,300.0 | 4.31× faster |
| array split | 1,024 elements | 4,428.5 | 1,027.0 | 4.31× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,350.1 | 1,240.0 | 4.31× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 9,500.0 | 2,200.0 | 4.32× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 12,100.0 | 2,800.0 | 4.32× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,420.0 | 560.0 | 4.32× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,232.8 | 285.1 | 4.32× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,900.0 | 900.0 | 4.33× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,900.0 | 900.0 | 4.33× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,200.0 | 1,200.0 | 4.33× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,200.0 | 1,200.0 | 4.33× faster |
| full | 3 elements | 490.0 | 113.0 | 4.34× faster |
| unique: return index | 512 elements | 8,650.0 | 1,990.0 | 4.35× faster |
| Array protocol: reversed | 1,024 int64 elements | 21,782.2 | 5,007.5 | 4.35× faster |
| around | 1,024 elements | 912.0 | 209.5 | 4.35× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,655.1 | 380.0 | 4.36× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,370.0 | 1,230.0 | 4.37× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,400.0 | 320.0 | 4.38× faster |
| cumsum | 1,024 elements | 4,438.0 | 1,013.5 | 4.38× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,200.0 | 500.0 | 4.40× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 500.0 | 4.40× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,200.0 | 500.0 | 4.40× faster |
| in-place mod | 1,024 elements | 2,200.0 | 500.0 | 4.40× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| Arguments: array split axis | 512 × 3, float64 | 4,010.0 | 905.0 | 4.43× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 26,365.1 | 5,950.1 | 4.43× faster |
| dot | 3 elements | 347.9 | 78.4 | 4.44× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,995.1 | 900.0 | 4.44× faster |
| zeros like: dtype=bool | 8 elements | 800.0 | 180.0 | 4.44× faster |
| array split | 3 elements | 3,803.0 | 855.5 | 4.45× faster |
| split | 1,024 elements | 4,882.5 | 1,095.0 | 4.46× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,285.1 | 510.0 | 4.48× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,255.0 | 280.0 | 4.48× faster |
| Array protocol: iter | 1,024 int64 elements | 22,008.6 | 4,904.3 | 4.49× faster |
| repeat | 3 elements | 633.5 | 141.0 | 4.49× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,700.0 | 600.0 | 4.50× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,600.0 | 800.0 | 4.50× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,600.0 | 800.0 | 4.50× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 800.0 | 4.50× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,760.0 | 390.0 | 4.51× faster |
| Output reuse: prod | 512 × 3, float64 | 4,295.1 | 950.0 | 4.52× faster |
| zeros like: dtype=bool | 512 elements | 860.0 | 190.0 | 4.53× faster |
| interp.unordered | 3 elements | 551.5 | 121.5 | 4.54× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,500.0 | 550.0 | 4.55× faster |
| clip | 1,024 elements | 1,604.4 | 351.6 | 4.56× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 27,000.2 | 5,910.0 | 4.57× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,835.0 | 620.0 | 4.57× faster |
| 2D vector cross product | pre-existing rows | 335.0 | 72.6 | 4.61× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,700.0 | 800.0 | 4.62× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,700.0 | 800.0 | 4.62× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,700.0 | 800.0 | 4.62× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,700.0 | 800.0 | 4.62× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,700.5 | 800.0 | 4.63× faster |
| linspace: endpoint=False | 512 samples | 2,870.0 | 620.0 | 4.63× faster |
| interp | 3 elements | 554.0 | 119.5 | 4.64× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,670.0 | 360.0 | 4.64× faster |
| meshgrid | two 3-element vectors | 8,258.1 | 1,777.5 | 4.65× faster |
| zeros like: dtype=float | 8 elements | 795.0 | 170.0 | 4.68× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 2,025.0 | 430.0 | 4.71× faster |
| operator.matmul | 3 elements | 467.5 | 99.0 | 4.72× faster |
| argwhere | 1,024 elements | 3,470.5 | 733.5 | 4.73× faster |
| unique with inverse indices | 512 elements, int64, reversed | 10,900.0 | 2,300.0 | 4.74× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,600.0 | 970.1 | 4.74× faster |
| interp | 1,024 elements | 3,296.0 | 694.5 | 4.75× faster |
| 3D vector dot product | pre-existing rows | 353.4 | 74.4 | 4.75× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,800.0 | 800.0 | 4.75× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,800.0 | 800.0 | 4.75× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 9,500.0 | 2,000.0 | 4.75× faster |
| zeros like: dtype=int | 8 elements | 810.0 | 170.0 | 4.76× faster |
| round | 1,024 elements | 875.4 | 183.6 | 4.77× faster |
| array | 1,024 elements | 18,491.1 | 3,875.9 | 4.77× faster |
| isclose | 1,024 elements | 10,179.1 | 2,121.5 | 4.80× faster |
| Output reuse: var | 512 × 3, float64 | 16,835.1 | 3,500.0 | 4.81× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 11,100.0 | 2,300.0 | 4.83× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,500.0 | 310.0 | 4.84× faster |
| operator.matmul | 1,024 elements | 903.5 | 186.5 | 4.84× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,705.0 | 970.0 | 4.85× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,400.0 | 700.0 | 4.86× faster |
| 2D vector dot product | pre-existing rows | 359.9 | 73.9 | 4.87× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,900.0 | 800.0 | 4.88× faster |
| Output reuse: logical and | 512 × 3, float64 | 1,855.0 | 380.0 | 4.88× faster |
| vecdot | 1,024 elements | 888.0 | 181.5 | 4.89× faster |
| Output reuse: stack | 512 × 3, float64 | 5,060.0 | 1,030.0 | 4.91× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,900.0 | 1,200.0 | 4.92× faster |
| Output reuse: round | 8 × 3, float64 | 740.0 | 150.0 | 4.93× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 9,400.0 | 1,900.0 | 4.95× faster |
| Output reuse: take | 512 × 3, float64 | 2,130.0 | 430.0 | 4.95× faster |
| dot | 1,024 elements | 834.7 | 168.4 | 4.96× faster |
| distance | 1,024 elements | 1,726.9 | 348.0 | 4.96× faster |
| split | 3 elements | 4,646.5 | 935.0 | 4.97× faster |
| prod | 1,024 elements | 2,232.5 | 448.0 | 4.98× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,500.0 | 500.0 | 5.00× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,500.0 | 500.0 | 5.00× faster |
| Arguments: var ddof | 512 × 3, float64 | 16,965.1 | 3,390.0 | 5.00× faster |
| Array method: mean | 1,024 elements | 1,572.0 | 313.5 | 5.01× faster |
| nonzero | 1,024 elements | 2,280.0 | 454.0 | 5.02× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 11,600.0 | 2,300.0 | 5.04× faster |
| roll | 3 elements | 4,255.5 | 843.0 | 5.05× faster |
| inner | 3 elements | 493.5 | 97.5 | 5.06× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,100.0 | 1,200.0 | 5.08× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,275.1 | 445.0 | 5.11× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,460.0 | 480.0 | 5.12× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,310.0 | 450.0 | 5.13× faster |
| diagflat | 32 elements | 2,501.5 | 486.5 | 5.14× faster |
| zeros like: dtype=int | 512 elements | 980.0 | 190.0 | 5.16× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,200.0 | 1,200.0 | 5.17× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 9,300.0 | 1,800.0 | 5.17× faster |
| bincount | 1,024 elements | 1,254.5 | 242.5 | 5.17× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,900.0 | 750.0 | 5.20× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 500.0 | 5.20× faster |
| flatnonzero | 1,024 elements | 2,652.5 | 509.5 | 5.21× faster |
| zeros like: dtype=float | 512 elements | 990.0 | 190.0 | 5.21× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,045.0 | 200.0 | 5.22× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,890.0 | 360.0 | 5.25× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,100.0 | 2,300.0 | 5.26× faster |
| Arguments: var dtype | 512 × 3, float64 | 17,525.1 | 3,330.0 | 5.26× faster |
| Arguments: var correction | 512 × 3, float64 | 17,740.1 | 3,370.0 | 5.26× faster |
| inner | 1,024 elements | 937.5 | 178.0 | 5.27× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,700.0 | 700.0 | 5.29× faster |
| squared length | 1,024 elements | 816.8 | 154.2 | 5.30× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,015.0 | 1,700.0 | 5.30× faster |
| determinant | 32 × 32 | 6,249.7 | 1,174.9 | 5.32× faster |
| linalg.det | 32 × 32 | 6,297.2 | 1,173.3 | 5.37× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,020.0 | 190.0 | 5.37× faster |
| 3D vector squared length | pre-existing rows | 397.8 | 73.9 | 5.38× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,790.0 | 330.0 | 5.42× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,800.0 | 700.0 | 5.43× faster |
| amin | 1,024 elements | 1,023.6 | 187.6 | 5.46× faster |
| Output reuse: sum | 8 × 3, float64 | 1,310.0 | 240.0 | 5.46× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,040.0 | 190.0 | 5.47× faster |
| amax | 1,024 elements | 1,029.5 | 187.6 | 5.49× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,400.0 | 800.0 | 5.50× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,400.0 | 800.0 | 5.50× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,970.0 | 900.0 | 5.52× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,770.0 | 320.0 | 5.53× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,655.0 | 660.0 | 5.54× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,250.0 | 585.0 | 5.56× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,945.0 | 530.0 | 5.56× faster |
| squared length | 3 elements | 384.6 | 69.2 | 5.56× faster |
| Array method: mean | 3 elements | 1,421.0 | 255.5 | 5.56× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,900.0 | 700.0 | 5.57× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,500.0 | 1,700.0 | 5.59× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 500.0 | 5.60× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 500.0 | 5.60× faster |
| argmin | 1,024 elements | 1,054.0 | 188.0 | 5.61× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,570.0 | 280.0 | 5.61× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,500.0 | 800.0 | 5.62× faster |
| ravel multi index | 1,024 elements | 3,742.0 | 659.0 | 5.68× faster |
| 2D vector squared length | pre-existing rows | 397.3 | 69.2 | 5.74× faster |
| Output reuse: prod | 8 × 3, float64 | 1,270.0 | 220.0 | 5.77× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,715.0 | 470.0 | 5.78× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,560.0 | 440.0 | 5.82× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,050.0 | 180.0 | 5.83× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,050.0 | 180.0 | 5.83× faster |
| Array protocol: contains | 1,024 int64 elements | 1,212.5 | 205.3 | 5.91× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,360.0 | 230.0 | 5.91× faster |
| zeros like | 1,024 elements | 910.9 | 153.4 | 5.94× faster |
| unique: return index, return counts, return inverse | 512 elements | 17,015.1 | 2,850.0 | 5.97× faster |
| Arguments: unique options | 512 elements | 16,560.2 | 2,770.0 | 5.98× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,500.0 | 750.0 | 6.00× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 500.0 | 6.00× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 11,400.0 | 1,900.0 | 6.00× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,260.0 | 210.0 | 6.00× faster |
| Output reuse: amin | 512 × 3, float64 | 8,500.0 | 1,410.0 | 6.03× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 10,385.0 | 1,720.0 | 6.04× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 11,500.0 | 1,900.0 | 6.05× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,050.0 | 500.0 | 6.10× faster |
| Output reuse: take | 8 × 3, float64 | 1,100.0 | 180.0 | 6.11× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 10,155.1 | 1,660.0 | 6.12× faster |
| hstack | 3 elements | 911.5 | 148.8 | 6.13× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 10,140.1 | 1,655.0 | 6.13× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 11,800.0 | 1,900.0 | 6.21× faster |
| Output reuse: isneginf | 8 × 3, float64 | 870.0 | 140.0 | 6.21× faster |
| ones | 3 elements | 536.6 | 86.3 | 6.22× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,170.0 | 830.0 | 6.23× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,825.0 | 450.0 | 6.28× faster |
| outer | 3 elements | 1,089.0 | 173.0 | 6.29× faster |
| argmax | 3 elements | 782.0 | 124.0 | 6.31× faster |
| Output reuse: amin | 8 × 3, float64 | 1,390.0 | 220.0 | 6.32× faster |
| Output reuse: amax | 8 × 3, float64 | 1,390.0 | 220.0 | 6.32× faster |
| around | 3 elements | 766.5 | 121.0 | 6.33× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 1,750.0 | 6.34× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,715.0 | 270.0 | 6.35× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 6,860.0 | 1,080.0 | 6.35× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,870.0 | 450.0 | 6.38× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,200.0 | 1,900.0 | 6.42× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,705.0 | 420.0 | 6.44× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,290.0 | 200.0 | 6.45× faster |
| sum | 1,024 elements | 1,123.9 | 173.3 | 6.49× faster |
| Output reuse: nansum | 512 × 3, float64 | 8,185.1 | 1,260.0 | 6.50× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 11,700.0 | 1,800.0 | 6.50× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,040.0 | 160.0 | 6.50× faster |
| diagflat | 3 elements | 2,350.0 | 361.0 | 6.51× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,680.0 | 410.0 | 6.54× faster |
| Output reuse: any | 8 × 3, float64 | 1,310.0 | 200.0 | 6.55× faster |
| Arguments: sort descending | 512 × 3, float64 | 7,290.1 | 1,110.0 | 6.57× faster |
| interp.unordered | 1,024 elements | 41,031.9 | 6,235.1 | 6.58× faster |
| random.uniform | 3 elements | 1,153.0 | 175.0 | 6.59× faster |
| ones like | 3 elements | 774.5 | 117.5 | 6.59× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 15,450.1 | 2,340.0 | 6.60× faster |
| argsort | 3 elements, non-monotonic | 873.5 | 130.5 | 6.69× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 4,700.0 | 700.0 | 6.71× faster |
| argmin | 3 elements | 819.5 | 122.0 | 6.72× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 26,980.2 | 3,985.0 | 6.77× faster |
| tile | 1,024 elements | 2,226.0 | 328.0 | 6.79× faster |
| Output reuse: all | 8 × 3, float64 | 1,360.0 | 200.0 | 6.80× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,300.0 | 190.0 | 6.84× faster |
| unique: return index | 8 elements | 2,790.0 | 405.0 | 6.89× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,900.0 | 1,000.0 | 6.90× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,900.0 | 1,000.0 | 6.90× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,900.0 | 1,000.0 | 6.90× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,900.0 | 1,000.0 | 6.90× faster |
| ptp | 3 elements | 1,386.5 | 199.0 | 6.97× faster |
| allclose | 1,024 elements | 11,492.1 | 1,645.0 | 6.99× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,260.0 | 180.0 | 7.00× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,700.0 | 1,100.0 | 7.00× faster |
| searchsorted | 3 elements | 673.5 | 96.0 | 7.02× faster |
| linspace | 1,024 elements | 3,302.2 | 466.0 | 7.09× faster |
| unique with inverse indices | 512 elements, float64, reversed | 12,050.0 | 1,700.0 | 7.09× faster |
| any | 3 elements | 1,180.0 | 165.5 | 7.13× faster |
| linspace: dtype=float64 | 8 samples | 2,875.0 | 400.0 | 7.19× faster |
| round | 3 elements | 669.2 | 93.0 | 7.20× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,200.0 | 1,000.0 | 7.20× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,200.0 | 1,000.0 | 7.20× faster |
| linspace: dtype=int64 | 8 samples | 3,285.0 | 455.0 | 7.22× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 12,300.0 | 1,700.0 | 7.24× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,250.0 | 1,000.0 | 7.25× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,250.0 | 1,000.0 | 7.25× faster |
| Arguments: argsort descending | 512 × 3, float64 | 8,315.1 | 1,110.0 | 7.49× faster |
| cumsum | 3 elements | 1,026.5 | 137.0 | 7.49× faster |
| prod | 3 elements | 942.5 | 125.5 | 7.51× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,165.2 | 3,450.0 | 7.58× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,800.0 | 500.0 | 7.60× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,750.0 | 230.0 | 7.61× faster |
| isneginf | 3 elements | 839.5 | 110.0 | 7.63× faster |
| linspace: dtype=bool | 8 samples | 3,105.0 | 405.0 | 7.67× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 26,290.2 | 3,420.0 | 7.69× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,770.0 | 230.0 | 7.70× faster |
| nansum | 1,024 elements, finite/NaN | 4,355.5 | 565.5 | 7.70× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,090.0 | 140.0 | 7.79× faster |
| linspace: retstep=True | 8 samples | 2,650.0 | 340.0 | 7.79× faster |
| zeros like | 3 elements | 686.5 | 88.0 | 7.80× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,940.1 | 3,420.1 | 7.88× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 11,850.0 | 1,500.0 | 7.90× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,950.0 | 500.0 | 7.90× faster |
| linspace: endpoint=False | 8 samples | 2,470.0 | 310.0 | 7.97× faster |
| interp.periodic | 3 elements | 5,645.5 | 708.0 | 7.97× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,610.2 | 3,460.0 | 7.98× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,300.1 | 410.0 | 8.05× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 27,740.2 | 3,440.0 | 8.06× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,375.0 | 170.0 | 8.09× faster |
| indices | 2 × 2 | 1,774.5 | 219.0 | 8.10× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,500.0 | 800.0 | 8.12× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,500.0 | 800.0 | 8.12× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,500.0 | 800.0 | 8.12× faster |
| any | 1,024 elements | 1,359.0 | 167.0 | 8.14× faster |
| Arguments: interp period | 8 elements | 5,800.1 | 710.0 | 8.17× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 28,290.2 | 3,430.1 | 8.25× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,600.0 | 800.0 | 8.25× faster |
| 2D vector squared distance | pre-existing rows | 608.6 | 73.7 | 8.26× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 28,380.2 | 3,410.0 | 8.32× faster |
| squared distance | 3 elements | 609.5 | 72.8 | 8.37× faster |
| mean | 1,024 elements | 1,836.0 | 219.0 | 8.38× faster |
| amax | 3 elements | 902.1 | 107.4 | 8.40× faster |
| amin | 3 elements | 908.4 | 106.4 | 8.54× faster |
| Output reuse: vecdot | 512 × 3, float64 | 9,540.1 | 1,110.0 | 8.59× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,900.0 | 800.0 | 8.62× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,900.0 | 800.0 | 8.62× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,900.0 | 800.0 | 8.62× faster |
| 3D vector squared distance | pre-existing rows | 629.8 | 72.8 | 8.65× faster |
| sum | 3 elements | 937.1 | 108.0 | 8.68× faster |
| cumprod | 3 elements | 941.0 | 108.4 | 8.68× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,825.0 | 210.0 | 8.69× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 13,510.0 | 1,550.0 | 8.72× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,000.0 | 800.0 | 8.75× faster |
| var | 1,024 elements | 5,514.0 | 614.0 | 8.98× faster |
| cross | 1,024 × 3 | 16,120.1 | 1,790.6 | 9.00× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,940.0 | 210.0 | 9.24× faster |
| 3D vector length (norm) | pre-existing rows | 741.9 | 80.3 | 9.24× faster |
| std | 1,024 elements | 6,252.1 | 674.0 | 9.28× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,330.1 | 250.0 | 9.32× faster |
| isposinf | 3 elements | 1,032.5 | 110.0 | 9.39× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,350.0 | 250.0 | 9.40× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,880.0 | 200.0 | 9.40× faster |
| clip | 3 elements | 1,307.0 | 138.4 | 9.44× faster |
| 2D vector length (norm) | pre-existing rows | 755.9 | 80.0 | 9.45× faster |
| linalg.norm | 3 elements | 749.2 | 79.0 | 9.48× faster |
| Output reuse: any | 512 × 3, float64 | 4,890.0 | 510.0 | 9.59× faster |
| roll | 1,024 elements | 4,599.5 | 479.0 | 9.60× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,645.0 | 170.0 | 9.68× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,300.0 | 650.0 | 9.69× faster |
| Output reuse: logical or | 512 × 3, float64 | 1,845.0 | 190.0 | 9.71× faster |
| fabs | 1,024 elements | 2,173.5 | 222.5 | 9.77× faster |
| Output reuse: mean | 8 × 3, float64 | 2,350.0 | 240.0 | 9.79× faster |
| sin | 1,024 elements | 3,930.5 | 397.0 | 9.90× faster |
| 2D vector distance | pre-existing rows | 1,031.3 | 103.2 | 9.99× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,000.0 | 600.0 | 10.00× faster |
| all | 3 elements | 1,128.0 | 112.5 | 10.03× faster |
| 3D vector distance | pre-existing rows | 1,031.1 | 102.0 | 10.11× faster |
| distance | 3 elements | 1,032.1 | 101.7 | 10.15× faster |
| unique with inverse indices | 8 elements, int64, reversed | 6,100.0 | 600.0 | 10.17× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,100.0 | 600.0 | 10.17× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 6,200.0 | 600.0 | 10.33× faster |
| cos | 1,024 elements | 4,252.8 | 404.3 | 10.52× faster |
| mean | 3 elements | 1,645.5 | 156.0 | 10.55× faster |
| tan | 1,024 elements | 4,403.0 | 417.1 | 10.56× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 19,971.7 | 1,887.5 | 10.58× faster |
| nansum | 3 elements, finite/NaN | 2,337.0 | 219.5 | 10.65× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,400.0 | 600.0 | 10.67× faster |
| Output reuse: all | 512 × 3, float64 | 5,030.0 | 470.0 | 10.70× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 7,600.0 | 700.0 | 10.86× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 2,010.0 | 180.0 | 11.17× faster |
| sort | 1,024 elements, non-monotonic, repeated | 18,887.2 | 1,688.0 | 11.19× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 8,505.1 | 760.0 | 11.19× faster |
| unique with inverse indices | 8 elements, float64, reversed | 6,750.0 | 600.0 | 11.25× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,085.0 | 270.0 | 11.43× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 7,000.0 | 600.0 | 11.67× faster |
| linspace: array endpoints, axis=1 | 512 samples | 12,380.0 | 1,050.0 | 11.79× faster |
| random.randint | 3 elements | 2,731.5 | 226.5 | 12.06× faster |
| mean method: out | 512 × 4 × 3, float64 | 25,835.2 | 2,080.1 | 12.42× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 25,860.2 | 2,070.0 | 12.49× faster |
| Output reuse: var | 8 × 3, float64 | 5,270.1 | 420.0 | 12.55× faster |
| Output reuse: std | 8 × 3, float64 | 5,530.1 | 440.0 | 12.57× faster |
| linalg.det | 3 × 3 | 1,493.0 | 118.7 | 12.58× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,770.0 | 220.0 | 12.59× faster |
| linspace | 3 elements | 2,455.9 | 193.6 | 12.69× faster |
| determinant | 3 × 3 | 1,501.6 | 118.3 | 12.69× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 26,260.2 | 2,050.0 | 12.81× faster |
| mean function: out | 512 × 4 × 3, float64 | 26,260.2 | 2,050.0 | 12.81× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 28,210.2 | 2,130.1 | 13.24× faster |
| 3D vector normalization | pre-existing rows | 1,182.4 | 88.7 | 13.33× faster |
| 2D vector normalization | pre-existing rows | 1,188.6 | 87.6 | 13.57× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 29,090.1 | 2,110.0 | 13.79× faster |
| tile | 3 elements | 1,951.0 | 141.5 | 13.79× faster |
| normalize | 3 elements | 1,219.5 | 87.9 | 13.87× faster |
| Arguments: unique equal nan | 8 elements | 4,975.0 | 355.0 | 14.01× faster |
| unique: return counts | 8 elements | 5,175.1 | 365.0 | 14.18× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 30,390.2 | 2,130.0 | 14.27× faster |
| argwhere | 3 elements | 1,572.2 | 109.0 | 14.42× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 31,085.2 | 2,100.0 | 14.80× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,410.0 | 360.0 | 15.03× faster |
| nanmax | 3 elements, finite/NaN | 1,747.5 | 115.0 | 15.20× faster |
| linspace: array endpoints, axis=1 | 8 samples | 7,915.1 | 520.0 | 15.22× faster |
| Array protocol: contains | 3 int64 elements | 1,007.9 | 66.0 | 15.27× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 24,995.1 | 1,635.0 | 15.29× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 24,220.1 | 1,580.0 | 15.33× faster |
| sum method: out | 512 × 4 × 3, float64 | 24,095.2 | 1,570.0 | 15.35× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,695.1 | 500.0 | 15.39× faster |
| unique: return index, return counts, return inverse | 8 elements | 8,745.1 | 560.0 | 15.62× faster |
| Arguments: var correction | 8 × 3, float64 | 5,360.0 | 340.0 | 15.76× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,710.0 | 360.0 | 15.86× faster |
| nanmin | 3 elements, finite/NaN | 1,717.0 | 107.5 | 15.97× faster |
| sum function: out | 512 × 4 × 3, float64 | 24,850.1 | 1,545.1 | 16.08× faster |
| Arguments: unique options | 8 elements | 8,830.0 | 540.0 | 16.35× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,635.1 | 340.0 | 16.57× faster |
| Arguments: std correction | 8 × 3, float64 | 5,640.0 | 335.1 | 16.83× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,370.0 | 310.0 | 17.32× faster |
| unique | 1,024 elements | 8,160.0 | 423.8 | 19.25× faster |
| Output reuse: ptp | 512 × 3, float64 | 16,195.1 | 800.0 | 20.24× faster |
| unique | 3 elements | 4,700.0 | 199.1 | 23.61× faster |
| unique: axis=0, return counts | 512 × 2 | 139,705.8 | 4,470.1 | 31.25× faster |
| std | 3 elements | 5,191.0 | 165.0 | 31.46× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 19,650.1 | 620.0 | 31.69× faster |
| isclose | 3 elements | 8,397.1 | 264.0 | 31.81× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 148,270.9 | 4,540.0 | 32.66× faster |
| unique: axis=0, return index | 8 × 2 | 15,990.1 | 470.0 | 34.02× faster |
| unique: axis=0, return index | 512 × 2 | 139,690.8 | 3,850.0 | 36.28× faster |
| unique: axis=0, return counts | 8 × 2 | 18,095.1 | 480.0 | 37.70× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 24,890.2 | 630.0 | 39.51× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 200,906.3 | 4,990.0 | 40.26× faster |
| var | 3 elements | 4,894.0 | 118.5 | 41.30× faster |
| allclose | 3 elements | 9,667.1 | 149.5 | 64.66× faster |
| 3D vector cross product | pre-existing rows | 10,926.1 | 91.9 | 118.89× faster |
| cross | 3 elements | 11,089.6 | 91.2 | 121.60× faster |
| Array protocol: repr | 3 int64 elements | 13,068.6 | 104.4 | 125.18× faster |
| coplanar | 4 points | 14,366.6 | 53.0 | 271.07× faster |
| coplanar | 1,024 points | 703,418.0 | 1,030.5 | 682.60× faster |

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
