# nvarray full benchmark (aarch64, linux)

**2026-12-16 15:31 MST** · **4034 benchmark measurements** · **2017 NumPy comparisons**

nvarray faster than NumPy: **2012/2017**
Median nvarray vs NumPy: **2.77× faster** · Average nvarray vs NumPy: **4.33× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| asarray **NumPy wins** | 1,024 elements | 65.5 | 68.0 | 1.04× slower |
| asarray **NumPy wins** | 3 elements | 66.5 | 68.5 | 1.03× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 53.7 | 54.9 | 1.02× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 68.5 | 69.5 | 1.01× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 69.0 | 69.5 | 1.01× slower |
| Array method: tolist | 3 elements | 128.1 | 126.9 | 1.01× faster |
| Array protocol: len | 1,024 int64 elements | 54.3 | 53.4 | 1.02× faster |
| Array method: tobytes | 1,024 elements | 214.1 | 207.4 | 1.03× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 73,441.5 | 70,195.0 | 1.05× faster |
| Array method: tobytes | 3 elements | 96.4 | 91.9 | 1.05× faster |
| Arguments: array copy | 8 × 3, float64 | 145.0 | 135.0 | 1.07× faster |
| Arguments: asarray copy | 8 × 3, float64 | 140.0 | 130.0 | 1.08× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 90,499.5 | 83,906.0 | 1.08× faster |
| Array method: reshape | 1,024 elements | 166.8 | 154.1 | 1.08× faster |
| Array method: tolist | 1,024 elements | 17,636.0 | 16,255.0 | 1.08× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 71,000.0 | 64,147.5 | 1.11× faster |
| Array protocol: reversed | 3 int64 elements | 281.8 | 254.1 | 1.11× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 59,142.0 | 51,626.0 | 1.15× faster |
| Array method: transpose | 3 elements | 188.5 | 164.0 | 1.15× faster |
| Arguments: asarray copy | 512 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| Array method: tolist.rows | 3 × 3 float64 | 233.0 | 201.5 | 1.16× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 139.0 | 117.0 | 1.19× faster |
| Array method: transpose | 1,024 elements | 194.0 | 163.0 | 1.19× faster |
| Arguments: array copy | 512 × 3, float64 | 155.0 | 130.0 | 1.19× faster |
| Array method: ravel | 3 elements | 114.6 | 95.2 | 1.20× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,258.4 | 1,040.3 | 1.21× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 13,795.0 | 11,210.0 | 1.23× faster |
| Arguments: astype copy | 8 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 500.0 | 400.0 | 1.25× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 500.0 | 400.0 | 1.25× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 500.0 | 400.0 | 1.25× faster |
| zeros | 1,024 elements | 210.8 | 166.1 | 1.27× faster |
| nvarray | 3 elements | 129.2 | 100.8 | 1.28× faster |
| Array method: reshape | 3 elements | 166.3 | 129.4 | 1.29× faster |
| Array method: ravel | 1,024 elements | 117.3 | 91.0 | 1.29× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,378.9 | 1,066.5 | 1.29× faster |
| nvarray | 1,024 elements | 204.7 | 156.6 | 1.31× faster |
| Arguments: astype copy | 512 × 3, float64 | 170.0 | 130.0 | 1.31× faster |
| empty | 1,024 elements | 148.1 | 111.7 | 1.33× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| random.seed | seed value | 1,334.5 | 972.5 | 1.37× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 13,890.0 | 10,005.0 | 1.39× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 14,015.0 | 10,090.0 | 1.39× faster |
| Output reuse: sqrt | 512 × 3, float64 | 850.0 | 610.0 | 1.39× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 700.0 | 500.0 | 1.40× faster |
| zeros | 3 elements | 135.5 | 96.4 | 1.41× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 850.0 | 600.0 | 1.42× faster |
| empty | 3 elements | 130.8 | 92.2 | 1.42× faster |
| 2D tile | 2 × 3, reps (2, 2) | 2,240.0 | 1,575.0 | 1.42× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,000.0 | 700.0 | 1.43× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,000.0 | 700.0 | 1.43× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,000.0 | 700.0 | 1.43× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,300.0 | 900.0 | 1.44× faster |
| sqrt | 1,024 elements | 603.8 | 416.6 | 1.45× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 800.0 | 550.0 | 1.45× faster |
| multiply | 1,024 elements | 450.9 | 308.6 | 1.46× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,857.2 | 1,945.4 | 1.47× faster |
| integer subtract | 1,024 elements, int64 | 463.9 | 315.4 | 1.47× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,400.0 | 950.0 | 1.47× faster |
| Arguments: empty like shape | 8 × 3, float64 | 340.0 | 230.0 | 1.48× faster |
| deg2rad | 3 elements | 214.3 | 143.2 | 1.50× faster |
| less | 1,024 elements | 408.1 | 272.7 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 900.0 | 600.0 | 1.50× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,200.0 | 800.0 | 1.50× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,050.0 | 700.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 600.0 | 400.0 | 1.50× faster |
| in-place power | 3 elements | 600.0 | 400.0 | 1.50× faster |
| array | 3 elements | 220.1 | 144.9 | 1.52× faster |
| integer less | 1,024 elements, int64 | 394.6 | 258.9 | 1.52× faster |
| float64 | scalar 1,024 | 123.0 | 80.5 | 1.53× faster |
| integer operator.equal | 1,024 elements, int64 | 414.0 | 270.8 | 1.53× faster |
| remainder | 3 elements | 261.6 | 171.0 | 1.53× faster |
| Array method: copy | 1,024 elements | 308.5 | 200.8 | 1.54× faster |
| float64 | scalar 3 | 123.0 | 80.0 | 1.54× faster |
| less equal | 1,024 elements | 407.2 | 264.3 | 1.54× faster |
| integer less equal | 1,024 elements, int64 | 395.4 | 256.6 | 1.54× faster |
| integer operator.greater equal | 1,024 elements, int64 | 420.2 | 272.0 | 1.54× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 850.5 | 550.0 | 1.55× faster |
| integer greater | 1,024 elements, int64 | 398.4 | 256.8 | 1.55× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,400.0 | 900.0 | 1.56× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,400.0 | 900.0 | 1.56× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 700.0 | 450.0 | 1.56× faster |
| random.rand | 1,024 elements | 3,780.0 | 2,428.5 | 1.56× faster |
| integer equal | 1,024 elements, int64 | 401.0 | 256.8 | 1.56× faster |
| greater equal | 1,024 elements | 404.2 | 258.8 | 1.56× faster |
| Output reuse: isfinite | 512 × 3, float64 | 470.0 | 300.0 | 1.57× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 700.0 | 1.57× faster |
| iterable | 1,024 elements | 111.0 | 70.5 | 1.57× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,830.0 | 3,690.0 | 1.58× faster |
| equal | 1,024 elements | 423.8 | 268.2 | 1.58× faster |
| arctan | 1,024 elements | 3,408.5 | 2,155.5 | 1.58× faster |
| 2D repeat, axis 0 | 48 × 64, count 2 | 1,611.0 | 1,017.5 | 1.58× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 950.0 | 600.0 | 1.58× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 5,850.0 | 3,690.0 | 1.59× faster |
| Output reuse: multiply | 512 × 3, float64 | 650.0 | 410.0 | 1.59× faster |
| radians | 3 elements | 215.3 | 135.8 | 1.59× faster |
| Array method: copy | 3 elements | 169.1 | 106.5 | 1.59× faster |
| Arguments: fromiter count | 8 Python integers | 580.0 | 365.0 | 1.59× faster |
| integer greater equal | 1,024 elements, int64 | 425.9 | 267.6 | 1.59× faster |
| integer operator.less equal | 1,024 elements, int64 | 413.0 | 258.6 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 800.0 | 500.0 | 1.60× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,800.0 | 3,000.0 | 1.60× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| sqrt out | 512 elements | 480.0 | 300.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 500.0 | 1.60× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,600.0 | 1,000.0 | 1.60× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 500.0 | 1.60× faster |
| integer operator.less | 1,024 elements, int64 | 436.0 | 272.4 | 1.60× faster |
| Array protocol: unpickle | 3 int64 elements | 2,596.9 | 1,620.7 | 1.60× faster |
| mod | 3 elements | 261.4 | 163.1 | 1.60× faster |
| integer operator.greater | 1,024 elements, int64 | 421.7 | 263.0 | 1.60× faster |
| Arguments: bincount weights | 512 elements | 930.0 | 580.0 | 1.60× faster |
| 2D tile | 48 × 64, reps (2, 3) | 6,155.0 | 3,838.0 | 1.60× faster |
| iterable | 3 elements | 111.5 | 69.5 | 1.60× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 15,700.0 | 9,700.0 | 1.62× faster |
| Array method: all | 1,024 elements | 779.5 | 481.6 | 1.62× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,700.0 | 2,900.0 | 1.62× faster |
| integer multiply | 1,024 elements, int64 | 610.0 | 375.6 | 1.62× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,300.0 | 800.0 | 1.62× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| Output reuse: subtract | 512 × 3, float64 | 670.0 | 410.0 | 1.63× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 900.0 | 550.0 | 1.64× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 900.0 | 550.0 | 1.64× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 900.0 | 550.0 | 1.64× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 900.0 | 550.0 | 1.64× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 550.0 | 1.64× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 550.0 | 1.64× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 900.0 | 550.0 | 1.64× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,200.0 | 5,600.0 | 1.64× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,300.0 | 1,400.0 | 1.64× faster |
| Output reuse: nanmax across rows | 512 × 64, float64 | 11,597.0 | 7,030.0 | 1.65× faster |
| Output reuse: arctan | 512 × 3, float64 | 5,230.0 | 3,170.0 | 1.65× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,250.0 | 5,600.0 | 1.65× faster |
| greater | 1,024 elements | 430.8 | 260.7 | 1.65× faster |
| Output reuse: isinf | 512 × 3, float64 | 480.0 | 290.0 | 1.66× faster |
| Array method: flatten | 3 elements | 183.1 | 110.5 | 1.66× faster |
| bitwise xor | 1,024 elements | 506.6 | 305.2 | 1.66× faster |
| Output reuse: nanmin across rows | 512 × 64, float64 | 11,664.0 | 7,024.0 | 1.66× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 9,300.0 | 5,600.0 | 1.66× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 570.0 | 340.0 | 1.68× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 9,400.0 | 5,600.0 | 1.68× faster |
| bitwise and | 1,024 elements | 517.0 | 307.9 | 1.68× faster |
| floor divide | 1,024 elements | 5,051.5 | 3,007.0 | 1.68× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 485.7 | 289.0 | 1.68× faster |
| not equal | 1,024 elements | 458.9 | 272.2 | 1.69× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 490.0 | 290.5 | 1.69× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,350.0 | 800.0 | 1.69× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 650.0 | 1.69× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 1,300.0 | 1.69× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 390.0 | 230.0 | 1.70× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,290.0 | 760.0 | 1.70× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 850.0 | 500.0 | 1.70× faster |
| Output reuse: radians | 8 × 3, float64 | 340.0 | 200.0 | 1.70× faster |
| Output reuse: square | 512 × 3, float64 | 510.0 | 300.0 | 1.70× faster |
| Output reuse: maximum | 512 × 3, float64 | 850.0 | 500.0 | 1.70× faster |
| Output reuse: minimum | 512 × 3, float64 | 850.0 | 500.0 | 1.70× faster |
| arcsinh | 1,024 elements | 6,905.0 | 4,057.5 | 1.70× faster |
| Output reuse: add | 512 × 3, float64 | 700.0 | 410.0 | 1.71× faster |
| isnan | 1,024 elements | 368.0 | 215.5 | 1.71× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 410.0 | 240.0 | 1.71× faster |
| isinf | 1,024 elements | 369.5 | 216.0 | 1.71× faster |
| Array method: flatten | 1,024 elements | 336.5 | 196.7 | 1.71× faster |
| integer operator.subtract | 1,024 elements, int64 | 506.9 | 296.3 | 1.71× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,200.0 | 700.0 | 1.71× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 600.0 | 350.0 | 1.71× faster |
| divide | 3 elements | 242.3 | 141.1 | 1.72× faster |
| operator.xor | 1,024 elements | 498.7 | 289.9 | 1.72× faster |
| integer maximum | 1,024 elements, int64 | 422.4 | 245.4 | 1.72× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,930.0 | 1,120.0 | 1.72× faster |
| integer operator.multiply | 1,024 elements, int64 | 635.7 | 368.8 | 1.72× faster |
| bitwise or | 1,024 elements | 495.3 | 287.3 | 1.72× faster |
| integer operator.not equal | 1,024 elements, int64 | 448.4 | 259.8 | 1.73× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 950.0 | 550.0 | 1.73× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 380.0 | 220.0 | 1.73× faster |
| Arguments: empty like shape | 512 × 3, float64 | 380.0 | 220.0 | 1.73× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,350.0 | 780.0 | 1.73× faster |
| sin out | 8 elements | 330.0 | 190.0 | 1.74× faster |
| arctan2 | 3 elements | 257.0 | 147.5 | 1.74× faster |
| floor divide | 3 elements | 254.1 | 145.7 | 1.74× faster |
| fabs | 3 elements | 234.0 | 134.0 | 1.75× faster |
| integer multiply | 3 elements, int64 | 240.5 | 137.5 | 1.75× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,100.0 | 5,200.0 | 1.75× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,050.0 | 600.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,100.0 | 1,200.0 | 1.75× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,100.0 | 1,200.0 | 1.75× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,100.0 | 1,200.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 700.0 | 400.0 | 1.75× faster |
| Output reuse: isnan | 512 × 3, float64 | 490.0 | 280.0 | 1.75× faster |
| Output reuse: divide | 512 × 3, float64 | 720.0 | 410.0 | 1.76× faster |
| Arguments: take clip | 512 × 3, float64 | 1,870.0 | 1,060.0 | 1.76× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 9,200.0 | 5,200.0 | 1.77× faster |
| true divide | 3 elements | 238.2 | 134.6 | 1.77× faster |
| degrees | 3 elements | 227.9 | 128.7 | 1.77× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 390.0 | 220.0 | 1.77× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,225.9 | 2,381.1 | 1.77× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 800.0 | 450.0 | 1.78× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 800.0 | 450.0 | 1.78× faster |
| integer add | 3 elements, int64 | 244.2 | 137.1 | 1.78× faster |
| Output reuse: trunc | 512 × 3, float64 | 500.0 | 280.0 | 1.79× faster |
| logical or | 1,024 elements | 751.6 | 420.3 | 1.79× faster |
| rad2deg | 3 elements | 227.2 | 127.0 | 1.79× faster |
| integer not equal | 1,024 elements, int64 | 459.6 | 256.9 | 1.79× faster |
| Output reuse: divmod | 8 × 3, float64 | 860.0 | 480.0 | 1.79× faster |
| where(condition): 1d | 8 elements | 305.0 | 170.0 | 1.79× faster |
| trunc | 3 elements | 242.5 | 135.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 900.0 | 500.0 | 1.80× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 900.0 | 500.0 | 1.80× faster |
| Output reuse: clip | 512 × 3, float64 | 1,785.0 | 990.0 | 1.80× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 740.0 | 410.0 | 1.80× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,350.0 | 1,300.0 | 1.81× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 690.0 | 380.0 | 1.82× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 890.0 | 490.0 | 1.82× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 550.0 | 1.82× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 550.0 | 1.82× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 550.0 | 1.82× faster |
| in-place power | 1,024 elements | 1,000.0 | 550.0 | 1.82× faster |
| Output reuse: abs | 512 × 3, float64 | 500.0 | 275.0 | 1.82× faster |
| Output reuse: floor | 512 × 3, float64 | 500.0 | 275.0 | 1.82× faster |
| divide | 1,024 elements | 465.6 | 255.2 | 1.82× faster |
| Output reuse: log1p | 8 × 3, float64 | 420.0 | 230.0 | 1.83× faster |
| logical and | 1,024 elements | 788.7 | 431.9 | 1.83× faster |
| trunc | 1,024 elements | 390.0 | 213.5 | 1.83× faster |
| Array method: astype | 3 elements | 220.5 | 120.6 | 1.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,100.0 | 600.0 | 1.83× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 600.0 | 1.83× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 550.0 | 300.0 | 1.83× faster |
| in-place bitwise xor | 1,024 elements | 1,100.0 | 600.0 | 1.83× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,510.0 | 820.0 | 1.84× faster |
| integer minimum | 1,024 elements, int64 | 430.3 | 233.1 | 1.85× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 650.0 | 1.85× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 850.0 | 460.0 | 1.85× faster |
| Output reuse: concatenate | 8 × 3, float64 | 610.0 | 330.0 | 1.85× faster |
| Output reuse: greater | 512 × 3, float64 | 610.0 | 330.0 | 1.85× faster |
| Output reuse: greater equal | 512 × 3, float64 | 610.0 | 330.0 | 1.85× faster |
| integer subtract | 3 elements, int64 | 244.3 | 132.0 | 1.85× faster |
| sinh | 3 elements | 247.5 | 133.5 | 1.85× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,300.0 | 700.0 | 1.86× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| subtract | 1,024 elements | 452.1 | 243.4 | 1.86× faster |
| true divide | 1,024 elements | 473.1 | 254.6 | 1.86× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 11,100.0 | 5,970.0 | 1.86× faster |
| unique: return counts | 512 elements | 7,165.0 | 3,850.0 | 1.86× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,400.0 | 2,900.0 | 1.86× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 9,500.0 | 5,100.0 | 1.86× faster |
| concatenate | 1,024 elements | 700.5 | 376.0 | 1.86× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 9,600.0 | 5,150.0 | 1.86× faster |
| random.uniform | 1,024 elements | 4,653.5 | 2,482.5 | 1.87× faster |
| sqrt out | 8 elements | 300.0 | 160.0 | 1.88× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,500.0 | 800.0 | 1.88× faster |
| operator.divmod | 3 elements | 571.8 | 304.8 | 1.88× faster |
| ndim | 1,024 elements | 159.5 | 85.0 | 1.88× faster |
| arcsinh | 3 elements | 251.0 | 133.5 | 1.88× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,200.0 | 1,700.0 | 1.88× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 640.0 | 340.0 | 1.88× faster |
| integer negative | 1,024 elements, int64 | 352.8 | 187.4 | 1.88× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,700.0 | 5,150.0 | 1.88× faster |
| logical xor | 3 elements | 245.2 | 130.1 | 1.88× faster |
| empty like | 3 elements | 205.5 | 109.0 | 1.89× faster |
| 3D vector component-wise division | pre-existing rows | 259.2 | 137.4 | 1.89× faster |
| Output reuse: degrees | 8 × 3, float64 | 340.0 | 180.0 | 1.89× faster |
| Output reuse: ceil | 512 × 3, float64 | 510.0 | 270.0 | 1.89× faster |
| Output reuse: negative | 512 × 3, float64 | 520.0 | 275.0 | 1.89× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 870.0 | 460.0 | 1.89× faster |
| logical or | 3 elements | 244.6 | 129.3 | 1.89× faster |
| minimum | 1,024 elements | 442.2 | 233.4 | 1.89× faster |
| ndim | 3 elements | 160.5 | 84.5 | 1.90× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 950.0 | 500.0 | 1.90× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 950.0 | 500.0 | 1.90× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,700.0 | 5,100.0 | 1.90× faster |
| Output reuse: tan | 512 × 3, float64 | 6,120.0 | 3,215.0 | 1.90× faster |
| Output reuse: square | 8 × 3, float64 | 305.0 | 160.0 | 1.91× faster |
| Arguments: bincount weights | 8 elements | 410.0 | 215.0 | 1.91× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,050.0 | 550.0 | 1.91× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,100.0 | 1,100.0 | 1.91× faster |
| add | 1,024 elements | 431.2 | 225.4 | 1.91× faster |
| integer pow | 3 elements, int64 | 241.8 | 126.2 | 1.92× faster |
| log1p | 3 elements | 242.5 | 126.5 | 1.92× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,250.0 | 1.92× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,210.0 | 630.0 | 1.92× faster |
| Output reuse: exp | 512 × 3, float64 | 4,860.0 | 2,530.0 | 1.92× faster |
| exp | 1,024 elements | 3,201.0 | 1,666.0 | 1.92× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,250.0 | 650.0 | 1.92× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 500.0 | 260.0 | 1.92× faster |
| fmax | 1,024 elements | 443.5 | 230.5 | 1.92× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,200.0 | 2,700.0 | 1.93× faster |
| Arguments: astype dtype | 8 × 3, float64 | 270.0 | 140.0 | 1.93× faster |
| bitwise or | 3 elements | 241.3 | 125.0 | 1.93× faster |
| Output reuse: fmin | 512 × 3, float64 | 850.0 | 440.0 | 1.93× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,900.0 | 1,500.0 | 1.93× faster |
| Output reuse: vecdot | 8 × 3, float64 | 600.0 | 310.0 | 1.94× faster |
| integer operator.add | 3 elements, int64 | 268.8 | 138.8 | 1.94× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 1,600.0 | 1.94× faster |
| Arguments: tobytes order | 8 × 3, float64 | 310.0 | 160.0 | 1.94× faster |
| Array method: max | 1,024 elements | 459.5 | 237.1 | 1.94× faster |
| logical not | 1,024 elements | 699.2 | 360.6 | 1.94× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 640.0 | 330.0 | 1.94× faster |
| hypot | 3 elements | 246.5 | 127.1 | 1.94× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,300.0 | 1,700.0 | 1.94× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,300.0 | 1,700.0 | 1.94× faster |
| Array method: min | 1,024 elements | 459.5 | 236.3 | 1.94× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 371.0 | 190.5 | 1.95× faster |
| integer divmod | 3 elements, int64 | 562.3 | 288.6 | 1.95× faster |
| integer power | 3 elements, int64 | 248.4 | 127.4 | 1.95× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 585.0 | 300.0 | 1.95× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 390.0 | 200.0 | 1.95× faster |
| Output reuse: arctan | 8 × 3, float64 | 390.0 | 200.0 | 1.95× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 16,000.0 | 8,200.0 | 1.95× faster |
| Output reuse: fmax | 512 × 3, float64 | 860.0 | 440.0 | 1.95× faster |
| maximum | 1,024 elements | 436.1 | 222.9 | 1.96× faster |
| Arguments: transpose axes | 512 × 3, float64 | 450.0 | 230.0 | 1.96× faster |
| Output reuse: signbit | 512 × 3, float64 | 450.0 | 230.0 | 1.96× faster |
| where(condition): 2d | 8 × 2 | 490.0 | 250.0 | 1.96× faster |
| Output reuse: rint | 512 × 3, float64 | 510.0 | 260.0 | 1.96× faster |
| integer equal | 3 elements, int64 | 241.6 | 123.0 | 1.96× faster |
| where(condition): 1d | 512 elements | 1,140.0 | 580.0 | 1.97× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,950.0 | 1,500.0 | 1.97× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 12,400.0 | 6,300.0 | 1.97× faster |
| right shift | 3 elements | 245.1 | 124.3 | 1.97× faster |
| square | 1,024 elements | 393.0 | 199.0 | 1.97× faster |
| fmin | 1,024 elements | 455.5 | 230.0 | 1.98× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,800.0 | 900.0 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,800.0 | 900.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 550.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 550.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 550.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,000.0 | 500.0 | 2.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise and | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise or | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise or | 1,024 elements | 1,100.0 | 550.0 | 2.00× faster |
| in-place bitwise xor | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place right shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,400.0 | 1,200.0 | 2.00× faster |
| Output reuse: abs | 8 × 3, float64 | 300.0 | 150.0 | 2.00× faster |
| Output reuse: signbit | 8 × 3, float64 | 300.0 | 150.0 | 2.00× faster |
| Output reuse: logical not | 8 × 3, float64 | 310.0 | 155.0 | 2.00× faster |
| Output reuse: equal | 512 × 3, float64 | 620.0 | 310.0 | 2.00× faster |
| Output reuse: less | 512 × 3, float64 | 620.0 | 310.0 | 2.00× faster |
| Output reuse: less equal | 512 × 3, float64 | 620.0 | 310.0 | 2.00× faster |
| log10 | 3 elements | 245.5 | 122.5 | 2.00× faster |
| integer floor divide | 3 elements, int64 | 242.2 | 120.8 | 2.00× faster |
| Array protocol: pickle | 3 int64 elements | 3,840.7 | 1,914.2 | 2.01× faster |
| copy | 1,024 elements | 453.5 | 225.5 | 2.01× faster |
| bitwise and | 3 elements | 242.0 | 120.1 | 2.01× faster |
| not equal | 3 elements | 247.2 | 122.2 | 2.02× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 790.0 | 390.0 | 2.03× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 20,700.0 | 10,200.0 | 2.03× faster |
| log1p | 1,024 elements | 5,134.5 | 2,528.0 | 2.03× faster |
| Arguments: astype dtype | 512 × 3, float64 | 570.0 | 280.0 | 2.04× faster |
| arcsin | 3 elements | 245.5 | 120.5 | 2.04× faster |
| Output reuse: floor divide | 8 × 3, float64 | 530.0 | 260.0 | 2.04× faster |
| Output reuse: sign | 512 × 3, float64 | 1,020.0 | 500.0 | 2.04× faster |
| bitwise xor | 3 elements | 243.6 | 119.3 | 2.04× faster |
| arctan | 3 elements | 239.0 | 117.0 | 2.04× faster |
| concatenate | 3 elements | 399.5 | 195.5 | 2.04× faster |
| rint | 1,024 elements | 375.0 | 183.5 | 2.04× faster |
| sin | 3 elements | 229.5 | 112.2 | 2.05× faster |
| Output reuse: tan | 8 × 3, float64 | 410.0 | 200.0 | 2.05× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 800.0 | 390.0 | 2.05× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 800.0 | 390.0 | 2.05× faster |
| column stack | 1,024 elements | 1,627.0 | 792.0 | 2.05× faster |
| expm1 | 3 elements | 245.5 | 119.5 | 2.05× faster |
| isfinite | 1,024 elements | 350.5 | 170.5 | 2.06× faster |
| tan | 3 elements | 218.4 | 106.1 | 2.06× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,050.0 | 510.0 | 2.06× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 950.1 | 460.0 | 2.07× faster |
| Output reuse: negative | 8 × 3, float64 | 310.0 | 150.0 | 2.07× faster |
| Output reuse: isinf | 8 × 3, float64 | 310.0 | 150.0 | 2.07× faster |
| log2 | 3 elements | 241.0 | 116.5 | 2.07× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 1,400.0 | 2.07× faster |
| integer less | 3 elements, int64 | 242.5 | 117.0 | 2.07× faster |
| negative | 1,024 elements | 365.5 | 176.0 | 2.08× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,300.0 | 2.08× faster |
| abs | 1,024 elements | 383.2 | 184.5 | 2.08× faster |
| integer maximum | 3 elements, int64 | 239.4 | 115.2 | 2.08× faster |
| floor | 1,024 elements | 390.8 | 188.0 | 2.08× faster |
| Output reuse: log | 8 × 3, float64 | 395.0 | 190.0 | 2.08× faster |
| integer greater | 3 elements, int64 | 244.3 | 117.3 | 2.08× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,500.0 | 1,200.0 | 2.08× faster |
| sign | 1,024 elements | 717.0 | 344.1 | 2.08× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,230.0 | 1,070.0 | 2.08× faster |
| integer minimum | 3 elements, int64 | 254.2 | 121.8 | 2.09× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 1,100.0 | 2.09× faster |
| integer operator.negative | 1,024 elements, int64 | 387.8 | 185.4 | 2.09× faster |
| Output reuse: power | 512 × 3, float64 | 10,150.0 | 4,850.0 | 2.09× faster |
| ceil | 1,024 elements | 390.6 | 186.6 | 2.09× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,725.0 | 3,690.0 | 2.09× faster |
| expm1 | 1,024 elements | 4,004.0 | 1,912.5 | 2.09× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,110.0 | 530.0 | 2.09× faster |
| integer not equal | 3 elements, int64 | 243.7 | 116.3 | 2.10× faster |
| left shift | 3 elements | 257.4 | 122.8 | 2.10× faster |
| arccos | 3 elements | 220.4 | 105.0 | 2.10× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,050.0 | 500.0 | 2.10× faster |
| right shift | 1,024 elements | 542.1 | 257.9 | 2.10× faster |
| integer less equal | 3 elements, int64 | 244.9 | 116.5 | 2.10× faster |
| 2D vector component-wise division | pre-existing rows | 271.4 | 129.1 | 2.10× faster |
| logical and | 3 elements | 257.7 | 122.4 | 2.11× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 13,600.0 | 6,450.0 | 2.11× faster |
| exp | 3 elements | 242.5 | 115.0 | 2.11× faster |
| integer operator.multiply | 3 elements, int64 | 269.4 | 127.5 | 2.11× faster |
| absolute | 1,024 elements | 374.4 | 177.1 | 2.11× faster |
| less equal | 3 elements | 261.0 | 123.4 | 2.12× faster |
| Arguments: transpose axes | 8 × 3, float64 | 455.0 | 215.0 | 2.12× faster |
| integer greater equal | 3 elements, int64 | 244.4 | 115.2 | 2.12× faster |
| integer operator.bitwise or | 3 elements, int64 | 271.5 | 127.9 | 2.12× faster |
| in-place left shift | 3 elements | 850.0 | 400.0 | 2.12× faster |
| greater | 3 elements | 258.2 | 121.4 | 2.13× faster |
| fmin.different | 1,024 elements | 434.0 | 204.0 | 2.13× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 11,300.0 | 5,300.0 | 2.13× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 11,300.0 | 5,300.0 | 2.13× faster |
| maximum | 3 elements | 246.4 | 115.5 | 2.13× faster |
| Output reuse: sqrt | 8 × 3, float64 | 320.0 | 150.0 | 2.13× faster |
| Output reuse: ceil | 8 × 3, float64 | 320.0 | 150.0 | 2.13× faster |
| Output reuse: invert | 8 × 3, int64 | 320.0 | 150.0 | 2.13× faster |
| cos | 3 elements | 235.7 | 110.4 | 2.13× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,350.0 | 1,100.0 | 2.14× faster |
| integer operator.subtract | 3 elements, int64 | 271.2 | 126.8 | 2.14× faster |
| left shift | 1,024 elements | 504.7 | 235.9 | 2.14× faster |
| empty like | 1,024 elements | 241.0 | 112.5 | 2.14× faster |
| integer mod | 3 elements, int64 | 246.9 | 115.0 | 2.15× faster |
| integer remainder | 3 elements, int64 | 247.2 | 115.1 | 2.15× faster |
| Output reuse: invert | 512 × 3, int64 | 580.0 | 270.0 | 2.15× faster |
| integer operator.power | 3 elements, int64 | 262.3 | 122.0 | 2.15× faster |
| operator.floordiv | 3 elements | 275.0 | 127.7 | 2.15× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,300.0 | 2.15× faster |
| sign | 3 elements | 220.0 | 102.1 | 2.15× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,595.0 | 740.0 | 2.16× faster |
| squeeze | 1 × 16 × 64 | 235.0 | 109.0 | 2.16× faster |
| Output reuse: cos | 8 × 3, float64 | 410.0 | 190.0 | 2.16× faster |
| Output reuse: expm1 | 8 × 3, float64 | 410.0 | 190.0 | 2.16× faster |
| Output reuse: arcsin | 8 × 3, float64 | 410.0 | 190.0 | 2.16× faster |
| Output reuse: not equal | 512 × 3, float64 | 670.0 | 310.0 | 2.16× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,580.0 | 730.0 | 2.16× faster |
| frombuffer.writable | 3 elements | 183.0 | 84.5 | 2.17× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,300.0 | 600.0 | 2.17× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,400.0 | 4,800.0 | 2.17× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| Output reuse: exp | 8 × 3, float64 | 390.0 | 180.0 | 2.17× faster |
| operator.xor | 3 elements | 284.1 | 131.0 | 2.17× faster |
| bitwise invert | 3 elements | 213.3 | 98.0 | 2.18× faster |
| frombuffer.writable | 1,024 elements | 184.0 | 84.5 | 2.18× faster |
| operator.left shift | 1,024 elements | 540.6 | 248.2 | 2.18× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,070.0 | 490.0 | 2.18× faster |
| isnan | 3 elements | 241.5 | 110.5 | 2.19× faster |
| logical not | 3 elements | 218.6 | 99.8 | 2.19× faster |
| Output reuse: log2 | 8 × 3, float64 | 395.0 | 180.0 | 2.19× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,100.0 | 4,600.0 | 2.20× faster |
| equal | 3 elements | 260.1 | 118.4 | 2.20× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,750.0 | 1,250.0 | 2.20× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| in-place bitwise and | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| in-place left shift | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| in-place right shift | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| Output reuse: positive | 8 × 3, float64 | 330.0 | 150.0 | 2.20× faster |
| Output reuse: expm1 | 512 × 3, float64 | 6,160.0 | 2,800.0 | 2.20× faster |
| signbit | 3 elements | 236.5 | 107.5 | 2.20× faster |
| copy | 3 elements | 296.0 | 134.5 | 2.20× faster |
| positive | 3 elements | 216.0 | 98.1 | 2.20× faster |
| signbit | 1,024 elements | 337.0 | 153.0 | 2.20× faster |
| integer abs | 3 elements, int64 | 213.7 | 97.0 | 2.20× faster |
| minimum | 3 elements | 257.9 | 117.0 | 2.20× faster |
| Output reuse: trunc | 8 × 3, float64 | 320.0 | 145.0 | 2.21× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,650.0 | 1,200.0 | 2.21× faster |
| Output reuse: remainder | 8 × 3, float64 | 530.0 | 240.0 | 2.21× faster |
| isscalar | 1,024 elements | 530.5 | 240.0 | 2.21× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,500.0 | 4,750.0 | 2.21× faster |
| integer positive | 1,024 elements, int64 | 438.9 | 198.5 | 2.21× faster |
| Output reuse: isnan | 8 × 3, float64 | 310.0 | 140.0 | 2.21× faster |
| Output reuse: isfinite | 8 × 3, float64 | 310.0 | 140.0 | 2.21× faster |
| less | 3 elements | 260.6 | 117.6 | 2.22× faster |
| integer add | 1,024 elements, int64 | 480.6 | 216.8 | 2.22× faster |
| size | 1,024 elements | 198.5 | 89.5 | 2.22× faster |
| isfinite | 3 elements | 244.5 | 110.0 | 2.22× faster |
| operator.right shift | 1,024 elements | 563.8 | 253.3 | 2.23× faster |
| integer absolute | 3 elements, int64 | 215.9 | 96.9 | 2.23× faster |
| size | 3 elements | 198.5 | 89.0 | 2.23× faster |
| operator.right shift | 3 elements | 270.7 | 121.2 | 2.23× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,950.0 | 3,100.0 | 2.24× faster |
| arccos | 1,024 elements | 4,336.6 | 1,934.1 | 2.24× faster |
| bitwise not | 3 elements | 220.2 | 98.2 | 2.24× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 21,100.0 | 9,400.0 | 2.24× faster |
| greater equal | 3 elements | 262.0 | 116.6 | 2.25× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 2,865.0 | 1,275.0 | 2.25× faster |
| interp.periodic | 1,024 elements | 24,669.0 | 10,975.0 | 2.25× faster |
| isinf | 3 elements | 244.0 | 108.5 | 2.25× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,700.0 | 1,200.0 | 2.25× faster |
| integer operator.greater | 3 elements, int64 | 268.7 | 119.2 | 2.25× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 233.7 | 103.5 | 2.26× faster |
| sqrt | 3 elements | 210.3 | 93.1 | 2.26× faster |
| invert | 3 elements | 223.7 | 98.9 | 2.26× faster |
| nanmin | 1,024 elements, finite/NaN | 1,772.0 | 783.0 | 2.26× faster |
| power | 1,024 elements | 6,815.4 | 3,008.4 | 2.27× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,200.0 | 4,500.0 | 2.27× faster |
| Output reuse: sign | 8 × 3, float64 | 340.0 | 150.0 | 2.27× faster |
| integer operator.bitwise and | 3 elements, int64 | 271.1 | 119.5 | 2.27× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 13,400.0 | 5,900.0 | 2.27× faster |
| rint | 3 elements | 233.0 | 102.5 | 2.27× faster |
| arcsin | 1,024 elements | 4,150.0 | 1,821.5 | 2.28× faster |
| integer operator.less | 3 elements, int64 | 266.2 | 116.8 | 2.28× faster |
| atleast 1d | 1,024 elements | 204.0 | 89.5 | 2.28× faster |
| atleast 1d | 3 elements | 205.5 | 90.0 | 2.28× faster |
| in-place floor divide | 3 elements | 800.0 | 350.0 | 2.29× faster |
| Output reuse: rint | 8 × 3, float64 | 320.0 | 140.0 | 2.29× faster |
| Output reuse: fabs | 8 × 3, float64 | 320.0 | 140.0 | 2.29× faster |
| square | 3 elements | 247.0 | 108.0 | 2.29× faster |
| Array method: astype | 1,024 elements | 490.1 | 214.2 | 2.29× faster |
| arange | 3 elements | 281.5 | 123.0 | 2.29× faster |
| integer operator.equal | 3 elements, int64 | 266.2 | 116.3 | 2.29× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,750.0 | 1,200.0 | 2.29× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,750.0 | 1,200.0 | 2.29× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,750.0 | 1,200.0 | 2.29× faster |
| copysign | 1,024 elements | 707.5 | 308.5 | 2.29× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,300.0 | 1,000.0 | 2.30× faster |
| 3D vector absolute value | pre-existing rows | 217.2 | 94.4 | 2.30× faster |
| Output reuse: sin | 8 × 3, float64 | 415.0 | 180.0 | 2.31× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,300.0 | 2.31× faster |
| fromiter | 3 elements | 546.0 | 236.5 | 2.31× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,600.0 | 2.31× faster |
| integer negative | 3 elements, int64 | 227.1 | 98.2 | 2.31× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 19,100.0 | 8,250.0 | 2.32× faster |
| Output reuse: arccos | 8 × 3, float64 | 440.0 | 190.0 | 2.32× faster |
| Output reuse: hypot | 8 × 3, float64 | 510.0 | 220.0 | 2.32× faster |
| 2D repeat, axis 0 | 8 × 12, count 2 | 721.0 | 311.0 | 2.32× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,250.0 | 2.32× faster |
| Output reuse: floor | 8 × 3, float64 | 325.0 | 140.0 | 2.32× faster |
| Output reuse: cos | 512 × 3, float64 | 5,810.0 | 2,500.0 | 2.32× faster |
| integer positive | 3 elements, int64 | 226.2 | 97.2 | 2.33× faster |
| nanmax | 1,024 elements, finite/NaN | 1,744.5 | 749.5 | 2.33× faster |
| integer operator.greater equal | 3 elements, int64 | 269.4 | 115.7 | 2.33× faster |
| negative | 3 elements | 229.4 | 98.4 | 2.33× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| absolute | 3 elements | 230.8 | 98.8 | 2.34× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 19,400.0 | 8,300.0 | 2.34× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 11,040.0 | 4,720.0 | 2.34× faster |
| Array method: max | 3 elements | 357.3 | 152.7 | 2.34× faster |
| 2D vector absolute value | pre-existing rows | 217.4 | 92.8 | 2.34× faster |
| abs | 3 elements | 231.2 | 98.5 | 2.35× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 470.0 | 200.0 | 2.35× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,300.0 | 1,400.0 | 2.36× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,300.0 | 1,400.0 | 2.36× faster |
| 2D vector unary plus | pre-existing rows | 231.7 | 98.2 | 2.36× faster |
| Array method: min | 3 elements | 355.6 | 150.5 | 2.36× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,600.0 | 1,100.0 | 2.36× faster |
| floor | 3 elements | 228.1 | 96.5 | 2.36× faster |
| Output reuse: fmax | 8 × 3, float64 | 450.0 | 190.0 | 2.37× faster |
| Output reuse: fmin | 8 × 3, float64 | 450.0 | 190.0 | 2.37× faster |
| where(condition): 2d | 512 × 2 | 4,145.0 | 1,740.0 | 2.38× faster |
| integer operator.add | 1,024 elements, int64 | 502.7 | 210.9 | 2.38× faster |
| integer operator.remainder | 3 elements, int64 | 272.5 | 114.3 | 2.38× faster |
| integer operator.not equal | 3 elements, int64 | 278.5 | 116.5 | 2.39× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,530.0 | 640.0 | 2.39× faster |
| pow | 1,024 elements | 6,817.8 | 2,849.4 | 2.39× faster |
| divmod | 1,024 elements | 5,190.3 | 2,167.9 | 2.39× faster |
| integer floor divide | 1,024 elements, int64 | 1,190.8 | 497.2 | 2.40× faster |
| operator.divmod | 1,024 elements | 1,908.3 | 796.3 | 2.40× faster |
| integer operator.less equal | 3 elements, int64 | 275.9 | 115.1 | 2.40× faster |
| atleast 2d | 1,024 elements | 373.0 | 155.5 | 2.40× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,200.0 | 500.0 | 2.40× faster |
| Output reuse: sinh | 8 × 3, float64 | 480.0 | 200.0 | 2.40× faster |
| Output reuse: power | 8 × 3, float64 | 600.0 | 250.0 | 2.40× faster |
| integer absolute | 1,024 elements, int64 | 447.3 | 185.5 | 2.41× faster |
| power | 3 elements | 260.1 | 107.8 | 2.41× faster |
| result type | 1,024 elements | 165.6 | 68.6 | 2.41× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,900.0 | 4,100.0 | 2.41× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,900.0 | 1,200.0 | 2.42× faster |
| integer operator.invert | 3 elements, int64 | 235.6 | 97.4 | 2.42× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,090.0 | 450.0 | 2.42× faster |
| integer operator.positive | 3 elements, int64 | 245.7 | 101.4 | 2.42× faster |
| Arguments: tobytes order | 512 × 3, float64 | 800.0 | 330.0 | 2.42× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,700.0 | 4,000.0 | 2.43× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,700.0 | 4,000.0 | 2.43× faster |
| integer abs | 1,024 elements, int64 | 450.7 | 185.4 | 2.43× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,950.0 | 4,500.0 | 2.43× faster |
| operator.floordiv | 1,024 elements | 1,206.4 | 495.7 | 2.43× faster |
| searchsorted | 1,024 elements | 9,154.5 | 3,758.5 | 2.44× faster |
| integer operator.positive | 1,024 elements, int64 | 458.4 | 188.2 | 2.44× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,500.0 | 3,900.0 | 2.44× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,500.0 | 3,900.0 | 2.44× faster |
| vstack | 1,024 elements | 1,590.0 | 652.5 | 2.44× faster |
| atleast 2d | 3 elements | 381.5 | 156.5 | 2.44× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,390.0 | 570.0 | 2.44× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,000.0 | 4,100.0 | 2.44× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,000.0 | 4,500.0 | 2.44× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,100.0 | 450.0 | 2.44× faster |
| Output reuse: log10 | 8 × 3, float64 | 440.0 | 180.0 | 2.44× faster |
| Output reuse: vecdot | 512 × 3, float64 | 2,690.0 | 1,100.0 | 2.45× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,100.0 | 2.45× faster |
| copysign | 3 elements | 267.0 | 108.5 | 2.46× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,200.0 | 1,300.0 | 2.46× faster |
| pow | 3 elements | 267.9 | 108.8 | 2.46× faster |
| Output reuse: nanmax along axis 0 | 512 × 64, float64, finite/NaN | 10,954.0 | 4,447.0 | 2.46× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,700.0 | 1,500.0 | 2.47× faster |
| fmin | 3 elements | 268.0 | 108.5 | 2.47× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,540.0 | 2,645.0 | 2.47× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,600.0 | 1,050.0 | 2.48× faster |
| 3D vector unary plus | pre-existing rows | 238.5 | 96.3 | 2.48× faster |
| integer operator.absolute | 3 elements, int64 | 248.2 | 100.1 | 2.48× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 1,250.0 | 2.48× faster |
| integer operator.absolute | 1,024 elements, int64 | 458.5 | 184.7 | 2.48× faster |
| reshape | 1,024 elements | 504.5 | 203.0 | 2.49× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,700.0 | 4,300.0 | 2.49× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,200.0 | 4,500.0 | 2.49× faster |
| bitwise not | 1,024 elements | 465.4 | 186.8 | 2.49× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,670.0 | 670.0 | 2.49× faster |
| fmax | 3 elements | 267.0 | 107.0 | 2.50× faster |
| integer operator.negative | 3 elements, int64 | 243.6 | 97.6 | 2.50× faster |
| add | 3 elements | 242.3 | 97.0 | 2.50× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,500.0 | 1,000.0 | 2.50× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,500.0 | 1,000.0 | 2.50× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 11,000.0 | 4,400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,250.0 | 1,300.0 | 2.50× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,500.0 | 1,000.0 | 2.50× faster |
| Output reuse: divide | 8 × 3, float64 | 450.0 | 180.0 | 2.50× faster |
| Output reuse: copysign | 8 × 3, float64 | 450.0 | 180.0 | 2.50× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,550.0 | 1,420.0 | 2.50× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,400.0 | 3,750.0 | 2.51× faster |
| Output reuse: nanmin along axis 0 | 512 × 64, float64, finite/NaN | 10,975.0 | 4,371.5 | 2.51× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,780.0 | 2,700.0 | 2.51× faster |
| result type | 3 elements | 173.6 | 69.1 | 2.51× faster |
| invert | 1,024 elements | 450.7 | 178.7 | 2.52× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 4,400.0 | 2.52× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,060.0 | 420.0 | 2.52× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 480.0 | 190.0 | 2.53× faster |
| Arguments: reshape copy | 8 × 3, float64 | 785.0 | 310.0 | 2.53× faster |
| ceil | 3 elements | 230.6 | 91.0 | 2.53× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,300.0 | 1,300.0 | 2.54× faster |
| bincount | 3 elements | 240.0 | 94.5 | 2.54× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,050.0 | 1,200.0 | 2.54× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,100.0 | 2.55× faster |
| log | 3 elements | 313.5 | 123.0 | 2.55× faster |
| Output reuse: divmod | 512 × 3, float64 | 7,480.0 | 2,930.0 | 2.55× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,300.0 | 900.0 | 2.56× faster |
| Output reuse: add | 8 × 3, float64 | 460.0 | 180.0 | 2.56× faster |
| column stack | 3 elements | 1,126.5 | 440.5 | 2.56× faster |
| bitwise invert | 1,024 elements | 476.5 | 186.2 | 2.56× faster |
| bool | scalar 1,024 | 183.0 | 71.5 | 2.56× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,050.0 | 800.0 | 2.56× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,000.0 | 3,900.0 | 2.56× faster |
| integer operator.invert | 1,024 elements, int64 | 450.2 | 175.5 | 2.57× faster |
| isscalar | 3 elements | 618.5 | 241.0 | 2.57× faster |
| Array method: prod | 3 elements | 445.5 | 173.5 | 2.57× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,600.0 | 1,400.0 | 2.57× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 1,050.0 | 2.57× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,800.0 | 700.0 | 2.57× faster |
| Arguments: unique equal nan | 512 elements | 7,305.0 | 2,840.0 | 2.57× faster |
| integer divmod | 1,024 elements, int64 | 1,996.1 | 775.7 | 2.57× faster |
| unravel index | 3 elements | 506.0 | 196.0 | 2.58× faster |
| array equiv | 1,024 elements | 1,286.0 | 498.0 | 2.58× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,100.0 | 1,200.0 | 2.58× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,240.0 | 480.0 | 2.58× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,100.0 | 1,200.0 | 2.58× faster |
| Output reuse: subtract | 8 × 3, float64 | 440.0 | 170.0 | 2.59× faster |
| Output reuse: multiply | 8 × 3, float64 | 440.0 | 170.0 | 2.59× faster |
| Output reuse: maximum | 8 × 3, float64 | 440.0 | 170.0 | 2.59× faster |
| log2 | 1,024 elements | 3,662.5 | 1,414.0 | 2.59× faster |
| round.decimals | 1,024 elements | 2,190.5 | 845.5 | 2.59× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 10,900.0 | 4,200.0 | 2.60× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 10,900.0 | 4,200.0 | 2.60× faster |
| bool | scalar 3 | 184.5 | 71.0 | 2.60× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 1,000.0 | 2.60× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,000.0 | 2.60× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,600.0 | 1,000.0 | 2.60× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,300.0 | 500.0 | 2.60× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,300.0 | 500.0 | 2.60× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,300.0 | 500.0 | 2.60× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,300.0 | 500.0 | 2.60× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,300.0 | 500.0 | 2.60× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,240.0 | 860.0 | 2.60× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,250.0 | 4,700.0 | 2.61× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,830.0 | 700.0 | 2.61× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,250.0 | 860.0 | 2.62× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,300.0 | 4,700.0 | 2.62× faster |
| around.decimals | 1,024 elements | 2,214.0 | 846.0 | 2.62× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,775.0 | 1,060.0 | 2.62× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,820.0 | 695.0 | 2.62× faster |
| shape | 3 elements | 182.0 | 69.5 | 2.62× faster |
| multiply | 3 elements | 244.3 | 93.2 | 2.62× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 800.0 | 2.62× faster |
| 3D vector negation | pre-existing rows | 243.9 | 92.9 | 2.63× faster |
| subtract | 3 elements | 243.4 | 92.6 | 2.63× faster |
| unravel index | 1,024 elements | 1,789.5 | 680.0 | 2.63× faster |
| diag | 32 elements | 959.5 | 364.5 | 2.63× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 10,800.0 | 4,100.0 | 2.63× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,900.0 | 1,100.0 | 2.64× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 1,100.0 | 2.64× faster |
| 2D vector negation | pre-existing rows | 241.1 | 91.4 | 2.64× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,500.0 | 1,700.0 | 2.65× faster |
| Output reuse: minimum | 8 × 3, float64 | 450.0 | 170.0 | 2.65× faster |
| shape | 1,024 elements | 181.5 | 68.5 | 2.65× faster |
| log | 1,024 elements | 3,890.5 | 1,468.0 | 2.65× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 7,700.0 | 2,900.0 | 2.66× faster |
| Output reuse: log | 512 × 3, float64 | 5,570.0 | 2,095.0 | 2.66× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 376.4 | 141.3 | 2.66× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,200.0 | 4,200.0 | 2.67× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,200.0 | 450.0 | 2.67× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,400.0 | 900.0 | 2.67× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,400.0 | 900.0 | 2.67× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,400.0 | 900.0 | 2.67× faster |
| in-place mod | 3 elements | 800.0 | 300.0 | 2.67× faster |
| nonzero | 3 elements | 408.5 | 153.0 | 2.67× faster |
| 3D vector addition | pre-existing rows | 264.4 | 99.0 | 2.67× faster |
| array equal | 1,024 elements | 1,148.0 | 429.0 | 2.68× faster |
| Arguments: index range | 512 × 3, float64 | 17,020.0 | 6,350.0 | 2.68× faster |
| full | 1,024 elements | 718.5 | 268.0 | 2.68× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,950.0 | 1,100.0 | 2.68× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,130.0 | 420.0 | 2.69× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,130.0 | 420.0 | 2.69× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,500.0 | 1,300.0 | 2.69× faster |
| Output reuse: log2 | 512 × 3, float64 | 5,580.0 | 2,070.0 | 2.70× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,000.0 | 4,450.0 | 2.70× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D repeat, axis 1 | 8 × 12, count 2 | 785.0 | 290.0 | 2.71× faster |
| Output reuse: floor divide | 512 × 3, float64 | 7,150.0 | 2,640.0 | 2.71× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,200.0 | 4,500.0 | 2.71× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,400.0 | 885.0 | 2.71× faster |
| sinh | 1,024 elements | 6,505.0 | 2,398.5 | 2.71× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,400.0 | 4,200.0 | 2.71× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,900.0 | 700.0 | 2.71× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,120.0 | 780.0 | 2.72× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,170.0 | 430.0 | 2.72× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 3,960.0 | 1,455.0 | 2.72× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 790.0 | 290.0 | 2.72× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,100.0 | 2.73× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 3,000.0 | 1,100.0 | 2.73× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,265.0 | 830.0 | 2.73× faster |
| all | 1,024 elements | 1,302.7 | 477.0 | 2.73× faster |
| divmod | 3 elements | 545.9 | 199.4 | 2.74× faster |
| arctan2 | 1,024 elements | 8,830.0 | 3,224.0 | 2.74× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,260.0 | 460.0 | 2.74× faster |
| ones | 1,024 elements | 783.2 | 285.8 | 2.74× faster |
| sin out | 512 elements | 2,250.0 | 820.0 | 2.74× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,800.0 | 4,300.0 | 2.74× faster |
| diag | 3 elements | 737.0 | 268.5 | 2.74× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,750.0 | 1,000.0 | 2.75× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,100.0 | 4,400.0 | 2.75× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,200.0 | 800.0 | 2.75× faster |
| operator.left shift | 3 elements | 351.9 | 127.9 | 2.75× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,450.0 | 4,500.0 | 2.77× faster |
| Output reuse: sin | 512 × 3, float64 | 6,170.0 | 2,230.0 | 2.77× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,350.0 | 4,100.0 | 2.77× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,800.0 | 650.0 | 2.77× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 1,300.0 | 2.77× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,010.0 | 725.0 | 2.77× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,500.0 | 900.0 | 2.78× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,500.0 | 900.0 | 2.78× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 900.0 | 2.78× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,000.0 | 1,800.0 | 2.78× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,000.0 | 1,800.0 | 2.78× faster |
| frombuffer | 3 elements | 219.5 | 79.0 | 2.78× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,400.0 | 4,100.0 | 2.78× faster |
| frombuffer | 1,024 elements | 220.0 | 79.0 | 2.78× faster |
| reshape | 3 elements | 525.0 | 188.5 | 2.79× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,950.0 | 700.0 | 2.79× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,950.0 | 700.0 | 2.79× faster |
| round.decimals | 3 elements | 1,671.0 | 598.5 | 2.79× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,500.0 | 1,250.0 | 2.80× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,400.0 | 500.0 | 2.80× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 11,800.0 | 4,200.0 | 2.81× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,500.0 | 1,600.0 | 2.81× faster |
| Output reuse: greater equal | 8 × 3, float64 | 450.0 | 160.0 | 2.81× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,100.0 | 4,300.0 | 2.81× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,100.0 | 1,100.0 | 2.82× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,700.0 | 4,150.0 | 2.82× faster |
| vstack | 3 elements | 1,243.5 | 440.5 | 2.82× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,300.0 | 4,000.0 | 2.83× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,800.0 | 2,400.0 | 2.83× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,900.0 | 4,200.0 | 2.83× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,800.0 | 2,400.0 | 2.83× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,500.0 | 4,400.0 | 2.84× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,650.0 | 4,100.0 | 2.84× faster |
| 2D vector addition | pre-existing rows | 267.2 | 94.0 | 2.84× faster |
| Output reuse: equal | 8 × 3, float64 | 455.0 | 160.0 | 2.84× faster |
| Output reuse: greater | 8 × 3, float64 | 455.0 | 160.0 | 2.84× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 291.5 | 102.5 | 2.84× faster |
| around.decimals | 3 elements | 1,674.0 | 588.5 | 2.84× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,850.0 | 650.0 | 2.85× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| Output reuse: left shift | 512 × 3, int64 | 800.0 | 280.0 | 2.86× faster |
| Output reuse: right shift | 512 × 3, int64 | 800.0 | 280.0 | 2.86× faster |
| logical xor | 1,024 elements | 853.6 | 298.7 | 2.86× faster |
| outer | 1,024 elements | 6,823.0 | 2,383.0 | 2.86× faster |
| Arguments: interp period | 512 elements | 9,600.0 | 3,350.0 | 2.87× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,350.0 | 820.0 | 2.87× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 17,200.0 | 6,000.0 | 2.87× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 430.0 | 150.0 | 2.87× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,450.0 | 1,200.0 | 2.88× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,900.0 | 2,400.0 | 2.88× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,900.0 | 2,400.0 | 2.88× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,300.0 | 800.0 | 2.88× faster |
| Output reuse: not equal | 8 × 3, float64 | 460.0 | 160.0 | 2.88× faster |
| Output reuse: less | 8 × 3, float64 | 460.0 | 160.0 | 2.88× faster |
| Output reuse: less equal | 8 × 3, float64 | 460.0 | 160.0 | 2.88× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,200.0 | 2,500.0 | 2.88× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,600.0 | 1,250.0 | 2.88× faster |
| Output reuse: sinh | 512 × 3, float64 | 10,270.0 | 3,560.0 | 2.88× faster |
| count nonzero | 3 elements | 219.5 | 76.0 | 2.89× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,600.0 | 900.0 | 2.89× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,600.0 | 900.0 | 2.89× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,600.0 | 900.0 | 2.89× faster |
| full like | 1,024 elements | 860.5 | 296.5 | 2.90× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,100.0 | 2,100.0 | 2.90× faster |
| 3D vector component-wise multiplication | pre-existing rows | 265.6 | 91.4 | 2.91× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,400.0 | 2,200.0 | 2.91× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,200.0 | 3,500.0 | 2.91× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,200.0 | 3,500.0 | 2.91× faster |
| variable-count repeat | 512 elements, float64, reversed | 10,500.0 | 3,600.0 | 2.92× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,700.0 | 4,000.0 | 2.92× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,000.0 | 4,100.0 | 2.93× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,050.0 | 700.0 | 2.93× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,050.0 | 700.0 | 2.93× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,050.0 | 700.0 | 2.93× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,050.0 | 700.0 | 2.93× faster |
| eye | 32 × 32 | 999.0 | 340.5 | 2.93× faster |
| 3D vector subtraction | pre-existing rows | 267.2 | 90.8 | 2.94× faster |
| variable-count repeat | 512 elements, int64, reversed | 10,600.0 | 3,600.0 | 2.94× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 950.0 | 2.95× faster |
| transpose | 16 × 64 | 315.5 | 107.0 | 2.95× faster |
| transpose | 1 × 3 | 318.5 | 108.0 | 2.95× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,500.0 | 2,200.0 | 2.95× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,500.0 | 2,200.0 | 2.95× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,500.0 | 2,200.0 | 2.95× faster |
| stack | 1,024 elements | 1,950.0 | 659.5 | 2.96× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,550.0 | 1,200.0 | 2.96× faster |
| 2D vector component-wise multiplication | pre-existing rows | 264.2 | 89.3 | 2.96× faster |
| normalize | 1,024 elements | 1,979.1 | 667.7 | 2.96× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,200.0 | 4,100.0 | 2.98× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,200.0 | 5,100.0 | 2.98× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,200.0 | 5,100.0 | 2.98× faster |
| Output reuse: positive | 512 × 3, float64 | 865.0 | 290.0 | 2.98× faster |
| array equiv | 3 elements | 1,047.5 | 350.5 | 2.99× faster |
| 2D vector subtraction | pre-existing rows | 266.5 | 89.1 | 2.99× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,900.0 | 1,300.0 | 3.00× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,300.0 | 2,100.0 | 3.00× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,200.0 | 1,400.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,200.0 | 2,400.0 | 3.00× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,600.0 | 2,200.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 700.0 | 3.00× faster |
| in-place floor divide | 1,024 elements | 1,800.0 | 600.0 | 3.00× faster |
| Output reuse: logical not | 512 × 3, float64 | 990.0 | 330.0 | 3.00× faster |
| eye | 2 × 2 | 739.5 | 246.0 | 3.01× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,820.0 | 605.0 | 3.01× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,050.0 | 2,000.0 | 3.02× faster |
| diagonal | 32 × 32 | 505.5 | 166.5 | 3.04× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,250.0 | 740.0 | 3.04× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,300.0 | 2,400.0 | 3.04× faster |
| Array method: sum | 1,024 elements | 514.7 | 169.0 | 3.05× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,400.0 | 2,100.0 | 3.05× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,100.0 | 2,000.0 | 3.05× faster |
| diagonal | 1 × 3 | 510.0 | 167.0 | 3.05× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,750.0 | 900.0 | 3.06× faster |
| take | 1,024 elements | 1,340.0 | 438.0 | 3.06× faster |
| intp | scalar 3 | 214.5 | 70.0 | 3.06× faster |
| intp | scalar 1,024 | 213.0 | 69.5 | 3.06× faster |
| arange | 1,024 elements | 637.2 | 207.4 | 3.07× faster |
| Array protocol: iter | 3 int64 elements | 447.5 | 145.6 | 3.07× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 650.0 | 3.08× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 650.0 | 3.08× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 650.0 | 3.08× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| linspace: dtype=float64 | 512 samples | 3,265.0 | 1,060.0 | 3.08× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,100.0 | 4,900.0 | 3.08× faster |
| fmin.different | 3 elements | 242.0 | 78.5 | 3.08× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,850.0 | 600.0 | 3.08× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,850.0 | 600.0 | 3.08× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,400.0 | 2,400.0 | 3.08× faster |
| Array protocol: repr | 1,024 int64 elements | 17,651.0 | 5,722.2 | 3.08× faster |
| Output reuse: stack | 8 × 3, float64 | 1,760.0 | 570.0 | 3.09× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,700.0 | 550.0 | 3.09× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,250.0 | 1,050.0 | 3.10× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,500.0 | 2,100.0 | 3.10× faster |
| positive | 1,024 elements | 608.6 | 196.3 | 3.10× faster |
| integer operator.power | 1,024 elements, int64 | 1,517.5 | 489.4 | 3.10× faster |
| sort | 3 elements, non-monotonic | 566.0 | 182.5 | 3.10× faster |
| Output reuse: clip | 8 × 3, float64 | 1,490.0 | 480.0 | 3.10× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 900.0 | 3.11× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,800.0 | 900.0 | 3.11× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,250.0 | 4,900.0 | 3.11× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,435.0 | 780.0 | 3.12× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,000.0 | 4,800.0 | 3.12× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,000.0 | 4,800.0 | 3.12× faster |
| meshgrid | two 32-element vectors | 7,753.5 | 2,473.5 | 3.13× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,900.0 | 2,200.0 | 3.14× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,900.0 | 2,200.0 | 3.14× faster |
| flip | 3 elements | 351.5 | 112.0 | 3.14× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,020.0 | 325.0 | 3.14× faster |
| flip | 1,024 elements | 350.0 | 111.5 | 3.14× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,600.0 | 2,100.0 | 3.14× faster |
| trace | 32 × 32 | 764.5 | 243.0 | 3.15× faster |
| integer pow | 1,024 elements, int64 | 1,534.9 | 487.5 | 3.15× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,905.0 | 605.0 | 3.15× faster |
| Output reuse: std | 512 × 3, float64 | 25,420.0 | 8,070.0 | 3.15× faster |
| int64 | scalar 1,024 | 219.0 | 69.5 | 3.15× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 950.0 | 3.16× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,090.0 | 345.0 | 3.16× faster |
| count nonzero | 1,024 elements | 504.5 | 159.5 | 3.16× faster |
| integer power | 1,024 elements, int64 | 1,570.8 | 496.2 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,850.0 | 900.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,900.0 | 600.0 | 3.17× faster |
| int64 | scalar 3 | 220.5 | 69.5 | 3.17× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,130.0 | 670.0 | 3.18× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 7,000.0 | 2,200.0 | 3.18× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,000.0 | 2,200.0 | 3.18× faster |
| Arguments: take clip | 8 × 3, float64 | 830.0 | 260.0 | 3.19× faster |
| random.randint | 1,024 elements | 8,721.5 | 2,726.0 | 3.20× faster |
| integer remainder | 1,024 elements, int64 | 1,633.5 | 510.5 | 3.20× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,400.0 | 2,000.0 | 3.20× faster |
| Array method: any | 3 elements | 776.5 | 242.5 | 3.20× faster |
| Arguments: full like shape | 8 × 3, float64 | 850.0 | 265.0 | 3.21× faster |
| Arguments: std ddof | 512 × 3, float64 | 26,725.0 | 8,330.0 | 3.21× faster |
| ix  | 3 elements | 1,651.1 | 513.3 | 3.22× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 14,800.0 | 4,600.0 | 3.22× faster |
| stack | 3 elements | 1,381.3 | 429.0 | 3.22× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 900.0 | 3.22× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 900.0 | 3.22× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 900.0 | 3.22× faster |
| Arguments: clip bounds | 512 × 3, float64 | 1,805.0 | 560.0 | 3.22× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,000.0 | 310.0 | 3.23× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 14,850.0 | 4,600.0 | 3.23× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,100.0 | 650.0 | 3.23× faster |
| Output reuse: nanmax along axis 0 | 8 × 33, float64, finite/NaN | 1,661.0 | 514.0 | 3.23× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,230.0 | 380.0 | 3.24× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,400.0 | 1,050.0 | 3.24× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,235.0 | 690.0 | 3.24× faster |
| isneginf | 1,024 elements | 1,115.5 | 344.0 | 3.24× faster |
| Array method: sum | 3 elements | 361.7 | 111.5 | 3.24× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,250.0 | 1,000.0 | 3.25× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,900.0 | 1,200.0 | 3.25× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,250.0 | 1,000.0 | 3.25× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,950.0 | 600.0 | 3.25× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,500.0 | 2,000.0 | 3.25× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,950.0 | 600.0 | 3.25× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 3,900.0 | 1,200.0 | 3.25× faster |
| Arguments: std dtype | 512 × 3, float64 | 26,905.0 | 8,275.0 | 3.25× faster |
| integer mod | 1,024 elements, int64 | 1,638.4 | 503.4 | 3.25× faster |
| matmul | 3 elements | 483.4 | 148.4 | 3.26× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,900.0 | 1,500.0 | 3.27× faster |
| Arguments: take wrap | 8 × 3, float64 | 850.0 | 260.0 | 3.27× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,125.0 | 650.0 | 3.27× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 1,100.0 | 3.27× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,381.9 | 421.6 | 3.28× faster |
| Arguments: std correction | 512 × 3, float64 | 25,735.0 | 7,850.0 | 3.28× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,900.0 | 2,100.0 | 3.29× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,250.0 | 2,200.0 | 3.30× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,780.0 | 540.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,800.0 | 545.0 | 3.30× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,150.0 | 650.0 | 3.31× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 530.0 | 160.0 | 3.31× faster |
| Output reuse: right shift | 8 × 3, int64 | 530.0 | 160.0 | 3.31× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 515.5 | 155.6 | 3.31× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,230.0 | 370.0 | 3.32× faster |
| Array method: prod | 1,024 elements | 1,661.5 | 498.5 | 3.33× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,000.0 | 1,200.0 | 3.33× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 900.0 | 3.33× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,000.0 | 900.0 | 3.33× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 5,000.0 | 1,500.0 | 3.33× faster |
| Arguments: index range | 8 × 3, float64 | 1,535.0 | 460.0 | 3.34× faster |
| squeeze | 1 × 3 | 230.5 | 69.0 | 3.34× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 535.0 | 160.0 | 3.34× faster |
| Arguments: fromiter count | 512 Python integers | 6,940.0 | 2,070.0 | 3.35× faster |
| Arguments: ones like shape | 8 × 3, float64 | 855.0 | 255.0 | 3.35× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,350.0 | 700.0 | 3.36× faster |
| 2D vector addition | indexed row, tuple as left operand | 533.3 | 158.7 | 3.36× faster |
| array equal | 3 elements | 922.0 | 274.0 | 3.36× faster |
| trace | 1 × 3 | 765.0 | 227.0 | 3.37× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,653.4 | 490.6 | 3.37× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 800.0 | 3.38× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 800.0 | 3.38× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 800.0 | 3.38× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 800.0 | 3.38× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 540.0 | 160.0 | 3.38× faster |
| Output reuse: left shift | 8 × 3, int64 | 540.0 | 160.0 | 3.38× faster |
| ix  | 1,024 elements | 1,724.1 | 510.0 | 3.38× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 508.5 | 150.3 | 3.38× faster |
| Output reuse: remainder | 512 × 3, float64 | 7,105.0 | 2,100.0 | 3.38× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,100.0 | 1,800.0 | 3.39× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,100.0 | 1,800.0 | 3.39× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 533.5 | 157.4 | 3.39× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 500.0 | 3.40× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,700.0 | 500.0 | 3.40× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,700.0 | 500.0 | 3.40× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 500.0 | 3.40× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 510.6 | 150.0 | 3.40× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,750.0 | 1,100.0 | 3.41× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,050.0 | 600.0 | 3.42× faster |
| fliplr | 3 elements | 281.0 | 82.0 | 3.43× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 526.0 | 153.4 | 3.43× faster |
| deg2rad | 1,024 elements | 1,182.8 | 344.6 | 3.43× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,600.0 | 1,630.0 | 3.44× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,750.0 | 800.0 | 3.44× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 900.0 | 3.44× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 900.0 | 3.44× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,100.0 | 900.0 | 3.44× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,100.0 | 900.0 | 3.44× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,100.0 | 900.0 | 3.44× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,100.0 | 900.0 | 3.44× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 880.0 | 255.0 | 3.45× faster |
| 2D vector addition | indexed row, tuple as right operand | 518.4 | 150.2 | 3.45× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 550.0 | 3.45× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,800.0 | 1,100.0 | 3.45× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,800.0 | 1,100.0 | 3.45× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,800.0 | 1,100.0 | 3.45× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 550.0 | 3.45× faster |
| random.rand | 3 elements | 437.0 | 126.5 | 3.45× faster |
| cumprod | 1,024 elements | 4,626.9 | 1,339.2 | 3.45× faster |
| fliplr | 1,024 elements | 285.5 | 82.0 | 3.48× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 552.3 | 158.3 | 3.49× faster |
| frombuffer.offset | 3 elements | 413.5 | 118.5 | 3.49× faster |
| 3D vector addition | indexed row, tuple as right operand | 526.8 | 150.8 | 3.49× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 519.7 | 148.5 | 3.50× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 800.0 | 3.50× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,800.0 | 800.0 | 3.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 2,800.0 | 800.0 | 3.50× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 2,800.0 | 800.0 | 3.50× faster |
| argmax | 1,024 elements | 1,051.0 | 300.0 | 3.50× faster |
| integer operator.matmul | 3 elements, int64 | 462.6 | 131.8 | 3.51× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 507.9 | 144.5 | 3.51× faster |
| Output reuse: round | 512 × 3, float64 | 950.0 | 270.0 | 3.52× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 16,900.0 | 4,800.0 | 3.52× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 534.3 | 151.1 | 3.54× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,050.0 | 295.0 | 3.56× faster |
| flatnonzero | 3 elements | 755.0 | 212.0 | 3.56× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,710.0 | 480.0 | 3.56× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,500.0 | 700.0 | 3.57× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 515.2 | 144.1 | 3.58× faster |
| mod | 1,024 elements | 4,943.9 | 1,381.8 | 3.58× faster |
| Output reuse: hypot | 512 × 3, float64 | 5,010.0 | 1,400.0 | 3.58× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,400.0 | 950.0 | 3.58× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,150.0 | 600.0 | 3.58× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,150.0 | 600.0 | 3.58× faster |
| log10 | 1,024 elements | 5,256.5 | 1,465.0 | 3.59× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,050.0 | 850.0 | 3.59× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 545.2 | 151.9 | 3.59× faster |
| Arguments: searchsorted right | 512 elements | 790.0 | 220.0 | 3.59× faster |
| Output reuse: log10 | 512 × 3, float64 | 7,980.0 | 2,220.0 | 3.59× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,800.0 | 500.0 | 3.60× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,800.0 | 500.0 | 3.60× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 500.0 | 3.60× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,800.0 | 500.0 | 3.60× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 1,800.0 | 500.0 | 3.60× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,200.0 | 610.0 | 3.61× faster |
| Array method: any | 1,024 elements | 881.0 | 244.0 | 3.61× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,250.0 | 900.0 | 3.61× faster |
| 3D vector addition | indexed row, tuple as left operand | 543.2 | 150.3 | 3.61× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,800.0 | 1,050.0 | 3.62× faster |
| integer divide | 3 elements, int64 | 520.0 | 143.6 | 3.62× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,000.0 | 1,100.0 | 3.64× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 550.0 | 3.64× faster |
| ones like | 1,024 elements | 1,016.5 | 279.5 | 3.64× faster |
| moveaxis | 16 × 64 | 2,012.5 | 551.5 | 3.65× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,400.0 | 1,200.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 900.0 | 3.67× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,200.0 | 600.0 | 3.67× faster |
| where | 3 elements | 514.5 | 140.3 | 3.67× faster |
| frombuffer.offset | 1,024 elements | 438.5 | 119.5 | 3.67× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 548.5 | 149.1 | 3.68× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 4,050.0 | 1,100.0 | 3.68× faster |
| Output reuse: argmax | 8 × 3, float64 | 810.0 | 220.0 | 3.68× faster |
| integer true divide | 3 elements, int64 | 523.6 | 142.1 | 3.68× faster |
| squared distance | 1,024 elements | 1,321.3 | 358.1 | 3.69× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 427.4 | 115.8 | 3.69× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,850.0 | 500.0 | 3.70× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,850.0 | 500.0 | 3.70× faster |
| where | 1,024 elements | 1,116.9 | 300.5 | 3.72× faster |
| vecdot | 3 elements | 408.0 | 109.5 | 3.73× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 4,100.0 | 1,100.0 | 3.73× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,100.0 | 3.73× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,100.0 | 3.73× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,850.0 | 1,300.0 | 3.73× faster |
| linspace: dtype=int64 | 512 samples | 4,225.0 | 1,130.0 | 3.74× faster |
| remainder | 1,024 elements | 5,148.7 | 1,375.5 | 3.74× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,000.0 | 800.0 | 3.75× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 800.0 | 3.75× faster |
| moveaxis | 1 × 3 | 2,066.5 | 550.5 | 3.75× faster |
| linspace: retstep=True | 512 samples | 3,270.0 | 870.0 | 3.76× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,700.0 | 1,250.0 | 3.76× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,730.0 | 460.0 | 3.76× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 420.3 | 111.5 | 3.77× faster |
| Output reuse: argmin | 8 × 3, float64 | 830.0 | 220.0 | 3.77× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,400.0 | 900.0 | 3.78× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,400.0 | 900.0 | 3.78× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,400.0 | 900.0 | 3.78× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,400.0 | 900.0 | 3.78× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,400.0 | 900.0 | 3.78× faster |
| broadcast arrays | 3 elements | 1,037.0 | 274.5 | 3.78× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,740.0 | 1,250.0 | 3.79× faster |
| linalg.norm | 1,024 elements | 1,186.8 | 312.5 | 3.80× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| expand dims | 3 elements | 1,177.5 | 309.5 | 3.80× faster |
| radians | 1,024 elements | 1,187.4 | 312.1 | 3.80× faster |
| 2D vector addition | existing row, tuple as left operand | 429.6 | 112.9 | 3.81× faster |
| hstack | 1,024 elements | 1,418.3 | 371.6 | 3.82× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 4,200.0 | 1,100.0 | 3.82× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,100.0 | 3.82× faster |
| 2D vector subtraction | existing row, tuple as right operand | 426.2 | 111.6 | 3.82× faster |
| 2D repeat, axis 1 | 48 × 64, count 2 | 4,604.5 | 1,204.0 | 3.82× faster |
| 2D vector addition | existing row, tuple as right operand | 434.1 | 113.3 | 3.83× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 600.0 | 3.83× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,300.0 | 600.0 | 3.83× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,300.0 | 600.0 | 3.83× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 453.0 | 118.0 | 3.84× faster |
| diff | 1,024 elements | 1,687.5 | 438.0 | 3.85× faster |
| integer operator.true divide | 3 elements, int64 | 536.8 | 139.3 | 3.85× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 700.0 | 3.86× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,100.0 | 800.0 | 3.88× faster |
| broadcast arrays | 1,024 elements | 1,023.0 | 264.0 | 3.88× faster |
| ravel multi index | 3 elements | 622.5 | 160.5 | 3.88× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 427.8 | 110.3 | 3.88× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,500.0 | 900.0 | 3.89× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,480.0 | 380.0 | 3.89× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,900.0 | 1,000.0 | 3.90× faster |
| Arguments: searchsorted right | 8 elements | 780.0 | 200.0 | 3.90× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,700.0 | 1,200.0 | 3.92× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,700.0 | 1,200.0 | 3.92× faster |
| broadcast shapes | 1,024 elements | 1,012.5 | 258.5 | 3.92× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 439.1 | 112.1 | 3.92× faster |
| 3D vector addition | existing row, tuple as left operand | 446.5 | 113.9 | 3.92× faster |
| 3D vector addition | existing row, tuple as right operand | 445.2 | 113.4 | 3.93× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,500.0 | 1,400.0 | 3.93× faster |
| diff | 3 elements | 1,413.5 | 359.0 | 3.94× faster |
| identity | 32 × 32 | 1,527.0 | 387.5 | 3.94× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 470.1 | 119.0 | 3.95× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,990.0 | 1,010.0 | 3.95× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,237.0 | 313.0 | 3.95× faster |
| linspace: dtype=bool | 512 samples | 3,840.0 | 970.0 | 3.96× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,550.0 | 895.0 | 3.97× faster |
| 3D vector subtraction | existing row, tuple as right operand | 466.9 | 117.6 | 3.97× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,430.0 | 360.0 | 3.97× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 443.3 | 111.6 | 3.97× faster |
| integer divide | 1,024 elements, int64 | 1,212.9 | 305.2 | 3.97× faster |
| broadcast shapes | 3 elements | 953.0 | 239.5 | 3.98× faster |
| repeat | 1,024 elements | 1,862.5 | 466.5 | 3.99× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,400.0 | 600.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,600.0 | 900.0 | 4.00× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,600.0 | 900.0 | 4.00× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 900.0 | 4.00× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,720.0 | 680.0 | 4.00× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,600.0 | 900.0 | 4.00× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 5,200.0 | 1,300.0 | 4.00× faster |
| Array method: all | 3 elements | 613.8 | 153.2 | 4.01× faster |
| 2D vector subtraction | existing row, tuple as left operand | 452.4 | 112.9 | 4.01× faster |
| integer true divide | 1,024 elements, int64 | 1,208.9 | 300.6 | 4.02× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,690.0 | 420.0 | 4.02× faster |
| Output reuse: sum Boolean rows | 512 × 64, bool | 12,693.5 | 3,148.0 | 4.03× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,775.0 | 440.0 | 4.03× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 4,450.0 | 1,100.0 | 4.05× faster |
| 3D vector subtraction | existing row, tuple as left operand | 468.2 | 115.6 | 4.05× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,650.0 | 900.0 | 4.06× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,460.0 | 360.0 | 4.06× faster |
| matmul | 1,024 elements | 932.2 | 229.2 | 4.07× faster |
| degrees | 1,024 elements | 1,250.4 | 306.6 | 4.08× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,100.0 | 1,250.0 | 4.08× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,450.0 | 600.0 | 4.08× faster |
| isposinf | 1,024 elements | 1,401.5 | 343.0 | 4.09× faster |
| rollaxis | 16 × 64 | 504.0 | 123.0 | 4.10× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,700.0 | 900.0 | 4.11× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,700.0 | 900.0 | 4.11× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,700.0 | 900.0 | 4.11× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,700.0 | 900.0 | 4.11× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,700.0 | 900.0 | 4.11× faster |
| rollaxis | 1 × 3 | 508.5 | 123.5 | 4.12× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,280.0 | 1,280.0 | 4.12× faster |
| Output reuse: radians | 512 × 3, float64 | 1,780.0 | 430.0 | 4.14× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 700.0 | 4.14× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 5,800.0 | 1,400.0 | 4.14× faster |
| zeros like: dtype=float | 8 elements | 790.0 | 190.0 | 4.16× faster |
| Array protocol: iter | 1,024 int64 elements | 21,402.5 | 5,136.4 | 4.17× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,345.0 | 1,280.0 | 4.18× faster |
| clip | 1,024 elements | 1,618.9 | 387.6 | 4.18× faster |
| Arguments: array split axis | 8 × 3, float64 | 4,220.0 | 1,010.0 | 4.18× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 11,700.0 | 2,800.0 | 4.18× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,600.0 | 1,100.0 | 4.18× faster |
| identity | 2 × 2 | 1,123.0 | 268.0 | 4.19× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 860.0 | 205.0 | 4.20× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,100.0 | 500.0 | 4.20× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,100.0 | 500.0 | 4.20× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,000.0 | 4.20× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,000.0 | 4.20× faster |
| zeros like: dtype=bool | 8 elements | 800.0 | 190.0 | 4.21× faster |
| rad2deg | 1,024 elements | 1,222.4 | 290.1 | 4.21× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 11,800.0 | 2,800.0 | 4.21× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 9,700.0 | 2,300.0 | 4.22× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,650.0 | 1,100.0 | 4.23× faster |
| Output reuse: nanmin along axis 0 | 8 × 33, float64, finite/NaN | 1,675.0 | 395.5 | 4.24× faster |
| take | 3 elements | 681.0 | 160.5 | 4.24× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,100.0 | 1,200.0 | 4.25× faster |
| Array protocol: reversed | 1,024 int64 elements | 21,380.5 | 5,019.1 | 4.26× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,790.0 | 420.0 | 4.26× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 640.0 | 150.0 | 4.27× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,350.0 | 550.0 | 4.27× faster |
| fromiter | 1,024 elements | 15,131.5 | 3,536.0 | 4.28× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 464.5 | 108.5 | 4.28× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 12,000.0 | 2,800.0 | 4.29× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 3,000.0 | 700.0 | 4.29× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,150.0 | 500.0 | 4.30× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 28,950.0 | 6,725.0 | 4.30× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,600.0 | 1,300.0 | 4.31× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,600.0 | 1,300.0 | 4.31× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 9,500.0 | 2,200.0 | 4.32× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 12,100.0 | 2,800.0 | 4.32× faster |
| expand dims | 1,024 elements | 1,239.0 | 286.5 | 4.32× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,900.0 | 900.0 | 4.33× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,900.0 | 900.0 | 4.33× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,600.0 | 600.0 | 4.33× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,300.0 | 530.0 | 4.34× faster |
| hypot | 1,024 elements | 4,254.9 | 980.1 | 4.34× faster |
| cumsum | 1,024 elements | 4,633.0 | 1,066.0 | 4.35× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,580.0 | 1,050.0 | 4.36× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,920.0 | 440.0 | 4.36× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 3,030.0 | 690.0 | 4.39× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,230.0 | 280.0 | 4.39× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 29,390.0 | 6,690.0 | 4.39× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 500.0 | 4.40× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,200.0 | 500.0 | 4.40× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,850.0 | 1,100.0 | 4.41× faster |
| broadcast to | 3 elements | 1,606.0 | 364.0 | 4.41× faster |
| 2D vector cross product | pre-existing rows | 334.4 | 75.5 | 4.43× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,600.0 | 800.0 | 4.50× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 800.0 | 4.50× faster |
| full like | 3 elements | 620.5 | 137.5 | 4.51× faster |
| zeros like: dtype=bool | 512 elements | 860.0 | 190.0 | 4.53× faster |
| unique: return index | 512 elements | 9,065.0 | 1,995.0 | 4.54× faster |
| Output reuse: nanmax | 512 × 3, float64 | 11,795.0 | 2,590.0 | 4.55× faster |
| zeros like: dtype=int | 8 elements | 820.0 | 180.0 | 4.56× faster |
| indices | 32 × 32 | 2,367.5 | 519.5 | 4.56× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,715.0 | 1,030.0 | 4.58× faster |
| ptp | 1,024 elements | 1,610.5 | 350.5 | 4.59× faster |
| in-place mod | 1,024 elements | 2,300.0 | 500.0 | 4.60× faster |
| around | 1,024 elements | 895.5 | 194.5 | 4.60× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,700.0 | 800.0 | 4.62× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,700.0 | 800.0 | 4.62× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,700.0 | 800.0 | 4.62× faster |
| distance | 1,024 elements | 1,711.5 | 369.3 | 4.63× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 26,255.0 | 5,660.0 | 4.64× faster |
| vecdot | 1,024 elements | 849.0 | 183.0 | 4.64× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,250.0 | 700.0 | 4.64× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,580.0 | 340.0 | 4.65× faster |
| linspace: endpoint=False | 512 samples | 3,150.0 | 675.0 | 4.67× faster |
| argwhere | 1,024 elements | 3,635.8 | 776.9 | 4.68× faster |
| dot | 3 elements | 361.0 | 77.0 | 4.69× faster |
| Output reuse: stack | 512 × 3, float64 | 5,020.0 | 1,070.0 | 4.69× faster |
| operator.matmul | 3 elements | 434.5 | 92.5 | 4.70× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,350.0 | 500.0 | 4.70× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 9,400.0 | 2,000.0 | 4.70× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,740.0 | 370.0 | 4.70× faster |
| ravel multi index | 1,024 elements | 3,780.0 | 800.5 | 4.72× faster |
| array split | 1,024 elements | 4,377.5 | 926.5 | 4.72× faster |
| Output reuse: logical and | 512 × 3, float64 | 1,850.0 | 390.0 | 4.74× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,800.0 | 800.0 | 4.75× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,800.0 | 800.0 | 4.75× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,800.0 | 800.0 | 4.75× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,470.0 | 520.0 | 4.75× faster |
| unique with inverse indices | 512 elements, int64, reversed | 11,650.0 | 2,450.0 | 4.76× faster |
| full | 3 elements | 483.5 | 101.5 | 4.76× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 6,200.0 | 1,300.0 | 4.77× faster |
| interp | 3 elements | 541.5 | 113.0 | 4.79× faster |
| interp.unordered | 3 elements | 546.5 | 114.0 | 4.79× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,775.0 | 370.0 | 4.80× faster |
| round | 1,024 elements | 872.5 | 181.8 | 4.80× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,400.0 | 500.0 | 4.80× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 27,050.1 | 5,605.0 | 4.83× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 11,600.0 | 2,400.0 | 4.83× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,320.0 | 480.0 | 4.83× faster |
| meshgrid | two 3-element vectors | 7,151.0 | 1,470.5 | 4.86× faster |
| Output reuse: take | 512 × 3, float64 | 2,095.0 | 430.0 | 4.87× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,900.0 | 800.0 | 4.88× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,900.0 | 800.0 | 4.88× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,345.0 | 480.0 | 4.89× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,900.0 | 1,400.0 | 4.93× faster |
| 2D vector dot product | pre-existing rows | 372.4 | 75.3 | 4.95× faster |
| split | 3 elements | 4,427.0 | 894.5 | 4.95× faster |
| operator.matmul | 1,024 elements | 868.0 | 175.0 | 4.96× faster |
| Output reuse: sum Boolean rows | 8 × 64, bool | 1,542.5 | 309.5 | 4.98× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,570.0 | 715.0 | 4.99× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,000.0 | 800.0 | 5.00× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 9,500.0 | 1,900.0 | 5.00× faster |
| dot | 1,024 elements | 830.9 | 165.6 | 5.02× faster |
| inner | 3 elements | 459.5 | 91.5 | 5.02× faster |
| Array method: mean | 1,024 elements | 1,559.0 | 309.5 | 5.04× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,300.0 | 1,250.0 | 5.04× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,050.0 | 1,200.0 | 5.04× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,060.0 | 210.0 | 5.05× faster |
| split | 1,024 elements | 5,039.5 | 995.5 | 5.06× faster |
| prod | 1,024 elements | 2,256.0 | 445.5 | 5.06× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,800.0 | 750.0 | 5.07× faster |
| inner | 1,024 elements | 898.5 | 177.0 | 5.08× faster |
| interp | 1,024 elements | 3,503.5 | 689.5 | 5.08× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 12,200.0 | 2,400.0 | 5.08× faster |
| array split | 3 elements | 3,943.5 | 775.5 | 5.09× faster |
| 3D vector dot product | pre-existing rows | 375.9 | 73.7 | 5.10× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 9,200.0 | 1,800.0 | 5.11× faster |
| zeros like: dtype=float | 512 elements | 1,000.0 | 195.0 | 5.13× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,600.0 | 700.0 | 5.14× faster |
| array | 1,024 elements | 18,704.0 | 3,613.7 | 5.18× faster |
| amin | 1,024 elements | 1,015.5 | 196.1 | 5.18× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 500.0 | 5.20× faster |
| zeros like: dtype=int | 512 elements | 1,040.0 | 200.0 | 5.20× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,600.0 | 500.0 | 5.20× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,680.0 | 320.0 | 5.25× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,100.0 | 2,300.0 | 5.26× faster |
| Output reuse: round | 8 × 3, float64 | 790.0 | 150.0 | 5.27× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,375.0 | 640.0 | 5.27× faster |
| Output reuse: amax | 512 × 3, float64 | 11,210.0 | 2,120.0 | 5.29× faster |
| amax | 1,024 elements | 1,068.5 | 200.8 | 5.32× faster |
| 3D vector squared length | pre-existing rows | 388.4 | 72.9 | 5.33× faster |
| squared length | 1,024 elements | 866.2 | 162.5 | 5.33× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,840.0 | 530.0 | 5.36× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,340.0 | 250.0 | 5.36× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,300.0 | 800.0 | 5.38× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 3,140.0 | 580.0 | 5.41× faster |
| linalg.det | 32 × 32 | 6,334.7 | 1,169.1 | 5.42× faster |
| hstack | 3 elements | 906.2 | 167.1 | 5.42× faster |
| repeat | 3 elements | 729.0 | 133.5 | 5.46× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,530.0 | 280.0 | 5.46× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,690.0 | 490.0 | 5.49× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,400.0 | 800.0 | 5.50× faster |
| bincount | 1,024 elements | 1,246.5 | 226.5 | 5.50× faster |
| broadcast to | 1,024 elements | 2,266.0 | 411.5 | 5.51× faster |
| Array method: mean | 3 elements | 1,399.0 | 253.5 | 5.52× faster |
| Arguments: unique options | 512 elements | 16,870.0 | 3,050.0 | 5.53× faster |
| nonzero | 1,024 elements | 2,343.0 | 423.5 | 5.53× faster |
| flatnonzero | 1,024 elements | 2,644.5 | 475.5 | 5.56× faster |
| squared length | 3 elements | 405.5 | 72.9 | 5.56× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,900.0 | 700.0 | 5.57× faster |
| Output reuse: sum | 512 × 3, float64 | 10,075.0 | 1,800.0 | 5.60× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 500.0 | 5.60× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 500.0 | 5.60× faster |
| determinant | 32 × 32 | 6,565.3 | 1,172.1 | 5.60× faster |
| 2D roll | 48 × 64, shifts (1, -1) | 7,114.5 | 1,269.0 | 5.61× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,500.0 | 800.0 | 5.62× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,600.0 | 1,700.0 | 5.65× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,695.0 | 300.0 | 5.65× faster |
| 2D vector squared length | pre-existing rows | 388.8 | 68.6 | 5.67× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,250.0 | 220.0 | 5.68× faster |
| ones | 3 elements | 541.9 | 94.9 | 5.71× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,000.0 | 700.0 | 5.71× faster |
| unique: return index, return counts, return inverse | 512 elements | 16,815.0 | 2,910.0 | 5.78× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 3,005.0 | 520.0 | 5.78× faster |
| Array protocol: contains | 1,024 int64 elements | 1,245.0 | 215.3 | 5.78× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,910.0 | 330.0 | 5.79× faster |
| isclose | 1,024 elements | 10,141.5 | 1,748.0 | 5.80× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 10,570.0 | 1,805.0 | 5.86× faster |
| argmin | 1,024 elements | 1,058.0 | 180.0 | 5.88× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,000.0 | 170.0 | 5.88× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 10,355.0 | 1,760.0 | 5.88× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,120.0 | 190.0 | 5.89× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 10,695.0 | 1,810.0 | 5.91× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 10,635.0 | 1,790.0 | 5.94× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 500.0 | 6.00× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 11,400.0 | 1,900.0 | 6.00× faster |
| Output reuse: sum | 8 × 3, float64 | 1,440.0 | 240.0 | 6.00× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 12,100.0 | 2,000.0 | 6.05× faster |
| Output reuse: take | 8 × 3, float64 | 1,150.0 | 190.0 | 6.05× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 3,110.0 | 510.0 | 6.10× faster |
| diagflat | 32 elements | 2,556.0 | 418.5 | 6.11× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,750.0 | 450.0 | 6.11× faster |
| Output reuse: isneginf | 8 × 3, float64 | 920.0 | 150.0 | 6.13× faster |
| zeros like | 1,024 elements | 957.7 | 156.0 | 6.14× faster |
| Output reuse: nansum along axis 1 | 512 × 64, float64, finite/NaN | 29,416.5 | 4,778.0 | 6.16× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 11,700.0 | 1,900.0 | 6.16× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 1,800.0 | 6.17× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,050.0 | 170.0 | 6.18× faster |
| Output reuse: prod | 8 × 3, float64 | 1,360.0 | 220.0 | 6.18× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,915.0 | 470.0 | 6.20× faster |
| Arguments: sort descending | 512 × 3, float64 | 7,265.0 | 1,170.0 | 6.21× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 15,470.0 | 2,490.0 | 6.21× faster |
| unique: return index | 8 elements | 2,750.0 | 440.0 | 6.25× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 11,900.0 | 1,900.0 | 6.26× faster |
| Output reuse: mean | 512 × 3, float64 | 11,320.0 | 1,800.0 | 6.29× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,070.0 | 170.0 | 6.29× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,800.0 | 600.0 | 6.33× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,800.0 | 600.0 | 6.33× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,800.0 | 600.0 | 6.33× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 25,730.0 | 4,050.0 | 6.35× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,100.0 | 1,900.0 | 6.37× faster |
| around | 3 elements | 741.0 | 116.0 | 6.39× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,280.0 | 200.0 | 6.40× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,690.0 | 1,200.0 | 6.41× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,850.0 | 600.0 | 6.42× faster |
| Output reuse: all | 8 × 3, float64 | 1,380.0 | 215.0 | 6.42× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,500.0 | 700.0 | 6.43× faster |
| Output reuse: amin | 8 × 3, float64 | 1,480.0 | 230.0 | 6.43× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,095.0 | 170.0 | 6.44× faster |
| Output reuse: amax | 8 × 3, float64 | 1,490.0 | 230.0 | 6.48× faster |
| Output reuse: nanmin | 512 × 3, float64 | 11,750.0 | 1,810.0 | 6.49× faster |
| random.uniform | 3 elements | 1,072.0 | 165.0 | 6.50× faster |
| sum | 1,024 elements | 1,180.3 | 181.5 | 6.50× faster |
| argmax | 3 elements | 765.5 | 117.5 | 6.51× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,850.0 | 1,050.0 | 6.52× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,200.0 | 1,100.0 | 6.55× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,900.0 | 1,050.0 | 6.57× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,950.0 | 600.0 | 6.58× faster |
| linspace | 1,024 elements | 3,169.4 | 480.5 | 6.60× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,300.0 | 1,100.0 | 6.64× faster |
| linspace: dtype=int64 | 8 samples | 3,530.0 | 530.0 | 6.66× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,000.0 | 600.0 | 6.67× faster |
| argmin | 3 elements | 782.0 | 117.0 | 6.68× faster |
| linspace: dtype=float64 | 8 samples | 3,095.0 | 460.0 | 6.73× faster |
| Output reuse: any | 8 × 3, float64 | 1,415.0 | 210.0 | 6.74× faster |
| unique with inverse indices | 512 elements, float64, reversed | 12,850.0 | 1,900.0 | 6.76× faster |
| Output reuse: var | 512 × 3, float64 | 25,025.0 | 3,695.0 | 6.77× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 28,935.0 | 4,270.0 | 6.78× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,800.0 | 1,000.0 | 6.80× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,800.0 | 1,000.0 | 6.80× faster |
| linspace: dtype=bool | 8 samples | 3,265.0 | 480.0 | 6.80× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 11,700.0 | 1,700.0 | 6.88× faster |
| ones like | 3 elements | 793.0 | 115.0 | 6.90× faster |
| Arguments: prod dtype | 512 × 3, float64 | 8,630.0 | 1,250.0 | 6.90× faster |
| searchsorted | 3 elements | 639.0 | 92.5 | 6.91× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,260.0 | 180.0 | 7.00× faster |
| round | 3 elements | 690.5 | 98.6 | 7.00× faster |
| argsort | 3 elements, non-monotonic | 914.0 | 130.5 | 7.00× faster |
| allclose | 1,024 elements | 11,466.5 | 1,637.0 | 7.00× faster |
| linspace: retstep=True | 8 samples | 2,810.0 | 400.0 | 7.02× faster |
| Arguments: var ddof | 512 × 3, float64 | 25,160.0 | 3,580.0 | 7.03× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 26,620.0 | 3,770.0 | 7.06× faster |
| diagflat | 3 elements | 2,253.0 | 318.0 | 7.08× faster |
| Arguments: interp period | 8 elements | 6,095.0 | 860.0 | 7.09× faster |
| tile | 1,024 elements | 2,356.0 | 332.0 | 7.10× faster |
| Arguments: argsort descending | 512 × 3, float64 | 8,000.0 | 1,120.0 | 7.14× faster |
| interp.unordered | 1,024 elements | 40,516.5 | 5,605.0 | 7.23× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,300.0 | 1,000.0 | 7.30× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,660.0 | 3,470.0 | 7.39× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,700.0 | 500.0 | 7.40× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,925.0 | 260.0 | 7.40× faster |
| zeros like | 3 elements | 696.0 | 93.5 | 7.44× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,350.0 | 450.0 | 7.44× faster |
| linspace: endpoint=False | 8 samples | 2,680.0 | 360.0 | 7.44× faster |
| Output reuse: amin | 512 × 3, float64 | 11,200.0 | 1,500.0 | 7.47× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,500.0 | 1,000.0 | 7.50× faster |
| Output reuse: nanmin across rows | 8 × 33, float64 | 1,665.0 | 221.5 | 7.52× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,440.0 | 190.0 | 7.58× faster |
| ptp | 3 elements | 1,383.5 | 182.5 | 7.58× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 12,900.0 | 1,700.0 | 7.59× faster |
| Arguments: var correction | 512 × 3, float64 | 25,945.0 | 3,390.0 | 7.65× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,900.0 | 900.0 | 7.67× faster |
| outer | 3 elements | 1,236.0 | 160.5 | 7.70× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,600.0 | 3,440.0 | 7.73× faster |
| prod | 3 elements | 960.5 | 124.0 | 7.75× faster |
| isneginf | 3 elements | 841.0 | 108.5 | 7.75× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,075.0 | 3,490.0 | 7.76× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,600.0 | 850.0 | 7.76× faster |
| Output reuse: nanmax across rows | 8 × 33, float64 | 1,690.5 | 217.5 | 7.77× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,900.0 | 500.0 | 7.80× faster |
| any | 3 elements | 1,209.0 | 154.0 | 7.85× faster |
| Output reuse: nansum | 512 × 3, float64 | 12,250.0 | 1,560.0 | 7.85× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 27,250.0 | 3,470.0 | 7.85× faster |
| Arguments: var dtype | 512 × 3, float64 | 26,425.0 | 3,355.0 | 7.88× faster |
| cumprod | 3 elements | 995.2 | 124.0 | 8.03× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 29,085.0 | 3,620.0 | 8.03× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,125.0 | 140.0 | 8.04× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,930.0 | 240.0 | 8.04× faster |
| cumsum | 3 elements | 1,075.0 | 132.5 | 8.11× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,500.0 | 800.0 | 8.12× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,500.0 | 800.0 | 8.12× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,480.0 | 180.0 | 8.22× faster |
| Output reuse: prod | 512 × 3, float64 | 8,325.0 | 1,010.0 | 8.24× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,600.0 | 800.0 | 8.25× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 14,110.0 | 1,710.0 | 8.25× faster |
| amax | 3 elements | 957.6 | 116.0 | 8.26× faster |
| amin | 3 elements | 905.1 | 108.1 | 8.37× faster |
| sum | 3 elements | 932.2 | 110.7 | 8.42× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,940.0 | 230.0 | 8.43× faster |
| squared distance | 3 elements | 618.3 | 73.0 | 8.47× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,800.0 | 800.0 | 8.50× faster |
| cross | 1,024 × 3 | 16,346.0 | 1,896.7 | 8.62× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,900.0 | 800.0 | 8.62× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,900.0 | 800.0 | 8.62× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,900.0 | 220.0 | 8.64× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,050.0 | 700.0 | 8.64× faster |
| mean | 1,024 elements | 1,895.5 | 216.5 | 8.76× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,150.0 | 700.0 | 8.79× faster |
| 2D vector squared distance | pre-existing rows | 646.6 | 73.5 | 8.80× faster |
| any | 1,024 elements | 1,360.5 | 154.0 | 8.83× faster |
| 3D vector squared distance | pre-existing rows | 641.2 | 72.4 | 8.86× faster |
| 2D vector length (norm) | pre-existing rows | 738.6 | 83.3 | 8.87× faster |
| clip | 3 elements | 1,306.3 | 146.9 | 8.89× faster |
| var | 1,024 elements | 5,544.5 | 617.5 | 8.98× faster |
| 3D vector length (norm) | pre-existing rows | 747.1 | 83.2 | 8.98× faster |
| std | 1,024 elements | 5,912.5 | 654.0 | 9.04× faster |
| indices | 2 × 2 | 1,688.0 | 186.0 | 9.08× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,400.0 | 700.0 | 9.14× faster |
| Output reuse: logical or | 512 × 3, float64 | 1,840.0 | 200.0 | 9.20× faster |
| Output reuse: ptp | 8 × 3, float64 | 2,030.0 | 220.0 | 9.23× faster |
| linalg.norm | 3 elements | 737.3 | 79.6 | 9.26× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,330.0 | 250.0 | 9.32× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,330.0 | 250.0 | 9.32× faster |
| isposinf | 3 elements | 1,027.5 | 108.0 | 9.51× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 6,700.0 | 700.0 | 9.57× faster |
| interp.periodic | 3 elements | 5,554.0 | 577.5 | 9.62× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,650.0 | 170.0 | 9.71× faster |
| roll | 1,024 elements | 4,514.5 | 464.5 | 9.72× faster |
| 2D vector distance | pre-existing rows | 1,020.7 | 103.2 | 9.89× faster |
| sin | 1,024 elements | 3,929.6 | 397.2 | 9.89× faster |
| distance | 3 elements | 1,026.6 | 103.7 | 9.90× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 8,720.0 | 880.0 | 9.91× faster |
| all | 3 elements | 1,119.4 | 112.5 | 9.95× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 8,900.0 | 880.0 | 10.11× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 10,060.0 | 980.0 | 10.27× faster |
| unique with inverse indices | 8 elements, float64, reversed | 7,200.0 | 700.0 | 10.29× faster |
| tan | 1,024 elements | 4,592.1 | 442.5 | 10.38× faster |
| 3D vector distance | pre-existing rows | 1,076.4 | 103.6 | 10.39× faster |
| Output reuse: mean | 8 × 3, float64 | 2,560.0 | 240.0 | 10.67× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,500.0 | 600.0 | 10.83× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 19,562.5 | 1,800.0 | 10.87× faster |
| unique with inverse indices | 8 elements, int64, reversed | 6,550.0 | 600.0 | 10.92× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 6,600.0 | 600.0 | 11.00× faster |
| mean | 3 elements | 1,683.5 | 152.5 | 11.04× faster |
| cos | 1,024 elements | 4,443.7 | 400.2 | 11.10× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 2,020.0 | 180.0 | 11.22× faster |
| 2D roll | 8 × 12, shifts (1, -1) | 6,450.0 | 570.0 | 11.32× faster |
| determinant | 3 × 3 | 1,559.8 | 137.8 | 11.32× faster |
| linspace: array endpoints, axis=1 | 512 samples | 12,890.0 | 1,135.0 | 11.36× faster |
| fabs | 1,024 elements | 2,618.5 | 230.5 | 11.36× faster |
| linalg.det | 3 × 3 | 1,492.8 | 131.3 | 11.37× faster |
| sort | 1,024 elements, non-monotonic, repeated | 18,812.0 | 1,652.0 | 11.39× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 6,900.0 | 600.0 | 11.50× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,240.0 | 280.0 | 11.57× faster |
| normalize | 3 elements | 1,147.8 | 97.3 | 11.80× faster |
| Output reuse: std | 8 × 3, float64 | 5,965.0 | 500.0 | 11.93× faster |
| 2D vector normalization | pre-existing rows | 1,161.8 | 96.7 | 12.01× faster |
| nansum | 1,024 elements, finite/NaN | 4,421.5 | 366.0 | 12.08× faster |
| linspace | 3 elements | 2,426.2 | 198.5 | 12.22× faster |
| Output reuse: var | 8 × 3, float64 | 5,690.0 | 450.0 | 12.64× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,965.0 | 230.0 | 12.89× faster |
| argwhere | 3 elements | 1,530.8 | 118.7 | 12.90× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 28,090.0 | 2,160.0 | 13.00× faster |
| unique: return counts | 8 elements | 5,375.0 | 410.0 | 13.11× faster |
| Arguments: unique equal nan | 8 elements | 5,010.0 | 380.0 | 13.18× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,655.0 | 580.0 | 13.20× faster |
| 3D vector normalization | pre-existing rows | 1,256.1 | 95.0 | 13.22× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 28,955.0 | 2,120.0 | 13.66× faster |
| linspace: array endpoints, axis=1 | 8 samples | 7,830.0 | 570.0 | 13.74× faster |
| roll | 3 elements | 4,227.0 | 304.0 | 13.90× faster |
| mean method: out | 512 × 4 × 3, float64 | 27,455.0 | 1,950.0 | 14.08× faster |
| unique: return index, return counts, return inverse | 8 elements | 8,745.0 | 620.0 | 14.10× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 30,975.0 | 2,140.0 | 14.47× faster |
| Output reuse: any | 512 × 3, float64 | 7,830.0 | 540.0 | 14.50× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,830.0 | 400.0 | 14.57× faster |
| mean function: out | 512 × 4 × 3, float64 | 29,545.0 | 2,020.0 | 14.63× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 30,225.1 | 2,065.0 | 14.64× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 32,315.0 | 2,150.0 | 15.03× faster |
| Arguments: std correction | 8 × 3, float64 | 5,795.0 | 385.0 | 15.05× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 29,110.0 | 1,920.0 | 15.16× faster |
| Arguments: var correction | 8 × 3, float64 | 5,795.0 | 380.0 | 15.25× faster |
| tile | 3 elements | 2,079.5 | 135.5 | 15.35× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,765.0 | 370.0 | 15.58× faster |
| random.randint | 3 elements | 3,110.0 | 199.5 | 15.59× faster |
| nanmax | 3 elements, finite/NaN | 1,655.5 | 106.0 | 15.62× faster |
| Output reuse: all | 512 × 3, float64 | 7,810.0 | 500.0 | 15.62× faster |
| Arguments: unique options | 8 elements | 9,355.0 | 590.0 | 15.86× faster |
| nanmin | 3 elements, finite/NaN | 1,679.5 | 104.5 | 16.07× faster |
| Arguments: std ddof | 8 × 3, float64 | 6,135.0 | 380.0 | 16.14× faster |
| Array protocol: contains | 3 int64 elements | 1,051.0 | 64.8 | 16.22× faster |
| unique | 3 elements | 5,400.0 | 329.2 | 16.40× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,490.0 | 320.0 | 17.16× faster |
| sum method: out | 512 × 4 × 3, float64 | 27,005.0 | 1,525.0 | 17.71× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 26,490.0 | 1,470.0 | 18.02× faster |
| Output reuse: nansum along axis 1 | 8 × 33, float64, finite/NaN | 2,835.5 | 153.0 | 18.53× faster |
| unique | 1,024 elements | 9,064.5 | 484.7 | 18.70× faster |
| sum function: out | 512 × 4 × 3, float64 | 26,465.0 | 1,410.0 | 18.77× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 26,525.0 | 1,410.0 | 18.81× faster |
| nansum | 3 elements, finite/NaN | 2,364.5 | 115.5 | 20.47× faster |
| Output reuse: ptp | 512 × 3, float64 | 21,675.0 | 920.0 | 23.56× faster |
| unique: axis=0, return counts | 512 × 2 | 143,025.0 | 5,010.0 | 28.55× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 20,460.0 | 680.0 | 30.09× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 149,925.0 | 4,910.0 | 30.53× faster |
| unique: axis=0, return index | 8 × 2 | 15,940.0 | 520.0 | 30.65× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 21,820.0 | 705.0 | 30.95× faster |
| unique: axis=0, return index | 512 × 2 | 144,830.0 | 4,560.0 | 31.76× faster |
| std | 3 elements | 5,137.0 | 153.0 | 33.58× faster |
| unique: axis=0, return counts | 8 × 2 | 19,100.0 | 560.0 | 34.11× faster |
| isclose | 3 elements | 8,370.0 | 245.0 | 34.16× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 193,770.0 | 5,340.0 | 36.29× faster |
| var | 3 elements | 4,781.5 | 112.0 | 42.69× faster |
| allclose | 3 elements | 11,356.0 | 140.5 | 80.83× faster |
| 3D vector cross product | pre-existing rows | 10,949.5 | 97.7 | 112.07× faster |
| cross | 3 elements | 11,374.0 | 94.1 | 120.87× faster |
| Array protocol: repr | 3 int64 elements | 14,035.0 | 111.4 | 125.99× faster |
| coplanar | 4 points | 13,476.5 | 50.5 | 266.86× faster |
| coplanar | 1,024 points | 708,709.1 | 1,033.0 | 686.07× faster |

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
