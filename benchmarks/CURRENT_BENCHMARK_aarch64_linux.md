# nvarray full benchmark (aarch64, linux)

**2026-12-16 14:20 MST** · **4006 benchmark measurements** · **2003 NumPy comparisons**

nvarray faster than NumPy: **1997/2003**
Median nvarray vs NumPy: **2.79× faster** · Average nvarray vs NumPy: **4.25× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| integer operator.multiply **NumPy wins** | 1,024 elements, int64 | 652.4 | 739.0 | 1.13× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 66.5 | 71.0 | 1.07× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 68.5 | 70.5 | 1.03× slower |
| asarray **NumPy wins** | 3 elements | 68.0 | 69.0 | 1.01× slower |
| asarray **NumPy wins** | 1,024 elements | 67.5 | 68.0 | 1.01× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 53.4 | 53.5 | 1.00× slower |
| Array protocol: len | 1,024 int64 elements | 53.4 | 53.3 | 1.00× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 86,372.5 | 85,741.0 | 1.01× faster |
| Array method: tolist | 3 elements | 129.1 | 127.1 | 1.02× faster |
| Array method: tobytes | 1,024 elements | 220.2 | 212.8 | 1.03× faster |
| Array method: tolist | 1,024 elements | 16,374.0 | 15,619.0 | 1.05× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 76,800.5 | 70,990.0 | 1.08× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 75,069.0 | 68,711.5 | 1.09× faster |
| Array method: reshape | 1,024 elements | 169.5 | 154.7 | 1.10× faster |
| Array method: tobytes | 3 elements | 96.8 | 87.6 | 1.11× faster |
| Array protocol: reversed | 3 int64 elements | 270.4 | 241.2 | 1.12× faster |
| Array method: tolist.rows | 3 × 3 float64 | 222.0 | 194.5 | 1.14× faster |
| Arguments: array copy | 8 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| Arguments: asarray copy | 8 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| Arguments: array copy | 512 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| Arguments: asarray copy | 512 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 60,256.5 | 51,751.5 | 1.16× faster |
| Array method: transpose | 3 elements | 193.5 | 166.0 | 1.17× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,233.1 | 1,041.7 | 1.18× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 600.0 | 500.0 | 1.20× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 147.0 | 122.5 | 1.20× faster |
| Array method: transpose | 1,024 elements | 195.0 | 158.5 | 1.23× faster |
| Array method: ravel | 3 elements | 113.5 | 92.0 | 1.23× faster |
| Array method: ravel | 1,024 elements | 119.6 | 96.7 | 1.24× faster |
| zeros | 1,024 elements | 206.2 | 166.1 | 1.24× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 500.0 | 400.0 | 1.25× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 500.0 | 400.0 | 1.25× faster |
| empty | 1,024 elements | 142.4 | 112.9 | 1.26× faster |
| nvarray | 3 elements | 129.1 | 101.5 | 1.27× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| Array method: reshape | 3 elements | 176.5 | 135.9 | 1.30× faster |
| Arguments: astype copy | 8 × 3, float64 | 170.0 | 130.0 | 1.31× faster |
| Arguments: astype copy | 512 × 3, float64 | 170.0 | 130.0 | 1.31× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,388.0 | 1,061.2 | 1.31× faster |
| Output reuse: sqrt | 512 × 3, float64 | 800.0 | 610.0 | 1.31× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,200.0 | 900.0 | 1.33× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 13,490.0 | 9,890.0 | 1.36× faster |
| in-place power | 3 elements | 550.0 | 400.0 | 1.38× faster |
| empty | 3 elements | 128.9 | 93.7 | 1.38× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 13,000.0 | 9,420.0 | 1.38× faster |
| nvarray | 1,024 elements | 216.1 | 154.2 | 1.40× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 13,220.0 | 9,340.0 | 1.42× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 850.0 | 600.0 | 1.42× faster |
| zeros | 3 elements | 129.4 | 91.0 | 1.42× faster |
| random.seed | seed value | 1,378.0 | 965.0 | 1.43× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,852.9 | 1,997.7 | 1.43× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,000.0 | 700.0 | 1.43× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,000.0 | 700.0 | 1.43× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,300.0 | 900.0 | 1.44× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,300.0 | 900.0 | 1.44× faster |
| multiply | 1,024 elements | 460.7 | 316.7 | 1.45× faster |
| sqrt | 1,024 elements | 583.7 | 399.9 | 1.46× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 750.0 | 1.47× faster |
| integer equal | 1,024 elements, int64 | 399.7 | 272.4 | 1.47× faster |
| Output reuse: arctan | 512 × 3, float64 | 4,970.0 | 3,325.0 | 1.49× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 900.0 | 600.0 | 1.50× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,200.0 | 800.0 | 1.50× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 600.0 | 400.0 | 1.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,050.0 | 700.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 600.0 | 400.0 | 1.50× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 14,700.0 | 9,700.0 | 1.52× faster |
| equal | 1,024 elements | 408.4 | 269.4 | 1.52× faster |
| remainder | 3 elements | 257.9 | 170.0 | 1.52× faster |
| mod | 3 elements | 258.1 | 170.1 | 1.52× faster |
| array | 3 elements | 218.7 | 143.1 | 1.53× faster |
| integer less | 1,024 elements, int64 | 415.8 | 272.0 | 1.53× faster |
| random.rand | 1,024 elements | 3,833.0 | 2,505.0 | 1.53× faster |
| iterable | 1,024 elements | 112.5 | 73.5 | 1.53× faster |
| Output reuse: multiply | 512 × 3, float64 | 630.0 | 410.0 | 1.54× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,000.0 | 650.0 | 1.54× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,000.0 | 650.0 | 1.54× faster |
| floor divide | 1,024 elements | 5,041.6 | 3,270.3 | 1.54× faster |
| float64 | scalar 3 | 124.5 | 80.5 | 1.55× faster |
| float64 | scalar 1,024 | 124.5 | 80.5 | 1.55× faster |
| arctan | 1,024 elements | 3,444.0 | 2,221.0 | 1.55× faster |
| Output reuse: isfinite | 512 × 3, float64 | 450.0 | 290.0 | 1.55× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 900.0 | 1.56× faster |
| integer greater equal | 1,024 elements, int64 | 400.3 | 257.0 | 1.56× faster |
| integer greater | 1,024 elements, int64 | 401.1 | 257.3 | 1.56× faster |
| integer less equal | 1,024 elements, int64 | 404.7 | 259.3 | 1.56× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 360.0 | 230.0 | 1.57× faster |
| Arguments: empty like shape | 512 × 3, float64 | 360.0 | 230.0 | 1.57× faster |
| Output reuse: add | 512 × 3, float64 | 650.0 | 415.0 | 1.57× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 700.0 | 1.57× faster |
| less equal | 1,024 elements | 408.0 | 258.8 | 1.58× faster |
| integer subtract | 1,024 elements, int64 | 474.7 | 300.0 | 1.58× faster |
| Output reuse: isnan | 512 × 3, float64 | 460.0 | 290.0 | 1.59× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 365.0 | 230.0 | 1.59× faster |
| Arguments: empty like shape | 8 × 3, float64 | 350.0 | 220.0 | 1.59× faster |
| Output reuse: subtract | 512 × 3, float64 | 645.0 | 405.0 | 1.59× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 5,875.0 | 3,685.0 | 1.59× faster |
| 2D tile | 48 × 64, reps (2, 3) | 6,070.0 | 3,807.0 | 1.59× faster |
| integer operator.equal | 1,024 elements, int64 | 427.2 | 267.9 | 1.59× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,890.0 | 3,690.0 | 1.60× faster |
| Array method: copy | 3 elements | 170.6 | 106.7 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 800.0 | 500.0 | 1.60× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 800.0 | 500.0 | 1.60× faster |
| deg2rad | 3 elements | 219.2 | 137.0 | 1.60× faster |
| iterable | 3 elements | 117.0 | 73.0 | 1.60× faster |
| radians | 3 elements | 230.0 | 143.1 | 1.61× faster |
| integer operator.greater | 1,024 elements, int64 | 416.3 | 258.4 | 1.61× faster |
| operator.xor | 1,024 elements | 485.0 | 301.0 | 1.61× faster |
| greater | 1,024 elements | 414.4 | 257.1 | 1.61× faster |
| integer operator.less equal | 1,024 elements, int64 | 418.6 | 259.6 | 1.61× faster |
| Array method: all | 1,024 elements | 791.6 | 490.1 | 1.62× faster |
| Output reuse: trunc | 512 × 3, float64 | 470.0 | 290.0 | 1.62× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,300.0 | 800.0 | 1.62× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| integer operator.greater equal | 1,024 elements, int64 | 423.3 | 260.3 | 1.63× faster |
| isnan | 1,024 elements | 368.0 | 226.0 | 1.63× faster |
| sqrt out | 512 elements | 490.0 | 300.0 | 1.63× faster |
| Output reuse: isinf | 512 × 3, float64 | 460.0 | 280.0 | 1.64× faster |
| integer multiply | 1,024 elements, int64 | 610.2 | 371.4 | 1.64× faster |
| integer divmod | 3 elements, int64 | 546.8 | 332.1 | 1.65× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,400.0 | 850.0 | 1.65× faster |
| Array method: flatten | 3 elements | 174.8 | 106.1 | 1.65× faster |
| Array method: copy | 1,024 elements | 321.1 | 194.9 | 1.65× faster |
| greater equal | 1,024 elements | 428.2 | 259.9 | 1.65× faster |
| Array method: flatten | 1,024 elements | 328.0 | 198.9 | 1.65× faster |
| less | 1,024 elements | 429.4 | 259.8 | 1.65× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 9,300.0 | 5,600.0 | 1.66× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,300.0 | 5,600.0 | 1.66× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,300.0 | 5,600.0 | 1.66× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,000.0 | 600.0 | 1.67× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,000.0 | 600.0 | 1.67× faster |
| Output reuse: radians | 8 × 3, float64 | 350.0 | 210.0 | 1.67× faster |
| Output reuse: divmod | 8 × 3, float64 | 850.0 | 510.0 | 1.67× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 9,350.0 | 5,600.0 | 1.67× faster |
| integer operator.subtract | 1,024 elements, int64 | 495.5 | 296.6 | 1.67× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 10,535.0 | 6,300.0 | 1.67× faster |
| divide | 1,024 elements | 470.0 | 280.0 | 1.68× faster |
| Output reuse: square | 512 × 3, float64 | 470.0 | 280.0 | 1.68× faster |
| trunc | 3 elements | 239.0 | 142.0 | 1.68× faster |
| sin out | 8 elements | 320.0 | 190.0 | 1.68× faster |
| integer not equal | 1,024 elements, int64 | 457.2 | 270.6 | 1.69× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 650.0 | 1.69× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 650.0 | 1.69× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 1,300.0 | 1.69× faster |
| isinf | 1,024 elements | 379.5 | 224.0 | 1.69× faster |
| arcsinh | 1,024 elements | 6,896.0 | 4,064.5 | 1.70× faster |
| fabs | 3 elements | 237.0 | 139.5 | 1.70× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 850.0 | 500.0 | 1.70× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,100.0 | 3,000.0 | 1.70× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 850.0 | 500.0 | 1.70× faster |
| logical or | 1,024 elements | 751.1 | 439.3 | 1.71× faster |
| integer operator.less | 1,024 elements, int64 | 449.1 | 262.4 | 1.71× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,800.0 | 2,800.0 | 1.71× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 600.0 | 350.0 | 1.71× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 600.0 | 350.0 | 1.71× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 600.0 | 350.0 | 1.71× faster |
| bitwise or | 1,024 elements | 499.9 | 291.5 | 1.71× faster |
| not equal | 1,024 elements | 466.2 | 271.7 | 1.72× faster |
| Array protocol: unpickle | 3 int64 elements | 2,585.0 | 1,504.4 | 1.72× faster |
| floor divide | 3 elements | 266.6 | 154.8 | 1.72× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,240.0 | 720.0 | 1.72× faster |
| Output reuse: abs | 512 × 3, float64 | 500.0 | 290.0 | 1.72× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 690.0 | 400.0 | 1.72× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 950.0 | 550.0 | 1.73× faster |
| Output reuse: divide | 512 × 3, float64 | 710.0 | 410.0 | 1.73× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,980.0 | 1,140.0 | 1.74× faster |
| Arguments: bincount weights | 512 elements | 940.0 | 540.0 | 1.74× faster |
| Output reuse: floor | 512 × 3, float64 | 470.0 | 270.0 | 1.74× faster |
| bitwise and | 1,024 elements | 503.6 | 289.0 | 1.74× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,290.0 | 740.0 | 1.74× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 9,600.0 | 5,500.0 | 1.75× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,050.0 | 600.0 | 1.75× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,100.0 | 5,200.0 | 1.75× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,050.0 | 600.0 | 1.75× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,050.0 | 600.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,050.0 | 600.0 | 1.75× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,050.0 | 600.0 | 1.75× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,100.0 | 1,200.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 700.0 | 400.0 | 1.75× faster |
| concatenate | 1,024 elements | 728.0 | 416.0 | 1.75× faster |
| where(condition): 1d | 8 elements | 300.0 | 170.0 | 1.76× faster |
| fromiter | 3 elements | 434.0 | 245.5 | 1.77× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,150.0 | 650.0 | 1.77× faster |
| Arguments: bincount weights | 8 elements | 390.0 | 220.0 | 1.77× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 511.3 | 288.2 | 1.77× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,600.0 | 900.0 | 1.78× faster |
| Output reuse: ceil | 512 × 3, float64 | 480.0 | 270.0 | 1.78× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,220.0 | 685.0 | 1.78× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 500.0 | 280.0 | 1.79× faster |
| bitwise xor | 1,024 elements | 517.0 | 289.3 | 1.79× faster |
| Output reuse: degrees | 8 × 3, float64 | 340.0 | 190.0 | 1.79× faster |
| divide | 3 elements | 239.6 | 133.8 | 1.79× faster |
| true divide | 1,024 elements | 479.5 | 267.6 | 1.79× faster |
| Arguments: fromiter count | 8 Python integers | 610.0 | 340.0 | 1.79× faster |
| trunc | 1,024 elements | 391.5 | 218.0 | 1.80× faster |
| concatenate | 3 elements | 381.0 | 212.0 | 1.80× faster |
| logical and | 1,024 elements | 758.1 | 421.8 | 1.80× faster |
| Output reuse: maximum | 512 × 3, float64 | 890.0 | 495.0 | 1.80× faster |
| arctan2 | 3 elements | 270.7 | 150.5 | 1.80× faster |
| true divide | 3 elements | 249.4 | 138.6 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 900.0 | 500.0 | 1.80× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 500.0 | 1.80× faster |
| Output reuse: minimum | 512 × 3, float64 | 900.0 | 500.0 | 1.80× faster |
| Output reuse: tan | 512 × 3, float64 | 5,805.0 | 3,220.0 | 1.80× faster |
| ndim | 1,024 elements | 160.5 | 89.0 | 1.80× faster |
| Output reuse: rint | 512 × 3, float64 | 470.0 | 260.0 | 1.81× faster |
| integer add | 3 elements, int64 | 249.0 | 137.7 | 1.81× faster |
| integer multiply | 3 elements, int64 | 244.2 | 134.8 | 1.81× faster |
| operator.divmod | 3 elements | 573.4 | 316.4 | 1.81× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,450.0 | 800.0 | 1.81× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,382.4 | 2,412.3 | 1.82× faster |
| integer subtract | 3 elements, int64 | 252.6 | 139.0 | 1.82× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 550.0 | 1.82× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 550.0 | 1.82× faster |
| arcsinh | 3 elements | 256.0 | 140.5 | 1.82× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,100.0 | 1,150.0 | 1.83× faster |
| exp | 1,024 elements | 3,157.5 | 1,726.0 | 1.83× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 532.2 | 290.4 | 1.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,100.0 | 600.0 | 1.83× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 600.0 | 1.83× faster |
| empty like | 3 elements | 205.5 | 112.0 | 1.83× faster |
| sinh | 3 elements | 253.5 | 138.0 | 1.84× faster |
| ndim | 3 elements | 161.0 | 87.5 | 1.84× faster |
| Output reuse: concatenate | 8 × 3, float64 | 610.0 | 330.0 | 1.85× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,350.0 | 1.85× faster |
| integer operator.not equal | 1,024 elements, int64 | 482.4 | 260.3 | 1.85× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| Arguments: astype dtype | 8 × 3, float64 | 260.0 | 140.0 | 1.86× faster |
| Output reuse: arctan | 8 × 3, float64 | 390.0 | 210.0 | 1.86× faster |
| Output reuse: negative | 512 × 3, float64 | 520.0 | 280.0 | 1.86× faster |
| degrees | 3 elements | 230.4 | 123.8 | 1.86× faster |
| Output reuse: signbit | 512 × 3, float64 | 410.0 | 220.0 | 1.86× faster |
| fmin | 1,024 elements | 447.5 | 240.0 | 1.86× faster |
| squeeze | 1 × 16 × 64 | 236.0 | 126.5 | 1.87× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,000.0 | 1,600.0 | 1.88× faster |
| sqrt out | 8 elements | 300.0 | 160.0 | 1.88× faster |
| log1p | 3 elements | 241.0 | 128.5 | 1.88× faster |
| unique: return counts | 512 elements | 7,190.0 | 3,830.0 | 1.88× faster |
| integer minimum | 1,024 elements, int64 | 452.2 | 240.8 | 1.88× faster |
| fmax | 1,024 elements | 451.5 | 240.0 | 1.88× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 9,600.0 | 5,100.0 | 1.88× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,600.0 | 5,100.0 | 1.88× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 9,600.0 | 5,100.0 | 1.88× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 640.0 | 340.0 | 1.88× faster |
| log10 | 3 elements | 246.0 | 130.5 | 1.89× faster |
| Array method: astype | 3 elements | 218.2 | 115.7 | 1.89× faster |
| Array protocol: pickle | 3 int64 elements | 3,957.7 | 2,097.5 | 1.89× faster |
| rad2deg | 3 elements | 231.3 | 122.5 | 1.89× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,550.0 | 820.0 | 1.89× faster |
| random.uniform | 1,024 elements | 4,874.5 | 2,578.0 | 1.89× faster |
| arcsin | 3 elements | 244.0 | 129.0 | 1.89× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 550.0 | 290.0 | 1.90× faster |
| expm1 | 3 elements | 244.0 | 128.5 | 1.90× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 950.0 | 500.0 | 1.90× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 950.0 | 500.0 | 1.90× faster |
| integer maximum | 1,024 elements, int64 | 459.8 | 242.0 | 1.90× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,700.0 | 5,100.0 | 1.90× faster |
| logical or | 3 elements | 247.0 | 129.7 | 1.90× faster |
| Arguments: tobytes order | 8 × 3, float64 | 305.0 | 160.0 | 1.91× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 410.0 | 215.0 | 1.91× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,100.0 | 1,100.0 | 1.91× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,100.0 | 1,100.0 | 1.91× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 420.0 | 220.0 | 1.91× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 840.0 | 440.0 | 1.91× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 840.0 | 440.0 | 1.91× faster |
| Output reuse: log1p | 8 × 3, float64 | 420.0 | 220.0 | 1.91× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 630.0 | 330.0 | 1.91× faster |
| hypot | 3 elements | 244.8 | 127.8 | 1.92× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,150.0 | 600.0 | 1.92× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,150.0 | 600.0 | 1.92× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 1,200.0 | 1.92× faster |
| log2 | 3 elements | 237.0 | 123.5 | 1.92× faster |
| where(condition): 2d | 8 × 2 | 480.0 | 250.0 | 1.92× faster |
| square | 1,024 elements | 390.0 | 203.0 | 1.92× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,300.0 | 1.92× faster |
| Output reuse: greater equal | 512 × 3, float64 | 635.0 | 330.0 | 1.92× faster |
| Output reuse: exp | 512 × 3, float64 | 4,860.0 | 2,520.0 | 1.93× faster |
| rint | 1,024 elements | 372.5 | 193.0 | 1.93× faster |
| arctan | 3 elements | 242.5 | 125.5 | 1.93× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 15,100.0 | 7,800.0 | 1.94× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 1,600.0 | 1.94× faster |
| Output reuse: floor | 8 × 3, float64 | 310.0 | 160.0 | 1.94× faster |
| Output reuse: square | 8 × 3, float64 | 310.0 | 160.0 | 1.94× faster |
| Output reuse: sign | 512 × 3, float64 | 970.0 | 500.0 | 1.94× faster |
| Arguments: take clip | 512 × 3, float64 | 1,960.0 | 1,010.0 | 1.94× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,250.0 | 2,700.0 | 1.94× faster |
| integer pow | 3 elements, int64 | 251.0 | 129.0 | 1.95× faster |
| Output reuse: clip | 512 × 3, float64 | 1,880.0 | 965.0 | 1.95× faster |
| Output reuse: vecdot | 8 × 3, float64 | 585.0 | 300.0 | 1.95× faster |
| maximum | 1,024 elements | 430.3 | 220.3 | 1.95× faster |
| Arguments: transpose axes | 8 × 3, float64 | 430.0 | 220.0 | 1.95× faster |
| log1p | 1,024 elements | 4,987.0 | 2,547.5 | 1.96× faster |
| frombuffer.writable | 3 elements | 186.0 | 95.0 | 1.96× faster |
| integer less | 3 elements, int64 | 243.4 | 124.3 | 1.96× faster |
| logical xor | 3 elements | 257.5 | 131.2 | 1.96× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,500.0 | 2,800.0 | 1.96× faster |
| where(condition): 1d | 512 elements | 1,140.0 | 580.0 | 1.97× faster |
| integer floor divide | 3 elements, int64 | 241.9 | 123.0 | 1.97× faster |
| frombuffer.writable | 1,024 elements | 187.0 | 95.0 | 1.97× faster |
| Output reuse: greater | 512 × 3, float64 | 630.0 | 320.0 | 1.97× faster |
| integer power | 3 elements, int64 | 243.3 | 123.5 | 1.97× faster |
| exp | 3 elements | 241.5 | 122.5 | 1.97× faster |
| copy | 1,024 elements | 463.5 | 235.0 | 1.97× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 720.0 | 365.0 | 1.97× faster |
| subtract | 1,024 elements | 470.9 | 238.3 | 1.98× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 930.0 | 470.0 | 1.98× faster |
| right shift | 3 elements | 257.7 | 130.1 | 1.98× faster |
| column stack | 1,024 elements | 1,657.0 | 836.0 | 1.98× faster |
| minimum | 1,024 elements | 440.7 | 222.2 | 1.98× faster |
| log | 3 elements | 242.0 | 122.0 | 1.98× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 12,400.0 | 6,250.0 | 1.98× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,275.0 | 1,145.0 | 1.99× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 396.5 | 199.5 | 1.99× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,340.0 | 3,690.0 | 1.99× faster |
| Output reuse: power | 512 × 3, float64 | 10,690.0 | 5,360.0 | 1.99× faster |
| add | 1,024 elements | 441.7 | 221.3 | 2.00× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,200.0 | 1,600.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,200.0 | 1,600.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 550.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 550.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 550.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 550.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 550.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 550.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,000.0 | 500.0 | 2.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 700.0 | 350.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| in-place floor divide | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place mod | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place power | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| in-place bitwise and | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise and | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| in-place bitwise or | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise or | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| in-place bitwise xor | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise xor | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| in-place left shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place left shift | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| in-place right shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| Output reuse: ceil | 8 × 3, float64 | 320.0 | 160.0 | 2.00× faster |
| Output reuse: sign | 8 × 3, float64 | 320.0 | 160.0 | 2.00× faster |
| bitwise xor | 3 elements | 250.0 | 124.6 | 2.01× faster |
| Output reuse: fmax | 512 × 3, float64 | 885.0 | 440.0 | 2.01× faster |
| empty like | 1,024 elements | 229.5 | 114.0 | 2.01× faster |
| 3D vector component-wise division | pre-existing rows | 259.5 | 128.9 | 2.01× faster |
| 2D vector component-wise division | pre-existing rows | 261.8 | 129.9 | 2.02× faster |
| Array method: max | 1,024 elements | 478.7 | 236.9 | 2.02× faster |
| Array method: min | 1,024 elements | 476.5 | 235.6 | 2.02× faster |
| Output reuse: fmin | 512 × 3, float64 | 890.0 | 440.0 | 2.02× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 830.0 | 410.0 | 2.02× faster |
| logical not | 1,024 elements | 712.7 | 351.6 | 2.03× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 20,700.0 | 10,200.0 | 2.03× faster |
| Output reuse: less | 512 × 3, float64 | 630.0 | 310.0 | 2.03× faster |
| Output reuse: less equal | 512 × 3, float64 | 630.0 | 310.0 | 2.03× faster |
| less | 3 elements | 249.7 | 122.7 | 2.04× faster |
| left shift | 3 elements | 247.7 | 121.7 | 2.04× faster |
| fmin.different | 1,024 elements | 423.5 | 208.0 | 2.04× faster |
| sin | 3 elements | 224.0 | 109.8 | 2.04× faster |
| integer maximum | 3 elements, int64 | 247.9 | 121.4 | 2.04× faster |
| isfinite | 1,024 elements | 351.5 | 172.0 | 2.04× faster |
| logical and | 3 elements | 247.3 | 120.9 | 2.05× faster |
| ceil | 1,024 elements | 378.9 | 184.9 | 2.05× faster |
| Output reuse: cos | 8 × 3, float64 | 410.0 | 200.0 | 2.05× faster |
| Output reuse: tan | 8 × 3, float64 | 410.0 | 200.0 | 2.05× faster |
| Output reuse: arcsin | 8 × 3, float64 | 410.0 | 200.0 | 2.05× faster |
| integer not equal | 3 elements, int64 | 254.0 | 123.9 | 2.05× faster |
| Output reuse: log | 8 × 3, float64 | 390.0 | 190.0 | 2.05× faster |
| Output reuse: log2 | 8 × 3, float64 | 390.0 | 190.0 | 2.05× faster |
| Output reuse: exp | 8 × 3, float64 | 390.0 | 190.0 | 2.05× faster |
| integer operator.add | 3 elements, int64 | 273.3 | 133.1 | 2.05× faster |
| integer operator.multiply | 3 elements, int64 | 267.1 | 129.8 | 2.06× faster |
| bitwise and | 3 elements | 247.4 | 120.0 | 2.06× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,610.0 | 780.0 | 2.06× faster |
| Output reuse: equal | 512 × 3, float64 | 640.0 | 310.0 | 2.06× faster |
| floor | 1,024 elements | 397.9 | 192.7 | 2.06× faster |
| integer equal | 3 elements, int64 | 252.6 | 122.3 | 2.07× faster |
| Output reuse: sqrt | 8 × 3, float64 | 310.0 | 150.0 | 2.07× faster |
| Output reuse: rint | 8 × 3, float64 | 310.0 | 150.0 | 2.07× faster |
| Output reuse: signbit | 8 × 3, float64 | 310.0 | 150.0 | 2.07× faster |
| rint | 3 elements | 230.5 | 111.5 | 2.07× faster |
| signbit | 1,024 elements | 331.0 | 160.0 | 2.07× faster |
| bitwise or | 3 elements | 257.8 | 124.6 | 2.07× faster |
| integer operator.negative | 1,024 elements, int64 | 405.2 | 195.7 | 2.07× faster |
| Output reuse: sin | 8 × 3, float64 | 415.0 | 200.0 | 2.08× faster |
| copy | 3 elements | 302.0 | 145.5 | 2.08× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,250.0 | 600.0 | 2.08× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,250.0 | 600.0 | 2.08× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,250.0 | 600.0 | 2.08× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,400.0 | 1,150.0 | 2.09× faster |
| integer minimum | 3 elements, int64 | 243.0 | 116.3 | 2.09× faster |
| tan | 3 elements | 223.4 | 106.9 | 2.09× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 1,100.0 | 2.09× faster |
| integer mod | 3 elements, int64 | 242.4 | 115.8 | 2.09× faster |
| absolute | 1,024 elements | 385.8 | 184.0 | 2.10× faster |
| Output reuse: logical not | 8 × 3, float64 | 325.0 | 155.0 | 2.10× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,060.0 | 505.0 | 2.10× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,050.0 | 500.0 | 2.10× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,050.0 | 500.0 | 2.10× faster |
| in-place right shift | 1,024 elements | 1,050.0 | 500.0 | 2.10× faster |
| Output reuse: arccos | 8 × 3, float64 | 420.0 | 200.0 | 2.10× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 840.0 | 400.0 | 2.10× faster |
| negative | 1,024 elements | 370.1 | 176.2 | 2.10× faster |
| integer less equal | 3 elements, int64 | 250.4 | 119.2 | 2.10× faster |
| Output reuse: expm1 | 512 × 3, float64 | 5,840.0 | 2,780.0 | 2.10× faster |
| integer greater equal | 3 elements, int64 | 244.0 | 116.1 | 2.10× faster |
| Output reuse: expm1 | 8 × 3, float64 | 410.0 | 195.0 | 2.10× faster |
| expm1 | 1,024 elements | 4,042.5 | 1,921.5 | 2.10× faster |
| Arguments: astype dtype | 512 × 3, float64 | 590.0 | 280.0 | 2.11× faster |
| integer greater | 3 elements, int64 | 243.3 | 115.3 | 2.11× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 950.0 | 450.0 | 2.11× faster |
| Output reuse: floor divide | 8 × 3, float64 | 550.0 | 260.0 | 2.12× faster |
| arccos | 3 elements | 224.7 | 106.2 | 2.12× faster |
| equal | 3 elements | 248.3 | 117.3 | 2.12× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,600.0 | 1,700.0 | 2.12× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 10,700.0 | 5,050.0 | 2.12× faster |
| positive | 3 elements | 220.6 | 103.9 | 2.12× faster |
| Array method: astype | 1,024 elements | 456.8 | 215.0 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,700.0 | 800.0 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,700.0 | 800.0 | 2.12× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 13,600.0 | 6,400.0 | 2.12× faster |
| square | 3 elements | 238.0 | 112.0 | 2.12× faster |
| integer remainder | 3 elements, int64 | 245.5 | 115.5 | 2.13× faster |
| signbit | 3 elements | 234.0 | 110.0 | 2.13× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 830.0 | 390.0 | 2.13× faster |
| size | 3 elements | 197.0 | 92.5 | 2.13× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,470.0 | 690.0 | 2.13× faster |
| integer operator.subtract | 3 elements, int64 | 272.1 | 127.7 | 2.13× faster |
| greater equal | 3 elements | 261.4 | 122.6 | 2.13× faster |
| integer add | 1,024 elements, int64 | 460.8 | 216.0 | 2.13× faster |
| Output reuse: abs | 8 × 3, float64 | 320.0 | 150.0 | 2.13× faster |
| Output reuse: negative | 8 × 3, float64 | 320.0 | 150.0 | 2.13× faster |
| Output reuse: positive | 8 × 3, float64 | 320.0 | 150.0 | 2.13× faster |
| Output reuse: trunc | 8 × 3, float64 | 320.0 | 150.0 | 2.13× faster |
| Output reuse: isinf | 8 × 3, float64 | 320.0 | 150.0 | 2.13× faster |
| Output reuse: isfinite | 8 × 3, float64 | 320.0 | 150.0 | 2.13× faster |
| Output reuse: invert | 8 × 3, int64 | 320.0 | 150.0 | 2.13× faster |
| isscalar | 1,024 elements | 528.0 | 247.0 | 2.14× faster |
| integer negative | 1,024 elements, int64 | 401.9 | 188.0 | 2.14× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 10,700.0 | 5,000.0 | 2.14× faster |
| Arguments: transpose axes | 512 × 3, float64 | 450.0 | 210.0 | 2.14× faster |
| less equal | 3 elements | 262.9 | 122.6 | 2.14× faster |
| not equal | 3 elements | 264.5 | 123.2 | 2.15× faster |
| sign | 1,024 elements | 738.8 | 344.1 | 2.15× faster |
| greater | 3 elements | 250.6 | 116.6 | 2.15× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 430.0 | 200.0 | 2.15× faster |
| right shift | 1,024 elements | 581.9 | 270.2 | 2.15× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,300.0 | 2.15× faster |
| operator.left shift | 1,024 elements | 528.0 | 244.3 | 2.16× faster |
| isscalar | 3 elements | 530.5 | 245.0 | 2.17× faster |
| isnan | 3 elements | 241.5 | 111.5 | 2.17× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| integer operator.power | 3 elements, int64 | 272.4 | 125.7 | 2.17× faster |
| minimum | 3 elements | 248.6 | 114.6 | 2.17× faster |
| operator.floordiv | 3 elements | 267.9 | 123.4 | 2.17× faster |
| isfinite | 3 elements | 240.0 | 110.5 | 2.17× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,400.0 | 1,100.0 | 2.18× faster |
| sign | 3 elements | 233.8 | 107.1 | 2.18× faster |
| size | 1,024 elements | 196.5 | 90.0 | 2.18× faster |
| abs | 1,024 elements | 384.0 | 175.5 | 2.19× faster |
| bitwise not | 3 elements | 220.0 | 100.5 | 2.19× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,850.0 | 1,300.0 | 2.19× faster |
| bitwise invert | 3 elements | 230.0 | 104.8 | 2.19× faster |
| maximum | 3 elements | 251.2 | 114.4 | 2.20× faster |
| left shift | 1,024 elements | 518.1 | 235.8 | 2.20× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| Output reuse: isnan | 8 × 3, float64 | 330.0 | 150.0 | 2.20× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,080.0 | 490.0 | 2.20× faster |
| integer negative | 3 elements, int64 | 232.0 | 104.9 | 2.21× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 11,300.0 | 5,100.0 | 2.22× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,260.0 | 1,020.0 | 2.22× faster |
| Output reuse: cos | 512 × 3, float64 | 5,520.0 | 2,490.0 | 2.22× faster |
| isinf | 3 elements | 243.0 | 109.5 | 2.22× faster |
| operator.right shift | 1,024 elements | 586.7 | 264.1 | 2.22× faster |
| cos | 3 elements | 236.6 | 106.5 | 2.22× faster |
| operator.right shift | 3 elements | 281.8 | 126.8 | 2.22× faster |
| integer positive | 3 elements, int64 | 220.4 | 99.0 | 2.23× faster |
| invert | 3 elements | 221.6 | 99.5 | 2.23× faster |
| arcsin | 1,024 elements | 4,087.0 | 1,832.5 | 2.23× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,300.0 | 2.23× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,300.0 | 2.23× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,300.0 | 2.23× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,300.0 | 2.23× faster |
| copysign | 1,024 elements | 712.0 | 319.0 | 2.23× faster |
| integer operator.bitwise and | 3 elements, int64 | 277.0 | 124.1 | 2.23× faster |
| Output reuse: sinh | 8 × 3, float64 | 470.0 | 210.0 | 2.24× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,300.0 | 4,600.0 | 2.24× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,250.0 | 2.24× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,010.0 | 450.0 | 2.24× faster |
| Output reuse: remainder | 8 × 3, float64 | 550.0 | 245.0 | 2.24× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,800.0 | 4,800.0 | 2.25× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 400.0 | 2.25× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,150.0 | 1,400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 13,300.0 | 5,900.0 | 2.25× faster |
| integer abs | 3 elements, int64 | 218.5 | 96.8 | 2.26× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 21,000.0 | 9,300.0 | 2.26× faster |
| Output reuse: not equal | 512 × 3, float64 | 700.0 | 310.0 | 2.26× faster |
| integer operator.negative | 3 elements, int64 | 239.6 | 106.1 | 2.26× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,950.0 | 1,300.0 | 2.27× faster |
| integer operator.greater equal | 3 elements, int64 | 265.0 | 116.7 | 2.27× faster |
| integer absolute | 3 elements, int64 | 219.6 | 96.5 | 2.28× faster |
| arccos | 1,024 elements | 4,358.6 | 1,914.0 | 2.28× faster |
| integer operator.bitwise or | 3 elements, int64 | 271.3 | 119.1 | 2.28× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,850.0 | 1,250.0 | 2.28× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 800.0 | 350.0 | 2.29× faster |
| Arguments: tobytes order | 512 × 3, float64 | 800.0 | 350.0 | 2.29× faster |
| integer operator.equal | 3 elements, int64 | 282.1 | 123.3 | 2.29× faster |
| atleast 1d | 3 elements | 206.0 | 90.0 | 2.29× faster |
| integer operator.less equal | 3 elements, int64 | 267.9 | 116.7 | 2.30× faster |
| copysign | 3 elements | 259.5 | 113.0 | 2.30× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,300.0 | 1,000.0 | 2.30× faster |
| atleast 1d | 1,024 elements | 207.0 | 90.0 | 2.30× faster |
| interp.periodic | 1,024 elements | 25,903.5 | 11,249.5 | 2.30× faster |
| integer operator.not equal | 3 elements, int64 | 284.0 | 123.1 | 2.31× faster |
| reshape | 1,024 elements | 506.5 | 219.5 | 2.31× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,300.0 | 2.31× faster |
| logical not | 3 elements | 226.2 | 98.0 | 2.31× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 11,100.0 | 4,800.0 | 2.31× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,600.0 | 2.31× faster |
| operator.left shift | 3 elements | 285.2 | 123.3 | 2.31× faster |
| atleast 2d | 1,024 elements | 380.0 | 163.5 | 2.32× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 19,300.0 | 8,300.0 | 2.33× faster |
| atleast 2d | 3 elements | 380.0 | 163.0 | 2.33× faster |
| integer operator.greater | 3 elements, int64 | 271.0 | 116.2 | 2.33× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| vstack | 1,024 elements | 1,646.5 | 705.5 | 2.33× faster |
| integer operator.remainder | 3 elements, int64 | 279.9 | 119.8 | 2.34× faster |
| column stack | 3 elements | 1,132.0 | 484.5 | 2.34× faster |
| integer operator.less | 3 elements, int64 | 274.1 | 117.2 | 2.34× faster |
| Output reuse: invert | 512 × 3, int64 | 610.0 | 260.0 | 2.35× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 1,150.0 | 2.35× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 2,865.0 | 1,220.0 | 2.35× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 234.3 | 99.6 | 2.35× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,210.0 | 2,635.0 | 2.36× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,300.0 | 1,400.0 | 2.36× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,580.0 | 670.0 | 2.36× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 2,950.0 | 1,250.0 | 2.36× faster |
| Output reuse: log10 | 8 × 3, float64 | 450.0 | 190.0 | 2.37× faster |
| pow | 1,024 elements | 6,823.2 | 2,879.6 | 2.37× faster |
| operator.xor | 3 elements | 280.4 | 118.3 | 2.37× faster |
| sqrt | 3 elements | 222.0 | 93.6 | 2.37× faster |
| power | 1,024 elements | 6,815.6 | 2,869.7 | 2.38× faster |
| fmin | 3 elements | 269.0 | 113.0 | 2.38× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,430.0 | 2,700.0 | 2.38× faster |
| arange | 3 elements | 278.6 | 116.9 | 2.38× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,100.0 | 1,300.0 | 2.38× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,100.0 | 1,300.0 | 2.38× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,100.0 | 1,300.0 | 2.38× faster |
| integer absolute | 1,024 elements, int64 | 445.0 | 186.4 | 2.39× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,290.0 | 540.0 | 2.39× faster |
| absolute | 3 elements | 222.3 | 92.9 | 2.39× faster |
| abs | 3 elements | 234.4 | 97.8 | 2.40× faster |
| 3D vector absolute value | pre-existing rows | 233.7 | 97.5 | 2.40× faster |
| unravel index | 3 elements | 513.0 | 214.0 | 2.40× faster |
| fmax | 3 elements | 271.0 | 113.0 | 2.40× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,800.0 | 4,500.0 | 2.40× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,080.0 | 450.0 | 2.40× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,400.0 | 1,000.0 | 2.40× faster |
| operator.divmod | 1,024 elements | 1,903.6 | 792.7 | 2.40× faster |
| 2D vector unary plus | pre-existing rows | 234.7 | 97.7 | 2.40× faster |
| floor | 3 elements | 221.3 | 92.0 | 2.41× faster |
| divmod | 1,024 elements | 5,181.7 | 2,151.8 | 2.41× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,900.0 | 1,200.0 | 2.42× faster |
| 3D vector unary plus | pre-existing rows | 236.4 | 97.8 | 2.42× faster |
| negative | 3 elements | 225.1 | 93.1 | 2.42× faster |
| Array method: max | 3 elements | 359.0 | 148.4 | 2.42× faster |
| result type | 1,024 elements | 166.3 | 68.7 | 2.42× faster |
| Output reuse: fmax | 8 × 3, float64 | 460.0 | 190.0 | 2.42× faster |
| integer operator.add | 1,024 elements, int64 | 514.8 | 212.6 | 2.42× faster |
| result type | 3 elements | 167.6 | 69.1 | 2.43× faster |
| searchsorted | 1,024 elements | 9,185.5 | 3,783.0 | 2.43× faster |
| Output reuse: fabs | 8 × 3, float64 | 340.0 | 140.0 | 2.43× faster |
| ceil | 3 elements | 223.7 | 92.0 | 2.43× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,070.0 | 440.0 | 2.43× faster |
| pow | 3 elements | 273.9 | 112.5 | 2.43× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,150.0 | 2.43× faster |
| integer operator.invert | 3 elements, int64 | 252.1 | 103.5 | 2.44× faster |
| integer floor divide | 1,024 elements, int64 | 1,189.7 | 487.9 | 2.44× faster |
| integer positive | 1,024 elements, int64 | 464.0 | 189.6 | 2.45× faster |
| operator.floordiv | 1,024 elements | 1,253.6 | 511.4 | 2.45× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,300.0 | 4,200.0 | 2.45× faster |
| integer divmod | 1,024 elements, int64 | 1,996.1 | 813.6 | 2.45× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,800.0 | 4,400.0 | 2.45× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,700.0 | 1,100.0 | 2.45× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 11,610.0 | 4,720.0 | 2.46× faster |
| power | 3 elements | 263.3 | 107.0 | 2.46× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,200.0 | 1,300.0 | 2.46× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 19,100.0 | 7,750.0 | 2.46× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,700.0 | 1,500.0 | 2.47× faster |
| 2D tile | 2 × 3, reps (2, 2) | 2,316.0 | 938.0 | 2.47× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 470.0 | 190.0 | 2.47× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 470.0 | 190.0 | 2.47× faster |
| array equiv | 1,024 elements | 1,250.5 | 505.0 | 2.48× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,900.0 | 4,800.0 | 2.48× faster |
| round.decimals | 3 elements | 1,546.5 | 623.5 | 2.48× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,800.0 | 3,950.0 | 2.48× faster |
| bincount | 3 elements | 254.5 | 102.5 | 2.48× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 7,950.0 | 3,200.0 | 2.48× faster |
| around.decimals | 1,024 elements | 2,125.0 | 854.5 | 2.49× faster |
| Array method: min | 3 elements | 380.0 | 152.8 | 2.49× faster |
| round.decimals | 1,024 elements | 2,157.5 | 867.5 | 2.49× faster |
| integer operator.absolute | 3 elements, int64 | 240.0 | 96.5 | 2.49× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,700.0 | 4,300.0 | 2.49× faster |
| integer operator.positive | 1,024 elements, int64 | 466.8 | 187.5 | 2.49× faster |
| nonzero | 3 elements | 426.0 | 171.0 | 2.49× faster |
| Output reuse: vecdot | 512 × 3, float64 | 2,820.1 | 1,130.0 | 2.50× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,750.0 | 1,100.0 | 2.50× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,250.0 | 4,500.0 | 2.50× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 10,500.0 | 4,200.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D vector absolute value | pre-existing rows | 229.8 | 91.8 | 2.50× faster |
| Array method: prod | 3 elements | 435.0 | 173.5 | 2.51× faster |
| integer abs | 1,024 elements, int64 | 469.6 | 187.3 | 2.51× faster |
| Output reuse: floor divide | 512 × 3, float64 | 7,150.0 | 2,850.0 | 2.51× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,120.0 | 445.0 | 2.52× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,600.0 | 4,200.0 | 2.52× faster |
| Output reuse: hypot | 8 × 3, float64 | 530.0 | 210.0 | 2.52× faster |
| shape | 1,024 elements | 183.0 | 72.5 | 2.52× faster |
| Output reuse: log | 512 × 3, float64 | 5,290.0 | 2,090.0 | 2.53× faster |
| around.decimals | 3 elements | 1,559.5 | 616.0 | 2.53× faster |
| frombuffer | 3 elements | 219.0 | 86.5 | 2.53× faster |
| invert | 1,024 elements | 450.6 | 177.6 | 2.54× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,900.0 | 3,900.0 | 2.54× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,625.0 | 640.0 | 2.54× faster |
| full | 1,024 elements | 711.5 | 280.0 | 2.54× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,450.0 | 4,500.0 | 2.54× faster |
| Output reuse: log2 | 512 × 3, float64 | 5,280.0 | 2,075.0 | 2.54× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,100.0 | 2.55× faster |
| bitwise not | 1,024 elements | 452.6 | 177.7 | 2.55× faster |
| shape | 3 elements | 183.5 | 72.0 | 2.55× faster |
| vstack | 3 elements | 1,248.0 | 489.0 | 2.55× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,700.0 | 3,800.0 | 2.55× faster |
| Arguments: index range | 512 × 3, float64 | 17,040.0 | 6,670.0 | 2.55× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,300.0 | 900.0 | 2.56× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,300.0 | 900.0 | 2.56× faster |
| Output reuse: add | 8 × 3, float64 | 460.0 | 180.0 | 2.56× faster |
| Output reuse: divide | 8 × 3, float64 | 460.0 | 180.0 | 2.56× faster |
| Output reuse: fmin | 8 × 3, float64 | 460.0 | 180.0 | 2.56× faster |
| Output reuse: copysign | 8 × 3, float64 | 460.0 | 180.0 | 2.56× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 10,500.0 | 4,100.0 | 2.56× faster |
| log | 1,024 elements | 3,608.5 | 1,407.5 | 2.56× faster |
| frombuffer | 1,024 elements | 222.0 | 86.5 | 2.57× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,130.0 | 440.0 | 2.57× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,300.0 | 4,000.0 | 2.58× faster |
| bool | scalar 1,024 | 185.5 | 72.0 | 2.58× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 1,200.0 | 2.58× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 1,200.0 | 2.58× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 1,200.0 | 2.58× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,100.0 | 1,200.0 | 2.58× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,100.0 | 1,200.0 | 2.58× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,100.0 | 1,200.0 | 2.58× faster |
| Output reuse: power | 8 × 3, float64 | 620.0 | 240.0 | 2.58× faster |
| bool | scalar 3 | 186.0 | 72.0 | 2.58× faster |
| diag | 3 elements | 757.0 | 293.0 | 2.58× faster |
| unravel index | 1,024 elements | 1,815.0 | 702.5 | 2.58× faster |
| 3D vector negation | pre-existing rows | 238.4 | 92.2 | 2.59× faster |
| 2D vector negation | pre-existing rows | 236.2 | 91.3 | 2.59× faster |
| reshape | 3 elements | 518.0 | 200.0 | 2.59× faster |
| where(condition): 2d | 512 × 2 | 4,125.0 | 1,590.0 | 2.59× faster |
| Arguments: unique equal nan | 512 elements | 6,965.0 | 2,680.0 | 2.60× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,600.0 | 1,000.0 | 2.60× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,600.0 | 1,000.0 | 2.60× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,600.0 | 1,000.0 | 2.60× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,300.0 | 500.0 | 2.60× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,300.0 | 500.0 | 2.60× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,300.0 | 500.0 | 2.60× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,250.0 | 480.0 | 2.60× faster |
| array equal | 1,024 elements | 1,067.0 | 409.5 | 2.61× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,350.0 | 900.0 | 2.61× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,350.0 | 900.0 | 2.61× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,350.0 | 900.0 | 2.61× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,400.0 | 1,300.0 | 2.62× faster |
| integer operator.absolute | 1,024 elements, int64 | 484.7 | 185.2 | 2.62× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,720.0 | 1,420.0 | 2.62× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,050.0 | 400.0 | 2.62× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 800.0 | 2.62× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 800.0 | 2.62× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,155.0 | 440.0 | 2.62× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,900.0 | 1,100.0 | 2.64× faster |
| log2 | 1,024 elements | 3,662.0 | 1,387.5 | 2.64× faster |
| integer operator.positive | 3 elements, int64 | 258.2 | 97.8 | 2.64× faster |
| Arguments: reshape copy | 8 × 3, float64 | 845.0 | 320.0 | 2.64× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,850.0 | 700.0 | 2.64× faster |
| Output reuse: multiply | 8 × 3, float64 | 450.0 | 170.0 | 2.65× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,830.0 | 690.0 | 2.65× faster |
| bitwise invert | 1,024 elements | 471.5 | 177.5 | 2.66× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,210.0 | 830.0 | 2.66× faster |
| add | 3 elements | 261.3 | 98.0 | 2.67× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,400.0 | 900.0 | 2.67× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,200.0 | 4,200.0 | 2.67× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,400.0 | 900.0 | 2.67× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,400.0 | 900.0 | 2.67× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,295.0 | 860.0 | 2.67× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,845.0 | 690.0 | 2.67× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,600.0 | 4,700.0 | 2.68× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,390.0 | 890.0 | 2.69× faster |
| multiply | 3 elements | 260.4 | 96.9 | 2.69× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 13,450.0 | 5,000.0 | 2.69× faster |
| transpose | 16 × 64 | 309.5 | 115.0 | 2.69× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,180.0 | 810.0 | 2.69× faster |
| sinh | 1,024 elements | 6,483.5 | 2,409.0 | 2.69× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,500.0 | 1,300.0 | 2.69× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,500.0 | 1,300.0 | 2.69× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,300.0 | 2.69× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,700.0 | 1,000.0 | 2.70× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,270.0 | 470.0 | 2.70× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,300.0 | 850.0 | 2.71× faster |
| Output reuse: subtract | 8 × 3, float64 | 460.0 | 170.0 | 2.71× faster |
| Output reuse: maximum | 8 × 3, float64 | 460.0 | 170.0 | 2.71× faster |
| ones | 1,024 elements | 820.7 | 303.0 | 2.71× faster |
| Output reuse: divmod | 512 × 3, float64 | 7,860.0 | 2,900.0 | 2.71× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 12,200.0 | 4,500.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| transpose | 1 × 3 | 313.5 | 115.5 | 2.71× faster |
| count nonzero | 3 elements | 225.5 | 83.0 | 2.72× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,115.0 | 410.0 | 2.72× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,450.0 | 900.0 | 2.72× faster |
| vector norm: ord=0, axis=0 | 512 elements | 1,990.0 | 730.0 | 2.73× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,000.0 | 1,100.0 | 2.73× faster |
| Output reuse: sinh | 512 × 3, float64 | 9,750.0 | 3,570.0 | 2.73× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 12,300.0 | 4,500.0 | 2.73× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 950.0 | 2.74× faster |
| arctan2 | 1,024 elements | 8,387.8 | 3,064.6 | 2.74× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,100.0 | 4,050.0 | 2.74× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,450.0 | 2,350.0 | 2.74× faster |
| diagonal | 1 × 3 | 524.5 | 191.0 | 2.75× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,200.0 | 2.75× faster |
| sin out | 512 elements | 2,255.0 | 820.0 | 2.75× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 400.0 | 2.75× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 305.5 | 111.0 | 2.75× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 4,190.0 | 1,520.0 | 2.76× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 8,000.0 | 2,900.0 | 2.76× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 12,000.0 | 4,350.0 | 2.76× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 13,250.0 | 4,800.0 | 2.76× faster |
| Output reuse: minimum | 8 × 3, float64 | 470.0 | 170.0 | 2.76× faster |
| outer | 1,024 elements | 6,450.5 | 2,333.0 | 2.76× faster |
| divmod | 3 elements | 579.1 | 209.4 | 2.77× faster |
| Output reuse: sin | 512 × 3, float64 | 6,170.0 | 2,230.0 | 2.77× faster |
| eye | 2 × 2 | 754.5 | 272.5 | 2.77× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,500.0 | 900.0 | 2.78× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,000.0 | 1,800.0 | 2.78× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,000.0 | 1,800.0 | 2.78× faster |
| integer operator.invert | 1,024 elements, int64 | 488.2 | 175.4 | 2.78× faster |
| Array method: any | 3 elements | 724.0 | 260.0 | 2.78× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,950.0 | 700.0 | 2.79× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,700.0 | 4,200.0 | 2.79× faster |
| diag | 32 elements | 1,067.5 | 382.5 | 2.79× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,350.0 | 1,200.0 | 2.79× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,300.0 | 4,400.0 | 2.80× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,300.0 | 4,400.0 | 2.80× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 12,300.0 | 4,400.0 | 2.80× faster |
| flip | 3 elements | 348.5 | 124.5 | 2.80× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,200.0 | 4,000.0 | 2.80× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,250.0 | 2.80× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,000.0 | 2.80× faster |
| full like | 1,024 elements | 851.5 | 303.0 | 2.81× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,500.0 | 1,600.0 | 2.81× faster |
| diagonal | 32 × 32 | 530.5 | 188.5 | 2.81× faster |
| flip | 1,024 elements | 350.5 | 124.5 | 2.82× faster |
| 3D vector addition | pre-existing rows | 281.0 | 99.8 | 2.82× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,100.0 | 1,100.0 | 2.82× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 790.0 | 280.0 | 2.82× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,700.0 | 4,500.0 | 2.82× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,700.0 | 950.0 | 2.84× faster |
| eye | 32 × 32 | 1,053.5 | 369.5 | 2.85× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,850.0 | 1,700.0 | 2.85× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,000.0 | 700.0 | 2.86× faster |
| all | 1,024 elements | 1,355.2 | 473.7 | 2.86× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 430.0 | 150.0 | 2.87× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,300.0 | 1,150.0 | 2.87× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,200.0 | 4,250.0 | 2.87× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 387.1 | 134.6 | 2.88× faster |
| subtract | 3 elements | 265.8 | 92.4 | 2.88× faster |
| variable-count repeat | 512 elements, float64, reversed | 10,500.0 | 3,650.0 | 2.88× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,950.0 | 4,500.0 | 2.88× faster |
| Output reuse: logical not | 512 × 3, float64 | 950.0 | 330.0 | 2.88× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 7,200.0 | 2,500.0 | 2.88× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,250.0 | 2.88× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,100.0 | 4,200.0 | 2.88× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,400.0 | 4,300.0 | 2.88× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,100.0 | 3,500.0 | 2.89× faster |
| logical xor | 1,024 elements | 862.9 | 298.7 | 2.89× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 900.0 | 2.89× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 900.0 | 2.89× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,600.0 | 900.0 | 2.89× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,600.0 | 900.0 | 2.89× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,300.0 | 450.0 | 2.89× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,300.0 | 450.0 | 2.89× faster |
| stack | 1,024 elements | 1,812.6 | 626.2 | 2.89× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 16,500.0 | 5,700.0 | 2.89× faster |
| array equiv | 3 elements | 1,046.5 | 361.0 | 2.90× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 1,000.0 | 2.90× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 7,250.0 | 2,500.0 | 2.90× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,000.0 | 2.90× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 7,400.0 | 2,550.0 | 2.90× faster |
| normalize | 1,024 elements | 1,876.8 | 645.8 | 2.91× faster |
| Output reuse: not equal | 8 × 3, float64 | 465.0 | 160.0 | 2.91× faster |
| Array protocol: iter | 3 int64 elements | 443.3 | 152.5 | 2.91× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,400.0 | 2,200.0 | 2.91× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 8,150.0 | 2,800.0 | 2.91× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,200.0 | 3,500.0 | 2.91× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,915.0 | 1,000.0 | 2.92× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,500.0 | 1,200.0 | 2.92× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,500.0 | 1,200.0 | 2.92× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,500.0 | 1,200.0 | 2.92× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| variable-count repeat | 512 elements, int64, reversed | 10,550.0 | 3,600.0 | 2.93× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,900.0 | 2,350.0 | 2.94× faster |
| Output reuse: greater equal | 8 × 3, float64 | 470.0 | 160.0 | 2.94× faster |
| fmin.different | 3 elements | 239.5 | 81.5 | 2.94× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,800.0 | 4,350.0 | 2.94× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,650.0 | 900.0 | 2.94× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,650.0 | 900.0 | 2.94× faster |
| Output reuse: clip | 8 × 3, float64 | 1,475.0 | 500.0 | 2.95× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,950.0 | 4,050.0 | 2.95× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,500.0 | 2,200.0 | 2.95× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,800.0 | 2,300.0 | 2.96× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,550.0 | 1,200.0 | 2.96× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,550.0 | 1,200.0 | 2.96× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,700.0 | 2,600.0 | 2.96× faster |
| Output reuse: stack | 8 × 3, float64 | 1,750.0 | 590.0 | 2.97× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,400.8 | 471.9 | 2.97× faster |
| int64 | scalar 1,024 | 221.5 | 74.5 | 2.97× faster |
| nanmin | 1,024 elements, finite/NaN | 1,821.0 | 612.0 | 2.98× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 13,100.0 | 4,400.0 | 2.98× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,270.0 | 760.0 | 2.99× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,550.0 | 4,200.0 | 2.99× faster |
| 2D vector subtraction | pre-existing rows | 267.5 | 89.5 | 2.99× faster |
| 3D vector subtraction | pre-existing rows | 270.0 | 90.3 | 2.99× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,600.0 | 2,200.0 | 3.00× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,900.0 | 2,300.0 | 3.00× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,900.0 | 4,300.0 | 3.00× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 900.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,200.0 | 400.0 | 3.00× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 700.0 | 3.00× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,600.0 | 1,200.0 | 3.00× faster |
| in-place floor divide | 1,024 elements | 1,800.0 | 600.0 | 3.00× faster |
| Arguments: take clip | 8 × 3, float64 | 780.0 | 260.0 | 3.00× faster |
| Output reuse: left shift | 512 × 3, int64 | 840.0 | 280.0 | 3.00× faster |
| Output reuse: right shift | 512 × 3, int64 | 840.0 | 280.0 | 3.00× faster |
| 3D vector component-wise multiplication | pre-existing rows | 281.6 | 93.8 | 3.00× faster |
| 2D vector component-wise multiplication | pre-existing rows | 280.3 | 93.1 | 3.01× faster |
| Arguments: interp period | 512 elements | 9,610.0 | 3,190.0 | 3.01× faster |
| arange | 1,024 elements | 624.3 | 206.2 | 3.03× faster |
| Output reuse: greater | 8 × 3, float64 | 470.0 | 155.0 | 3.03× faster |
| intp | scalar 3 | 228.0 | 75.0 | 3.04× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,300.0 | 2,400.0 | 3.04× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,050.0 | 1,000.0 | 3.05× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,100.0 | 2,000.0 | 3.05× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,100.0 | 2,000.0 | 3.05× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,100.0 | 2,000.0 | 3.05× faster |
| trace | 32 × 32 | 769.5 | 252.0 | 3.05× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,750.0 | 900.0 | 3.06× faster |
| 2D vector addition | pre-existing rows | 286.1 | 93.6 | 3.06× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,600.0 | 5,100.0 | 3.06× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,040.0 | 340.0 | 3.06× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,850.0 | 4,200.0 | 3.06× faster |
| int64 | scalar 3 | 217.5 | 71.0 | 3.06× faster |
| Output reuse: less | 8 × 3, float64 | 460.0 | 150.0 | 3.07× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,150.0 | 700.0 | 3.07× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 16,600.0 | 5,400.0 | 3.07× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| Array method: sum | 1,024 elements | 545.1 | 177.1 | 3.08× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,850.0 | 600.0 | 3.08× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,850.0 | 600.0 | 3.08× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,850.0 | 600.0 | 3.08× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,850.0 | 600.0 | 3.08× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,850.0 | 600.0 | 3.08× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,850.0 | 600.0 | 3.08× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,850.0 | 600.0 | 3.08× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,850.0 | 600.0 | 3.08× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,130.0 | 690.0 | 3.09× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,800.0 | 2,200.0 | 3.09× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,500.0 | 2,100.0 | 3.10× faster |
| squeeze | 1 × 3 | 234.0 | 75.5 | 3.10× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,860.0 | 600.0 | 3.10× faster |
| sort | 3 elements, non-monotonic | 598.0 | 192.5 | 3.11× faster |
| Output reuse: positive | 512 × 3, float64 | 870.0 | 280.0 | 3.11× faster |
| isneginf | 1,024 elements | 1,091.5 | 351.0 | 3.11× faster |
| random.randint | 1,024 elements | 8,777.5 | 2,822.5 | 3.11× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| integer power | 1,024 elements, int64 | 1,493.5 | 479.4 | 3.12× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 530.0 | 170.0 | 3.12× faster |
| frombuffer.offset | 3 elements | 414.0 | 132.5 | 3.12× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 5,000.0 | 1,600.0 | 3.12× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,500.0 | 800.0 | 3.12× faster |
| Output reuse: equal | 8 × 3, float64 | 470.0 | 150.0 | 3.13× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,900.0 | 2,200.0 | 3.14× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,900.0 | 2,200.0 | 3.14× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,850.0 | 2,500.0 | 3.14× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,850.0 | 2,500.0 | 3.14× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,400.0 | 4,900.0 | 3.14× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,200.0 | 700.0 | 3.14× faster |
| frombuffer.offset | 1,024 elements | 415.5 | 132.0 | 3.15× faster |
| count nonzero | 1,024 elements | 504.0 | 160.0 | 3.15× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,100.0 | 1,300.0 | 3.15× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 16,400.0 | 5,200.0 | 3.15× faster |
| fliplr | 3 elements | 279.5 | 88.5 | 3.16× faster |
| array equal | 3 elements | 851.5 | 269.5 | 3.16× faster |
| fliplr | 1,024 elements | 278.5 | 88.0 | 3.16× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,900.0 | 600.0 | 3.17× faster |
| matmul | 3 elements | 472.7 | 149.2 | 3.17× faster |
| take | 1,024 elements | 1,417.0 | 447.0 | 3.17× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 7,000.0 | 2,200.0 | 3.18× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,000.0 | 2,200.0 | 3.18× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,300.0 | 4,800.0 | 3.19× faster |
| integer operator.power | 1,024 elements, int64 | 1,556.1 | 488.0 | 3.19× faster |
| Output reuse: remainder | 512 × 3, float64 | 7,095.0 | 2,225.0 | 3.19× faster |
| nanmax | 1,024 elements, finite/NaN | 1,950.5 | 610.5 | 3.19× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 503.6 | 157.6 | 3.20× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 16,300.0 | 5,100.0 | 3.20× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,200.0 | 1,000.0 | 3.20× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,920.0 | 600.0 | 3.20× faster |
| Output reuse: less equal | 8 × 3, float64 | 480.0 | 150.0 | 3.20× faster |
| integer pow | 1,024 elements, int64 | 1,569.2 | 489.7 | 3.20× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,090.0 | 340.0 | 3.21× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,230.0 | 695.0 | 3.21× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,220.0 | 380.0 | 3.21× faster |
| Output reuse: right shift | 8 × 3, int64 | 530.0 | 165.0 | 3.21× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,060.0 | 640.0 | 3.22× faster |
| stack | 3 elements | 1,347.8 | 418.6 | 3.22× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 5,000.0 | 1,550.0 | 3.23× faster |
| broadcast arrays | 1,024 elements | 918.5 | 284.5 | 3.23× faster |
| positive | 1,024 elements | 638.1 | 197.6 | 3.23× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,100.0 | 650.0 | 3.23× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,200.0 | 4,700.0 | 3.23× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,200.0 | 4,700.0 | 3.23× faster |
| Array protocol: repr | 1,024 int64 elements | 18,541.0 | 5,729.4 | 3.24× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,400.0 | 1,050.0 | 3.24× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,140.0 | 660.0 | 3.24× faster |
| Output reuse: sum | 512 × 3, float64 | 6,040.0 | 1,860.0 | 3.25× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,500.0 | 2,000.0 | 3.25× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,500.0 | 2,000.0 | 3.25× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,950.0 | 600.0 | 3.25× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 3,900.0 | 1,200.0 | 3.25× faster |
| broadcast arrays | 3 elements | 924.0 | 283.0 | 3.27× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,950.0 | 900.0 | 3.28× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 515.8 | 157.3 | 3.28× faster |
| trace | 1 × 3 | 798.5 | 243.0 | 3.29× faster |
| Array method: any | 1,024 elements | 863.5 | 262.5 | 3.29× faster |
| ix  | 3 elements | 1,659.1 | 503.9 | 3.29× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 850.0 | 3.29× faster |
| linspace: dtype=float64 | 512 samples | 3,495.0 | 1,060.0 | 3.30× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 494.6 | 149.9 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,600.0 | 2,000.0 | 3.30× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,641.5 | 497.2 | 3.30× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,300.0 | 1,300.0 | 3.31× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,300.0 | 1,300.0 | 3.31× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 530.0 | 160.0 | 3.31× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 530.0 | 160.0 | 3.31× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,300.0 | 2,200.0 | 3.32× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,650.0 | 2,000.0 | 3.33× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 523.8 | 157.4 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,000.0 | 1,200.0 | 3.33× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,500.0 | 1,050.0 | 3.33× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,800.0 | 540.0 | 3.33× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 3,000.0 | 900.0 | 3.33× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,000.0 | 600.0 | 3.33× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,040.0 | 610.0 | 3.34× faster |
| Arguments: index range | 8 × 3, float64 | 1,540.0 | 460.0 | 3.35× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 509.0 | 152.0 | 3.35× faster |
| intp | scalar 1,024 | 233.0 | 69.5 | 3.35× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,080.0 | 620.0 | 3.35× faster |
| ix  | 1,024 elements | 1,730.9 | 515.4 | 3.36× faster |
| integer remainder | 1,024 elements, int64 | 1,631.8 | 485.1 | 3.36× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,820.0 | 540.0 | 3.37× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 800.0 | 3.38× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 800.0 | 3.38× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 800.0 | 3.38× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,350.0 | 400.0 | 3.38× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,700.0 | 800.0 | 3.38× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,600.0 | 2,250.0 | 3.38× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 980.0 | 290.0 | 3.38× faster |
| integer mod | 1,024 elements, int64 | 1,643.9 | 485.4 | 3.39× faster |
| flatnonzero | 3 elements | 776.5 | 229.0 | 3.39× faster |
| Array method: sum | 3 elements | 357.9 | 105.5 | 3.39× faster |
| Output reuse: log10 | 512 × 3, float64 | 7,570.0 | 2,230.0 | 3.39× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 500.0 | 3.40× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,700.0 | 500.0 | 3.40× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,700.0 | 500.0 | 3.40× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,700.0 | 500.0 | 3.40× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 500.0 | 3.40× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,700.0 | 500.0 | 3.40× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,400.0 | 1,000.0 | 3.40× faster |
| Arguments: take wrap | 8 × 3, float64 | 850.0 | 250.0 | 3.40× faster |
| cumprod | 1,024 elements | 4,487.9 | 1,315.5 | 3.41× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 533.5 | 156.2 | 3.42× faster |
| argmax | 1,024 elements | 1,054.0 | 308.5 | 3.42× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,050.0 | 600.0 | 3.42× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,050.5 | 600.0 | 3.42× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 516.7 | 150.8 | 3.43× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 513.3 | 149.5 | 3.43× faster |
| Arguments: std ddof | 512 × 3, float64 | 17,265.0 | 5,020.0 | 3.44× faster |
| moveaxis | 1 × 3 | 2,027.0 | 589.0 | 3.44× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 505.6 | 146.9 | 3.44× faster |
| Arguments: fromiter count | 512 Python integers | 6,955.0 | 2,020.0 | 3.44× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 900.0 | 3.44× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 900.0 | 3.44× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 900.0 | 3.44× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,200.0 | 1,800.0 | 3.44× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,100.0 | 900.0 | 3.44× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,100.0 | 900.0 | 3.44× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,000.0 | 290.0 | 3.45× faster |
| diff | 1,024 elements | 1,657.5 | 480.0 | 3.45× faster |
| Array method: prod | 1,024 elements | 1,718.0 | 497.0 | 3.46× faster |
| 3D vector addition | indexed row, tuple as left operand | 547.0 | 157.6 | 3.47× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,215.0 | 350.0 | 3.47× faster |
| Arguments: std correction | 512 × 3, float64 | 17,180.0 | 4,940.0 | 3.48× faster |
| random.rand | 3 elements | 447.0 | 128.0 | 3.49× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 800.0 | 3.50× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,150.0 | 900.0 | 3.50× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,200.0 | 1,200.0 | 3.50× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 800.0 | 3.50× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 2,800.0 | 800.0 | 3.50× faster |
| Arguments: searchsorted right | 512 elements | 770.0 | 220.0 | 3.50× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 529.4 | 150.9 | 3.51× faster |
| identity | 32 × 32 | 1,382.0 | 393.5 | 3.51× faster |
| 2D vector addition | indexed row, tuple as right operand | 523.6 | 148.5 | 3.53× faster |
| Output reuse: left shift | 8 × 3, int64 | 530.0 | 150.0 | 3.53× faster |
| 2D vector addition | indexed row, tuple as left operand | 530.6 | 149.9 | 3.54× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 3,900.0 | 1,100.0 | 3.55× faster |
| mod | 1,024 elements | 5,140.4 | 1,448.2 | 3.55× faster |
| log10 | 1,024 elements | 5,271.5 | 1,484.5 | 3.55× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 519.2 | 146.2 | 3.55× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,200.0 | 900.0 | 3.56× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,200.0 | 900.0 | 3.56× faster |
| moveaxis | 16 × 64 | 2,095.0 | 589.0 | 3.56× faster |
| Arguments: full like shape | 8 × 3, float64 | 890.0 | 250.0 | 3.56× faster |
| Arguments: clip bounds | 512 × 3, float64 | 1,780.0 | 500.0 | 3.56× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,850.0 | 800.0 | 3.56× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 2,850.0 | 800.0 | 3.56× faster |
| meshgrid | two 32-element vectors | 7,985.0 | 2,240.5 | 3.56× faster |
| diff | 3 elements | 1,407.0 | 394.5 | 3.57× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 16,100.0 | 4,500.0 | 3.58× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,400.0 | 950.0 | 3.58× faster |
| ravel multi index | 3 elements | 611.0 | 170.5 | 3.58× faster |
| where | 1,024 elements | 1,060.7 | 295.4 | 3.59× faster |
| integer operator.matmul | 3 elements, int64 | 480.5 | 133.5 | 3.60× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,800.0 | 500.0 | 3.60× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,800.0 | 500.0 | 3.60× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 500.0 | 3.60× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,800.0 | 500.0 | 3.60× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,800.0 | 500.0 | 3.60× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,800.0 | 500.0 | 3.60× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 1,800.0 | 500.0 | 3.60× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,800.0 | 500.0 | 3.60× faster |
| ones like | 1,024 elements | 1,022.5 | 284.0 | 3.60× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,250.0 | 900.0 | 3.61× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,000.0 | 1,100.0 | 3.64× faster |
| Output reuse: mean | 512 × 3, float64 | 7,130.0 | 1,960.0 | 3.64× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,820.0 | 500.0 | 3.64× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 910.0 | 250.0 | 3.64× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,100.0 | 850.0 | 3.65× faster |
| integer true divide | 3 elements, int64 | 516.2 | 141.5 | 3.65× faster |
| 3D vector addition | indexed row, tuple as right operand | 552.0 | 151.1 | 3.65× faster |
| Arguments: std dtype | 512 × 3, float64 | 17,200.0 | 4,700.0 | 3.66× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,300.0 | 900.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,300.0 | 900.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,300.0 | 900.0 | 3.67× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,400.0 | 1,200.0 | 3.67× faster |
| vecdot | 3 elements | 424.5 | 115.5 | 3.68× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 4,050.0 | 1,100.0 | 3.68× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,050.0 | 1,100.0 | 3.68× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,100.0 | 570.0 | 3.68× faster |
| 2D vector subtraction | existing row, tuple as left operand | 438.2 | 118.5 | 3.70× faster |
| Output reuse: std | 512 × 3, float64 | 17,980.0 | 4,860.0 | 3.70× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 557.9 | 150.8 | 3.70× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,700.0 | 1,000.0 | 3.70× faster |
| Output reuse: round | 512 × 3, float64 | 1,000.0 | 270.0 | 3.70× faster |
| deg2rad | 1,024 elements | 1,188.7 | 320.7 | 3.71× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,015.0 | 1,890.0 | 3.71× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,120.0 | 570.0 | 3.72× faster |
| remainder | 1,024 elements | 5,148.7 | 1,383.4 | 3.72× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,050.0 | 550.0 | 3.73× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,100.0 | 3.73× faster |
| identity | 2 × 2 | 1,119.5 | 299.5 | 3.74× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,000.0 | 800.0 | 3.75× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,250.0 | 600.0 | 3.75× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,250.0 | 600.0 | 3.75× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,750.0 | 1,000.0 | 3.75× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,250.0 | 600.0 | 3.75× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 800.0 | 3.75× faster |
| Arguments: searchsorted right | 8 elements | 750.0 | 200.0 | 3.75× faster |
| integer divide | 3 elements, int64 | 531.8 | 141.3 | 3.76× faster |
| linspace: retstep=True | 512 samples | 3,280.0 | 870.0 | 3.77× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 4,150.0 | 1,100.0 | 3.77× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,400.0 | 900.0 | 3.78× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,400.0 | 900.0 | 3.78× faster |
| Output reuse: hypot | 512 × 3, float64 | 5,270.0 | 1,395.0 | 3.78× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,650.0 | 700.0 | 3.79× faster |
| 2D vector addition | existing row, tuple as left operand | 429.5 | 113.4 | 3.79× faster |
| Arguments: ones like shape | 8 × 3, float64 | 910.0 | 240.0 | 3.79× faster |
| fromiter | 1,024 elements | 13,658.5 | 3,595.0 | 3.80× faster |
| take | 3 elements | 682.0 | 179.5 | 3.80× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,800.0 | 1,000.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,800.0 | 1,000.0 | 3.80× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,800.0 | 1,000.0 | 3.80× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| linspace: dtype=bool | 512 samples | 3,650.0 | 960.0 | 3.80× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 424.7 | 111.7 | 3.80× faster |
| where | 3 elements | 510.6 | 134.2 | 3.80× faster |
| broadcast shapes | 1,024 elements | 883.5 | 232.0 | 3.81× faster |
| squared distance | 1,024 elements | 1,279.8 | 335.7 | 3.81× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,050.0 | 800.0 | 3.81× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 550.0 | 3.82× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,100.0 | 3.82× faster |
| hstack | 1,024 elements | 1,362.0 | 356.6 | 3.82× faster |
| linspace: dtype=int64 | 512 samples | 4,245.0 | 1,110.0 | 3.82× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,050.0 | 1,320.0 | 3.83× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,935.0 | 1,550.0 | 3.83× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,450.0 | 900.0 | 3.83× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,450.0 | 900.0 | 3.83× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 600.0 | 3.83× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,300.0 | 600.0 | 3.83× faster |
| linalg.norm | 1,024 elements | 1,203.5 | 313.3 | 3.84× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,000.0 | 1,300.0 | 3.85× faster |
| rollaxis | 16 × 64 | 504.5 | 131.0 | 3.85× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,850.0 | 480.0 | 3.85× faster |
| rollaxis | 1 × 3 | 507.0 | 131.5 | 3.86× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 437.8 | 113.3 | 3.86× faster |
| integer operator.true divide | 3 elements, int64 | 565.6 | 146.1 | 3.87× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,500.0 | 900.0 | 3.89× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,500.0 | 900.0 | 3.89× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,700.0 | 950.0 | 3.89× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 3,900.0 | 1,000.0 | 3.90× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,900.0 | 1,000.0 | 3.90× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,900.0 | 1,000.0 | 3.90× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,950.0 | 500.0 | 3.90× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,900.0 | 1,000.0 | 3.90× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,950.0 | 500.0 | 3.90× faster |
| broadcast shapes | 3 elements | 905.5 | 232.0 | 3.90× faster |
| Output reuse: argmax | 8 × 3, float64 | 820.0 | 210.0 | 3.90× faster |
| Output reuse: radians | 512 × 3, float64 | 1,690.0 | 430.0 | 3.93× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 449.3 | 114.1 | 3.94× faster |
| Output reuse: nanmax | 512 × 3, float64 | 9,105.0 | 2,310.0 | 3.94× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 443.9 | 112.6 | 3.94× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,550.0 | 900.0 | 3.94× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,550.0 | 900.0 | 3.94× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,750.0 | 950.0 | 3.95× faster |
| Output reuse: argmin | 8 × 3, float64 | 830.0 | 210.0 | 3.95× faster |
| 3D vector addition | existing row, tuple as left operand | 449.2 | 113.4 | 3.96× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,470.0 | 370.0 | 3.97× faster |
| matmul | 1,024 elements | 930.1 | 234.1 | 3.97× faster |
| Output reuse: cumprod | 512 × 3, float64 | 5,010.0 | 1,260.0 | 3.98× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 445.0 | 111.7 | 3.98× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,800.0 | 1,200.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,600.0 | 900.0 | 4.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,600.0 | 900.0 | 4.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,600.0 | 1,400.0 | 4.00× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,600.0 | 1,400.0 | 4.00× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 5,200.0 | 1,300.0 | 4.00× faster |
| in-place mod | 1,024 elements | 2,200.0 | 550.0 | 4.00× faster |
| Output reuse: cumsum | 512 × 3, float64 | 5,040.0 | 1,260.0 | 4.00× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 29,350.1 | 7,335.0 | 4.00× faster |
| isposinf | 1,024 elements | 1,394.5 | 347.5 | 4.01× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 452.0 | 112.6 | 4.01× faster |
| degrees | 1,024 elements | 1,188.7 | 295.5 | 4.02× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,275.0 | 1,310.0 | 4.03× faster |
| Output reuse: sum Boolean rows | 512 × 64, bool | 12,131.0 | 3,010.5 | 4.03× faster |
| repeat | 1,024 elements | 1,847.5 | 457.0 | 4.04× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,780.0 | 440.0 | 4.05× faster |
| Array method: all | 3 elements | 617.4 | 152.2 | 4.06× faster |
| 2D vector addition | existing row, tuple as right operand | 452.5 | 111.5 | 4.06× faster |
| rad2deg | 1,024 elements | 1,187.7 | 292.0 | 4.07× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 2,850.0 | 700.0 | 4.07× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 452.9 | 111.1 | 4.08× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,300.0 | 1,300.0 | 4.08× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,900.0 | 1,200.0 | 4.08× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,900.0 | 1,200.0 | 4.08× faster |
| expand dims | 3 elements | 1,190.5 | 291.5 | 4.08× faster |
| integer true divide | 1,024 elements, int64 | 1,214.4 | 297.3 | 4.08× faster |
| expand dims | 1,024 elements | 1,183.0 | 289.5 | 4.09× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 12,300.0 | 3,000.0 | 4.10× faster |
| radians | 1,024 elements | 1,251.9 | 305.2 | 4.10× faster |
| integer divide | 1,024 elements, int64 | 1,218.9 | 297.1 | 4.10× faster |
| broadcast to | 1,024 elements | 1,593.0 | 387.5 | 4.11× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,480.0 | 360.0 | 4.11× faster |
| 2D vector subtraction | existing row, tuple as right operand | 461.0 | 112.1 | 4.11× faster |
| Array protocol: reversed | 1,024 int64 elements | 21,788.5 | 5,285.6 | 4.12× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 3,300.0 | 800.0 | 4.12× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 9,500.0 | 2,300.0 | 4.13× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 30,340.0 | 7,345.0 | 4.13× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,235.2 | 298.8 | 4.13× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 700.0 | 4.14× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,495.0 | 360.0 | 4.15× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,500.0 | 600.0 | 4.17× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,500.0 | 600.0 | 4.17× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,500.0 | 600.0 | 4.17× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,000.0 | 1,200.0 | 4.17× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,600.0 | 1,100.0 | 4.18× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,600.0 | 1,100.0 | 4.18× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 4,600.0 | 1,100.0 | 4.18× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,980.0 | 950.0 | 4.19× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,100.0 | 500.0 | 4.20× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,100.0 | 500.0 | 4.20× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,990.0 | 950.0 | 4.20× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 840.0 | 200.0 | 4.20× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 630.0 | 150.0 | 4.20× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 11,800.0 | 2,800.0 | 4.21× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 3,015.0 | 715.0 | 4.22× faster |
| 3D vector addition | existing row, tuple as right operand | 473.4 | 111.9 | 4.23× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,500.0 | 1,300.0 | 4.23× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,780.0 | 420.0 | 4.24× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,420.0 | 570.0 | 4.25× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,400.0 | 800.0 | 4.25× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,100.0 | 1,200.0 | 4.25× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 11,900.0 | 2,800.0 | 4.25× faster |
| cumsum | 1,024 elements | 4,573.0 | 1,075.0 | 4.25× faster |
| 3D vector subtraction | existing row, tuple as left operand | 500.4 | 117.6 | 4.26× faster |
| 3D vector subtraction | existing row, tuple as right operand | 476.0 | 111.7 | 4.26× faster |
| unique: return index | 512 elements | 8,575.0 | 2,010.0 | 4.27× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 12,800.0 | 3,000.0 | 4.27× faster |
| array split | 1,024 elements | 4,392.5 | 1,027.5 | 4.27× faster |
| ptp | 1,024 elements | 1,597.5 | 373.5 | 4.28× faster |
| clip | 1,024 elements | 1,635.3 | 381.4 | 4.29× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,770.0 | 410.0 | 4.32× faster |
| indices | 32 × 32 | 2,337.0 | 541.0 | 4.32× faster |
| zeros like: dtype=bool | 8 elements | 800.0 | 185.0 | 4.32× faster |
| full | 3 elements | 489.0 | 113.0 | 4.33× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,600.0 | 600.0 | 4.33× faster |
| array split | 3 elements | 3,961.5 | 913.5 | 4.34× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,340.0 | 1,000.0 | 4.34× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 487.8 | 112.1 | 4.35× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,920.0 | 440.0 | 4.36× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,500.0 | 800.0 | 4.38× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,320.0 | 530.0 | 4.38× faster |
| zeros like: dtype=int | 8 elements | 790.0 | 180.0 | 4.39× faster |
| linspace: endpoint=False | 512 samples | 3,010.0 | 685.0 | 4.39× faster |
| meshgrid | two 3-element vectors | 7,231.0 | 1,645.5 | 4.39× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,200.0 | 500.0 | 4.40× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 500.0 | 4.40× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 500.0 | 4.40× faster |
| operator.matmul | 3 elements | 438.5 | 99.5 | 4.41× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 10,200.0 | 2,300.0 | 4.43× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,750.0 | 845.0 | 4.44× faster |
| vecdot | 1,024 elements | 845.5 | 190.5 | 4.44× faster |
| Output reuse: prod | 512 × 3, float64 | 4,330.0 | 975.0 | 4.44× faster |
| split | 1,024 elements | 4,898.0 | 1,102.5 | 4.44× faster |
| zeros like: dtype=float | 8 elements | 800.0 | 180.0 | 4.44× faster |
| Array protocol: iter | 1,024 int64 elements | 23,100.0 | 5,196.2 | 4.45× faster |
| Output reuse: amax | 512 × 3, float64 | 8,945.0 | 2,010.0 | 4.45× faster |
| full like | 3 elements | 624.5 | 140.0 | 4.46× faster |
| zeros like: dtype=bool | 512 elements | 850.0 | 190.0 | 4.47× faster |
| Arguments: var ddof | 512 × 3, float64 | 16,755.0 | 3,740.0 | 4.48× faster |
| hypot | 1,024 elements | 4,277.3 | 953.1 | 4.49× faster |
| around | 1,024 elements | 893.5 | 199.0 | 4.49× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,250.0 | 500.0 | 4.50× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,600.0 | 800.0 | 4.50× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 27,040.0 | 5,970.0 | 4.53× faster |
| Arguments: var correction | 512 × 3, float64 | 17,575.0 | 3,880.0 | 4.53× faster |
| repeat | 3 elements | 644.5 | 141.5 | 4.55× faster |
| 2D vector cross product | pre-existing rows | 329.4 | 72.2 | 4.56× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,650.0 | 800.0 | 4.56× faster |
| split | 3 elements | 4,410.0 | 965.5 | 4.57× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| interp.unordered | 3 elements | 551.0 | 120.0 | 4.59× faster |
| Output reuse: var | 512 × 3, float64 | 17,510.0 | 3,810.0 | 4.60× faster |
| Arguments: var dtype | 512 × 3, float64 | 16,650.0 | 3,620.0 | 4.60× faster |
| array | 1,024 elements | 18,585.0 | 4,027.8 | 4.61× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,700.0 | 800.0 | 4.62× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,700.0 | 800.0 | 4.62× faster |
| Output reuse: sum Boolean rows | 8 × 64, bool | 1,543.5 | 331.5 | 4.66× faster |
| interp | 3 elements | 557.0 | 119.5 | 4.66× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 5,600.0 | 1,200.0 | 4.67× faster |
| Output reuse: stack | 512 × 3, float64 | 4,985.0 | 1,060.0 | 4.70× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,320.0 | 280.0 | 4.71× faster |
| round | 1,024 elements | 875.7 | 185.6 | 4.72× faster |
| distance | 1,024 elements | 1,824.2 | 386.4 | 4.72× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,610.0 | 340.0 | 4.74× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,800.0 | 800.0 | 4.75× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,800.0 | 800.0 | 4.75× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,570.0 | 540.0 | 4.76× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,720.0 | 990.0 | 4.77× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 6,200.0 | 1,300.0 | 4.77× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 28,330.0 | 5,930.0 | 4.78× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,715.0 | 980.0 | 4.81× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,420.0 | 500.0 | 4.84× faster |
| unique with inverse indices | 512 elements, int64, reversed | 11,150.0 | 2,300.0 | 4.85× faster |
| broadcast to | 3 elements | 1,850.0 | 381.5 | 4.85× faster |
| zeros like: dtype=float | 512 elements | 970.0 | 200.0 | 4.85× faster |
| argwhere | 1,024 elements | 3,775.6 | 777.3 | 4.86× faster |
| 2D vector dot product | pre-existing rows | 368.6 | 75.8 | 4.86× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,900.0 | 800.0 | 4.88× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,900.0 | 800.0 | 4.88× faster |
| operator.matmul | 1,024 elements | 870.0 | 178.0 | 4.89× faster |
| 3D vector dot product | pre-existing rows | 361.6 | 73.9 | 4.89× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 9,300.0 | 1,900.0 | 4.89× faster |
| zeros like: dtype=int | 512 elements | 980.0 | 200.0 | 4.90× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,460.0 | 500.0 | 4.92× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 9,350.0 | 1,900.0 | 4.92× faster |
| dot | 3 elements | 377.0 | 76.5 | 4.93× faster |
| prod | 1,024 elements | 2,208.5 | 446.5 | 4.95× faster |
| inner | 3 elements | 458.5 | 92.0 | 4.98× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 500.0 | 5.00× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 9,500.0 | 1,900.0 | 5.00× faster |
| Output reuse: logical and | 512 × 3, float64 | 1,910.0 | 380.0 | 5.03× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,320.0 | 660.0 | 5.03× faster |
| squared length | 1,024 elements | 817.7 | 162.1 | 5.04× faster |
| inner | 1,024 elements | 890.5 | 176.5 | 5.05× faster |
| dot | 1,024 elements | 793.1 | 156.9 | 5.05× faster |
| amax | 1,024 elements | 1,042.3 | 206.1 | 5.06× faster |
| Output reuse: take | 512 × 3, float64 | 2,130.0 | 420.0 | 5.07× faster |
| Array method: mean | 1,024 elements | 1,587.5 | 312.5 | 5.08× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,100.0 | 1,200.0 | 5.08× faster |
| interp | 1,024 elements | 3,553.5 | 690.5 | 5.15× faster |
| linalg.det | 32 × 32 | 6,278.6 | 1,220.0 | 5.15× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 11,600.0 | 2,250.0 | 5.16× faster |
| bincount | 1,024 elements | 1,258.5 | 243.0 | 5.18× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,765.0 | 340.0 | 5.19× faster |
| determinant | 32 × 32 | 6,605.2 | 1,270.4 | 5.20× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,040.0 | 200.0 | 5.20× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,600.0 | 500.0 | 5.20× faster |
| nonzero | 1,024 elements | 2,306.0 | 440.0 | 5.24× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,040.0 | 1,720.0 | 5.26× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,700.0 | 700.0 | 5.29× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,700.0 | 700.0 | 5.29× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,700.0 | 2,400.0 | 5.29× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,270.0 | 240.0 | 5.29× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,650.0 | 500.0 | 5.30× faster |
| amin | 1,024 elements | 1,033.5 | 194.3 | 5.32× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 3,140.0 | 590.0 | 5.32× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,570.0 | 670.0 | 5.33× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,400.0 | 1,200.0 | 5.33× faster |
| Output reuse: round | 8 × 3, float64 | 800.0 | 150.0 | 5.33× faster |
| flatnonzero | 1,024 elements | 2,725.5 | 510.5 | 5.34× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,300.0 | 800.0 | 5.38× faster |
| 2D vector squared length | pre-existing rows | 387.1 | 71.7 | 5.40× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 500.0 | 5.40× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,895.0 | 350.0 | 5.41× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,710.0 | 500.0 | 5.42× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,800.0 | 700.0 | 5.43× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,800.0 | 700.0 | 5.43× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,800.0 | 700.0 | 5.43× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,880.0 | 530.0 | 5.43× faster |
| hstack | 3 elements | 911.1 | 165.7 | 5.50× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,400.0 | 800.0 | 5.50× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,900.0 | 345.0 | 5.51× faster |
| Array method: mean | 3 elements | 1,402.5 | 254.0 | 5.52× faster |
| 3D vector squared length | pre-existing rows | 390.0 | 70.4 | 5.54× faster |
| diagflat | 32 elements | 2,537.5 | 456.0 | 5.56× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,900.0 | 700.0 | 5.57× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,500.0 | 1,700.0 | 5.59× faster |
| argmin | 1,024 elements | 1,048.0 | 186.5 | 5.62× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,500.0 | 800.0 | 5.62× faster |
| squared length | 3 elements | 391.2 | 69.5 | 5.63× faster |
| isclose | 1,024 elements | 10,217.0 | 1,807.0 | 5.65× faster |
| Arguments: unique options | 512 elements | 16,580.0 | 2,930.0 | 5.66× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 13,300.0 | 2,350.0 | 5.66× faster |
| unique: return index, return counts, return inverse | 512 elements | 16,830.0 | 2,950.0 | 5.71× faster |
| ones | 3 elements | 538.6 | 94.4 | 5.71× faster |
| Output reuse: prod | 8 × 3, float64 | 1,330.0 | 230.0 | 5.78× faster |
| Array protocol: contains | 1,024 int64 elements | 1,241.9 | 214.5 | 5.79× faster |
| ravel multi index | 1,024 elements | 3,736.5 | 643.5 | 5.81× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,630.0 | 280.0 | 5.82× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,050.0 | 180.0 | 5.83× faster |
| 2D roll | 48 × 64, shifts (1, -1) | 6,745.0 | 1,147.0 | 5.88× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 10,320.0 | 1,750.0 | 5.90× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 10,115.0 | 1,710.0 | 5.92× faster |
| zeros like | 1,024 elements | 933.1 | 157.0 | 5.94× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,070.0 | 180.0 | 5.94× faster |
| Output reuse: take | 8 × 3, float64 | 1,130.0 | 190.0 | 5.95× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,680.0 | 450.0 | 5.96× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 10,065.0 | 1,690.0 | 5.96× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,860.0 | 480.0 | 5.96× faster |
| Output reuse: amin | 512 × 3, float64 | 8,480.0 | 1,420.0 | 5.97× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 500.0 | 6.00× faster |
| Output reuse: sum | 8 × 3, float64 | 1,410.0 | 235.0 | 6.00× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 3,050.0 | 505.0 | 6.04× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 11,500.0 | 1,900.0 | 6.05× faster |
| Output reuse: nansum | 512 × 3, float64 | 8,085.0 | 1,330.0 | 6.08× faster |
| Output reuse: amax | 8 × 3, float64 | 1,460.0 | 240.0 | 6.08× faster |
| around | 3 elements | 729.0 | 119.5 | 6.10× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,040.0 | 170.0 | 6.12× faster |
| Arguments: sort descending | 512 × 3, float64 | 6,880.0 | 1,120.0 | 6.14× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,050.0 | 170.0 | 6.18× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 15,455.0 | 2,500.0 | 6.18× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 11,750.0 | 1,900.0 | 6.18× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,850.0 | 1,100.0 | 6.23× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,745.0 | 440.0 | 6.24× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,200.0 | 830.0 | 6.27× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 11,300.0 | 1,800.0 | 6.28× faster |
| argmin | 3 elements | 775.5 | 123.5 | 6.28× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 2,010.0 | 320.0 | 6.28× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,760.0 | 280.0 | 6.29× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,800.0 | 600.0 | 6.33× faster |
| unique: return index | 8 elements | 2,790.0 | 440.0 | 6.34× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,270.0 | 200.0 | 6.35× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,200.0 | 500.0 | 6.40× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,310.0 | 1,140.0 | 6.41× faster |
| outer | 3 elements | 1,092.5 | 170.0 | 6.43× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,500.0 | 700.0 | 6.43× faster |
| sum | 1,024 elements | 1,154.6 | 178.7 | 6.46× faster |
| random.uniform | 3 elements | 1,116.0 | 172.0 | 6.49× faster |
| Output reuse: isneginf | 8 × 3, float64 | 910.0 | 140.0 | 6.50× faster |
| searchsorted | 3 elements | 630.5 | 97.0 | 6.50× faster |
| Output reuse: all | 8 × 3, float64 | 1,370.0 | 210.0 | 6.52× faster |
| linspace | 1,024 elements | 3,186.6 | 488.3 | 6.53× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 1,700.0 | 6.53× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,110.0 | 170.0 | 6.53× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 6,140.0 | 935.0 | 6.57× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 7,250.0 | 1,100.0 | 6.59× faster |
| linspace: dtype=float64 | 8 samples | 3,040.0 | 460.0 | 6.61× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 12,600.0 | 1,900.0 | 6.63× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 7,300.0 | 1,100.0 | 6.64× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,000.0 | 600.0 | 6.67× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,000.0 | 600.0 | 6.67× faster |
| Output reuse: any | 8 × 3, float64 | 1,400.0 | 210.0 | 6.67× faster |
| Output reuse: amin | 8 × 3, float64 | 1,470.0 | 220.0 | 6.68× faster |
| round | 3 elements | 662.6 | 99.0 | 6.69× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 11,400.0 | 1,700.0 | 6.71× faster |
| linspace: dtype=int64 | 8 samples | 3,495.0 | 520.0 | 6.72× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,800.0 | 1,900.0 | 6.74× faster |
| ones like | 3 elements | 807.0 | 119.5 | 6.75× faster |
| argsort | 3 elements, non-monotonic | 897.5 | 132.0 | 6.80× faster |
| diagflat | 3 elements | 2,372.5 | 348.5 | 6.81× faster |
| allclose | 1,024 elements | 11,370.5 | 1,649.0 | 6.90× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,900.0 | 1,000.0 | 6.90× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 29,805.1 | 4,290.0 | 6.95× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,325.0 | 190.0 | 6.97× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,700.0 | 1,100.0 | 7.00× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,700.0 | 1,100.0 | 7.00× faster |
| argmax | 3 elements | 882.5 | 125.5 | 7.03× faster |
| linspace: retstep=True | 8 samples | 2,815.0 | 400.0 | 7.04× faster |
| tile | 1,024 elements | 2,262.0 | 320.5 | 7.06× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,900.0 | 550.0 | 7.09× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,280.0 | 180.0 | 7.11× faster |
| unique with inverse indices | 512 elements, float64, reversed | 12,100.0 | 1,700.0 | 7.12× faster |
| linspace: dtype=bool | 8 samples | 3,280.0 | 460.0 | 7.13× faster |
| linspace: endpoint=False | 8 samples | 2,580.0 | 360.0 | 7.17× faster |
| zeros like | 3 elements | 681.4 | 94.8 | 7.19× faster |
| ptp | 3 elements | 1,396.5 | 193.5 | 7.22× faster |
| any | 3 elements | 1,190.5 | 164.5 | 7.24× faster |
| cumsum | 3 elements | 1,014.0 | 140.0 | 7.24× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,300.0 | 1,000.0 | 7.30× faster |
| Arguments: interp period | 8 elements | 5,770.0 | 790.0 | 7.30× faster |
| Arguments: argsort descending | 512 × 3, float64 | 8,230.0 | 1,120.0 | 7.35× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,350.0 | 1,000.0 | 7.35× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,310.0 | 450.0 | 7.36× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,700.0 | 500.0 | 7.40× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,700.0 | 500.0 | 7.40× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 11,850.0 | 1,600.0 | 7.41× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,130.0 | 150.0 | 7.53× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 26,285.0 | 3,460.0 | 7.60× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,800.0 | 500.0 | 7.60× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,800.0 | 500.0 | 7.60× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,450.0 | 190.0 | 7.63× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,900.0 | 900.0 | 7.67× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,655.0 | 3,470.0 | 7.68× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,860.0 | 240.0 | 7.75× faster |
| prod | 3 elements | 967.0 | 124.5 | 7.77× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 13,500.0 | 1,735.0 | 7.78× faster |
| isneginf | 3 elements | 845.0 | 108.0 | 7.82× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,630.0 | 3,500.0 | 7.89× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 28,500.0 | 3,600.0 | 7.92× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 27,795.0 | 3,480.0 | 7.99× faster |
| indices | 2 × 2 | 1,692.0 | 211.0 | 8.02× faster |
| 3D vector squared distance | pre-existing rows | 615.0 | 76.6 | 8.03× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,300.0 | 900.0 | 8.11× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,500.0 | 800.0 | 8.12× faster |
| any | 1,024 elements | 1,349.0 | 166.0 | 8.13× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,790.0 | 220.0 | 8.14× faster |
| cumprod | 3 elements | 990.3 | 121.6 | 8.14× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,875.0 | 230.0 | 8.15× faster |
| interp.periodic | 3 elements | 6,646.5 | 812.0 | 8.19× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 28,310.0 | 3,435.0 | 8.24× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 30,000.0 | 3,640.0 | 8.24× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,600.0 | 800.0 | 8.25× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,600.0 | 800.0 | 8.25× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,840.0 | 220.0 | 8.36× faster |
| interp.unordered | 1,024 elements | 43,898.0 | 5,243.0 | 8.37× faster |
| 2D vector squared distance | pre-existing rows | 614.7 | 73.4 | 8.37× faster |
| amax | 3 elements | 936.4 | 110.9 | 8.44× faster |
| squared distance | 3 elements | 626.2 | 73.8 | 8.49× faster |
| sum | 3 elements | 952.5 | 110.6 | 8.61× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,900.0 | 800.0 | 8.62× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,900.0 | 800.0 | 8.62× faster |
| mean | 1,024 elements | 1,926.0 | 222.0 | 8.68× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,000.0 | 800.0 | 8.75× faster |
| var | 1,024 elements | 5,507.5 | 628.0 | 8.77× faster |
| std | 1,024 elements | 6,028.5 | 672.0 | 8.97× faster |
| clip | 3 elements | 1,316.6 | 146.3 | 9.00× faster |
| roll | 1,024 elements | 4,597.0 | 506.0 | 9.08× faster |
| cross | 1,024 × 3 | 16,379.0 | 1,798.8 | 9.11× faster |
| amin | 3 elements | 981.2 | 107.1 | 9.16× faster |
| isposinf | 3 elements | 1,026.5 | 109.5 | 9.37× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,970.0 | 210.0 | 9.38× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,355.1 | 250.0 | 9.42× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,360.0 | 250.0 | 9.44× faster |
| linalg.norm | 3 elements | 754.9 | 79.9 | 9.45× faster |
| sin | 1,024 elements | 4,076.4 | 429.4 | 9.49× faster |
| 2D vector length (norm) | pre-existing rows | 765.8 | 80.2 | 9.55× faster |
| Output reuse: any | 512 × 3, float64 | 4,900.0 | 510.0 | 9.61× faster |
| 2D vector distance | pre-existing rows | 1,051.9 | 109.0 | 9.65× faster |
| 3D vector length (norm) | pre-existing rows | 773.4 | 80.0 | 9.67× faster |
| Output reuse: logical or | 512 × 3, float64 | 1,840.0 | 190.0 | 9.68× faster |
| fabs | 1,024 elements | 2,194.0 | 226.0 | 9.71× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,800.0 | 700.0 | 9.71× faster |
| 2D roll | 8 × 12, shifts (1, -1) | 5,910.0 | 605.5 | 9.76× faster |
| distance | 3 elements | 1,045.5 | 105.7 | 9.89× faster |
| Output reuse: mean | 8 × 3, float64 | 2,510.0 | 250.0 | 10.04× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 8,500.0 | 845.0 | 10.06× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 7,550.0 | 750.0 | 10.07× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,050.0 | 600.0 | 10.08× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,770.0 | 175.0 | 10.11× faster |
| 3D vector distance | pre-existing rows | 1,060.8 | 104.5 | 10.15× faster |
| tan | 1,024 elements | 4,593.3 | 452.1 | 10.16× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,100.0 | 600.0 | 10.17× faster |
| unique with inverse indices | 8 elements, int64, reversed | 6,200.0 | 600.0 | 10.33× faster |
| cos | 1,024 elements | 4,438.6 | 428.7 | 10.35× faster |
| Output reuse: all | 512 × 3, float64 | 5,020.0 | 480.0 | 10.46× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 19,844.0 | 1,892.0 | 10.49× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 6,300.0 | 600.0 | 10.50× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,450.0 | 600.0 | 10.75× faster |
| all | 3 elements | 1,203.2 | 111.4 | 10.80× faster |
| mean | 3 elements | 1,685.5 | 156.0 | 10.80× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,980.0 | 180.0 | 11.00× faster |
| determinant | 3 × 3 | 1,482.8 | 132.5 | 11.19× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 6,800.0 | 600.0 | 11.33× faster |
| linalg.det | 3 × 3 | 1,477.8 | 129.2 | 11.44× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,090.0 | 270.0 | 11.44× faster |
| sort | 1,024 elements, non-monotonic, repeated | 18,954.5 | 1,656.0 | 11.45× faster |
| linspace: array endpoints, axis=1 | 512 samples | 12,290.0 | 1,070.0 | 11.49× faster |
| Arguments: sort descending | 8 × 3, float64 | 2,560.0 | 220.0 | 11.64× faster |
| nansum | 1,024 elements, finite/NaN | 4,347.0 | 373.0 | 11.65× faster |
| Output reuse: var | 8 × 3, float64 | 5,585.0 | 475.0 | 11.76× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,900.0 | 240.0 | 12.08× faster |
| linspace | 3 elements | 2,444.1 | 199.9 | 12.23× faster |
| unique with inverse indices | 8 elements, float64, reversed | 7,350.0 | 600.0 | 12.25× faster |
| unique: return counts | 8 elements | 5,065.0 | 410.0 | 12.35× faster |
| random.randint | 3 elements | 2,749.5 | 221.5 | 12.41× faster |
| normalize | 3 elements | 1,150.4 | 92.5 | 12.44× faster |
| Output reuse: std | 8 × 3, float64 | 5,870.0 | 470.0 | 12.49× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 28,085.0 | 2,150.0 | 13.06× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 29,075.0 | 2,225.0 | 13.07× faster |
| argwhere | 3 elements | 1,546.1 | 118.0 | 13.10× faster |
| mean method: out | 512 × 4 × 3, float64 | 27,200.0 | 2,050.0 | 13.27× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 27,265.0 | 2,050.0 | 13.30× faster |
| 3D vector normalization | pre-existing rows | 1,231.6 | 92.6 | 13.30× faster |
| 2D vector normalization | pre-existing rows | 1,235.2 | 92.4 | 13.37× faster |
| roll | 3 elements | 4,285.0 | 320.0 | 13.39× faster |
| unique: return index, return counts, return inverse | 8 elements | 8,865.0 | 660.0 | 13.43× faster |
| Arguments: unique equal nan | 8 elements | 5,295.0 | 390.0 | 13.58× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 26,310.0 | 1,920.0 | 13.70× faster |
| mean function: out | 512 × 4 × 3, float64 | 26,310.0 | 1,910.0 | 13.77× faster |
| linspace: array endpoints, axis=1 | 8 samples | 7,895.0 | 570.0 | 13.85× faster |
| tile | 3 elements | 1,947.5 | 139.0 | 14.01× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,475.0 | 390.0 | 14.04× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 32,015.0 | 2,270.0 | 14.10× faster |
| Arguments: var correction | 8 × 3, float64 | 5,715.0 | 400.0 | 14.29× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 8,080.0 | 550.0 | 14.69× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,750.0 | 390.0 | 14.74× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 31,445.0 | 2,120.0 | 14.83× faster |
| Arguments: unique options | 8 elements | 8,605.0 | 580.0 | 14.84× faster |
| nanmax | 3 elements, finite/NaN | 1,659.0 | 109.5 | 15.15× faster |
| nanmin | 3 elements, finite/NaN | 1,682.5 | 110.0 | 15.30× faster |
| Array protocol: contains | 3 int64 elements | 1,018.1 | 64.5 | 15.78× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 24,275.1 | 1,530.0 | 15.87× faster |
| Arguments: std correction | 8 × 3, float64 | 5,990.0 | 360.0 | 16.64× faster |
| sum method: out | 512 × 4 × 3, float64 | 24,175.0 | 1,440.0 | 16.79× faster |
| unique | 1,024 elements | 8,214.5 | 486.2 | 16.90× faster |
| Arguments: std dtype | 8 × 3, float64 | 6,080.0 | 350.0 | 17.37× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,780.0 | 320.0 | 18.06× faster |
| sum function: out | 512 × 4 × 3, float64 | 26,870.1 | 1,480.0 | 18.16× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 26,320.1 | 1,420.0 | 18.54× faster |
| Output reuse: ptp | 512 × 3, float64 | 16,210.0 | 810.0 | 20.01× faster |
| nansum | 3 elements, finite/NaN | 2,327.5 | 110.0 | 21.16× faster |
| unique | 3 elements | 4,800.0 | 223.5 | 21.48× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 20,605.0 | 680.0 | 30.30× faster |
| isclose | 3 elements | 8,336.0 | 272.5 | 30.59× faster |
| unique: axis=0, return index | 8 × 2 | 16,030.0 | 520.0 | 30.83× faster |
| unique: axis=0, return counts | 512 × 2 | 140,895.0 | 4,550.0 | 30.97× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 23,115.0 | 740.0 | 31.24× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 156,920.0 | 4,870.0 | 32.22× faster |
| std | 3 elements | 5,211.0 | 155.0 | 33.62× faster |
| unique: axis=0, return counts | 8 × 2 | 19,400.0 | 560.0 | 34.64× faster |
| unique: axis=0, return index | 512 × 2 | 142,115.1 | 3,870.0 | 36.72× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 192,140.1 | 5,170.0 | 37.16× faster |
| var | 3 elements | 4,854.0 | 114.5 | 42.39× faster |
| allclose | 3 elements | 9,512.0 | 164.0 | 58.00× faster |
| 3D vector cross product | pre-existing rows | 10,984.0 | 99.0 | 110.95× faster |
| Array protocol: repr | 3 int64 elements | 12,892.5 | 107.9 | 119.49× faster |
| cross | 3 elements | 11,604.0 | 95.1 | 122.02× faster |
| coplanar | 4 points | 13,626.5 | 51.0 | 267.19× faster |
| coplanar | 1,024 points | 700,031.6 | 1,184.5 | 590.99× faster |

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
