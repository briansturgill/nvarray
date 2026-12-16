# nvarray native benchmark with output reuse disabled (arm64, Windows)

**2026-12-16 11:42 Mountain Standard Time** · **3138 benchmark measurements** · **1569 NumPy comparisons**
**Host** Fred Windows ARM64 · **Source** `5bb10ac67bf01332d1b0c9a543b3175827394a46`

Timing includes the native benchmark inventory with caller-provided `out=`
destinations excluded. In-place and assignment fixtures create fresh
destinations for each timed round.

nvarray faster than NumPy: **1563/1569**
Median nvarray vs NumPy: **3.01× faster** · Average nvarray vs NumPy: **4.96× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| ascontiguousarray **NumPy wins** | 3 elements | 76.5 | 80.0 | 1.05× slower |
| asarray **NumPy wins** | 3 elements | 79.0 | 82.5 | 1.04× slower |
| asarray **NumPy wins** | 1,024 elements | 79.0 | 82.0 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 77.0 | 79.5 | 1.03× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 51.6 | 51.9 | 1.01× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 51.4 | 51.5 | 1.00× slower |
| Array method: tolist | 3 elements | 100.1 | 98.8 | 1.01× faster |
| Array method: tobytes | 1,024 elements | 197.6 | 194.8 | 1.01× faster |
| Array method: tobytes | 3 elements | 81.9 | 78.3 | 1.05× faster |
| Array method: reshape | 1,024 elements | 136.5 | 129.4 | 1.05× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,349.7 | 1,230.3 | 1.10× faster |
| Arguments: array copy | 512 × 3, float64 | 110.0 | 100.0 | 1.10× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 50,657.0 | 45,598.5 | 1.11× faster |
| Arguments: asarray copy | 8 × 3, float64 | 100.0 | 90.0 | 1.11× faster |
| Arguments: asarray copy | 512 × 3, float64 | 100.0 | 90.0 | 1.11× faster |
| Array protocol: reversed | 3 int64 elements | 206.8 | 186.1 | 1.11× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 112.5 | 101.0 | 1.11× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 56,234.0 | 49,676.0 | 1.13× faster |
| Array method: tolist.rows | 3 × 3 float64 | 156.5 | 138.0 | 1.13× faster |
| Array method: tolist | 1,024 elements | 11,728.0 | 10,103.5 | 1.16× faster |
| Array method: transpose | 1,024 elements | 172.5 | 148.5 | 1.16× faster |
| Array method: reshape | 3 elements | 136.6 | 114.6 | 1.19× faster |
| Array method: transpose | 3 elements | 173.0 | 143.0 | 1.21× faster |
| Arguments: array copy | 8 × 3, float64 | 110.0 | 90.0 | 1.22× faster |
| Arguments: astype copy | 8 × 3, float64 | 110.0 | 90.0 | 1.22× faster |
| Array method: ravel | 1,024 elements | 97.4 | 79.0 | 1.23× faster |
| Array method: ravel | 3 elements | 97.4 | 78.8 | 1.24× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,558.8 | 1,227.7 | 1.27× faster |
| Arguments: astype copy | 512 × 3, float64 | 115.0 | 90.0 | 1.28× faster |
| float64 | scalar 1,024 | 102.5 | 79.0 | 1.30× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 51,435.5 | 39,557.5 | 1.30× faster |
| float64 | scalar 3 | 103.5 | 78.5 | 1.32× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 47,140.5 | 35,379.5 | 1.33× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 400.0 | 300.0 | 1.33× faster |
| zeros | 1,024 elements | 229.2 | 169.9 | 1.35× faster |
| remainder | 3 elements | 271.2 | 197.4 | 1.37× faster |
| mod | 3 elements | 270.4 | 196.6 | 1.38× faster |
| nvarray | 3 elements | 119.9 | 86.8 | 1.38× faster |
| zeros | 3 elements | 119.7 | 86.1 | 1.39× faster |
| iterable | 3 elements | 110.0 | 78.0 | 1.41× faster |
| iterable | 1,024 elements | 110.0 | 78.0 | 1.41× faster |
| divide | 3 elements | 243.4 | 171.8 | 1.42× faster |
| true divide | 3 elements | 243.4 | 171.8 | 1.42× faster |
| nvarray | 1,024 elements | 229.2 | 160.0 | 1.43× faster |
| empty | 3 elements | 120.4 | 83.6 | 1.44× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,790.0 | 3,960.0 | 1.46× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 5,795.0 | 3,950.0 | 1.47× faster |
| integer add | 1,024 elements, int64 | 473.1 | 318.9 | 1.48× faster |
| trunc | 3 elements | 248.0 | 167.0 | 1.49× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,169.4 | 1,447.7 | 1.50× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 450.0 | 300.0 | 1.50× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,200.0 | 800.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 300.0 | 200.0 | 1.50× faster |
| Arguments: empty like shape | 8 × 3, float64 | 270.0 | 180.0 | 1.50× faster |
| floor divide | 3 elements | 271.5 | 177.8 | 1.53× faster |
| interp.periodic | 1,024 elements | 25,242.0 | 16,433.5 | 1.54× faster |
| empty | 1,024 elements | 141.4 | 91.7 | 1.54× faster |
| absolute | 1,024 elements | 412.5 | 264.7 | 1.56× faster |
| negative | 1,024 elements | 411.0 | 263.4 | 1.56× faster |
| integer operator.add | 1,024 elements, int64 | 480.2 | 306.5 | 1.57× faster |
| sqrt | 1,024 elements | 615.2 | 391.7 | 1.57× faster |
| frombuffer.writable | 1,024 elements | 166.5 | 106.0 | 1.57× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,100.0 | 699.9 | 1.57× faster |
| abs | 1,024 elements | 418.5 | 265.2 | 1.58× faster |
| array | 3 elements | 221.1 | 140.1 | 1.58× faster |
| integer add | 3 elements, int64 | 248.9 | 157.2 | 1.58× faster |
| ndim | 3 elements | 152.0 | 96.0 | 1.58× faster |
| frombuffer.writable | 3 elements | 165.5 | 104.5 | 1.58× faster |
| fabs | 3 elements | 251.0 | 157.5 | 1.59× faster |
| ndim | 1,024 elements | 151.0 | 94.5 | 1.60× faster |
| Array protocol: pickle | 1,024 int64 elements | 3,803.1 | 2,364.9 | 1.61× faster |
| Arguments: empty like shape | 512 × 3, float64 | 290.0 | 180.0 | 1.61× faster |
| integer maximum | 1,024 elements, int64 | 504.6 | 313.0 | 1.61× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 15,670.0 | 9,710.0 | 1.61× faster |
| integer minimum | 1,024 elements, int64 | 504.2 | 311.4 | 1.62× faster |
| empty like | 3 elements | 204.5 | 126.0 | 1.62× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 15,715.0 | 9,665.0 | 1.63× faster |
| integer multiply | 3 elements, int64 | 249.5 | 152.9 | 1.63× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 15,890.0 | 9,730.0 | 1.63× faster |
| fromiter | 3 elements | 375.0 | 228.5 | 1.64× faster |
| integer subtract | 3 elements, int64 | 247.7 | 150.9 | 1.64× faster |
| left shift | 3 elements | 246.7 | 149.4 | 1.65× faster |
| Arguments: fromiter count | 8 Python integers | 480.0 | 290.0 | 1.66× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 9,500.0 | 5,700.0 | 1.67× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 500.0 | 300.0 | 1.67× faster |
| frombuffer | 1,024 elements | 163.5 | 98.0 | 1.67× faster |
| square | 3 elements | 246.0 | 147.0 | 1.67× faster |
| integer floor divide | 3 elements, int64 | 249.0 | 148.1 | 1.68× faster |
| right shift | 3 elements | 248.3 | 147.3 | 1.69× faster |
| logical not | 1,024 elements | 663.0 | 392.9 | 1.69× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 9,300.0 | 5,500.0 | 1.69× faster |
| integer not equal | 1,024 elements, int64 | 460.7 | 272.0 | 1.69× faster |
| integer power | 3 elements, int64 | 250.3 | 147.0 | 1.70× faster |
| integer pow | 3 elements, int64 | 250.7 | 147.0 | 1.71× faster |
| arcsin | 3 elements | 255.0 | 149.0 | 1.71× faster |
| Array method: copy | 3 elements | 163.0 | 95.2 | 1.71× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,200.0 | 700.0 | 1.71× faster |
| integer subtract | 1,024 elements, int64 | 466.3 | 271.1 | 1.72× faster |
| frombuffer | 3 elements | 167.0 | 97.0 | 1.72× faster |
| integer less | 1,024 elements, int64 | 436.6 | 253.3 | 1.72× faster |
| 3D vector component-wise division | pre-existing rows | 257.0 | 148.9 | 1.73× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,295.0 | 750.0 | 1.73× faster |
| ones | 1,024 elements | 721.5 | 417.6 | 1.73× faster |
| Array method: flatten | 3 elements | 165.5 | 95.7 | 1.73× faster |
| integer equal | 1,024 elements, int64 | 437.0 | 252.6 | 1.73× faster |
| logical xor | 3 elements | 248.9 | 143.4 | 1.74× faster |
| integer less equal | 1,024 elements, int64 | 440.8 | 253.9 | 1.74× faster |
| Arguments: searchsorted right | 512 elements | 660.0 | 380.0 | 1.74× faster |
| copysign | 1,024 elements | 696.0 | 400.0 | 1.74× faster |
| arcsinh | 3 elements | 272.0 | 156.0 | 1.74× faster |
| integer greater | 1,024 elements, int64 | 442.0 | 252.8 | 1.75× faster |
| integer greater equal | 1,024 elements, int64 | 441.5 | 252.4 | 1.75× faster |
| isnan | 1,024 elements | 416.0 | 237.5 | 1.75× faster |
| sinh | 3 elements | 263.0 | 150.0 | 1.75× faster |
| size | 3 elements | 181.5 | 103.5 | 1.75× faster |
| 2D vector component-wise division | pre-existing rows | 256.7 | 146.2 | 1.76× faster |
| trunc | 1,024 elements | 436.5 | 248.5 | 1.76× faster |
| size | 1,024 elements | 181.0 | 103.0 | 1.76× faster |
| arctan | 3 elements | 258.5 | 147.0 | 1.76× faster |
| Array protocol: unpickle | 3 int64 elements | 1,947.9 | 1,107.2 | 1.76× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,380.0 | 780.0 | 1.77× faster |
| bitwise xor | 3 elements | 249.2 | 140.4 | 1.77× faster |
| log10 | 3 elements | 256.5 | 144.5 | 1.78× faster |
| bitwise and | 3 elements | 248.0 | 139.6 | 1.78× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 570.0 | 320.0 | 1.78× faster |
| log1p | 3 elements | 263.0 | 147.5 | 1.78× faster |
| bitwise or | 3 elements | 249.6 | 139.9 | 1.78× faster |
| integer remainder | 3 elements, int64 | 248.8 | 139.4 | 1.78× faster |
| operator.divmod | 3 elements | 567.7 | 317.9 | 1.79× faster |
| square | 1,024 elements | 426.5 | 238.5 | 1.79× faster |
| integer mod | 3 elements, int64 | 248.6 | 138.7 | 1.79× faster |
| expm1 | 3 elements | 260.5 | 145.0 | 1.80× faster |
| integer equal | 3 elements, int64 | 248.5 | 138.2 | 1.80× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 500.0 | 1.80× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 900.0 | 500.0 | 1.80× faster |
| subtract | 1,024 elements | 494.4 | 274.2 | 1.80× faster |
| exp | 3 elements | 252.5 | 140.0 | 1.80× faster |
| full | 1,024 elements | 660.0 | 365.0 | 1.81× faster |
| Array method: prod | 1,024 elements | 1,678.0 | 927.5 | 1.81× faster |
| multiply | 1,024 elements | 495.4 | 273.7 | 1.81× faster |
| floor divide | 1,024 elements | 7,491.8 | 4,137.5 | 1.81× faster |
| integer less | 3 elements, int64 | 250.1 | 138.1 | 1.81× faster |
| add | 1,024 elements | 501.1 | 276.0 | 1.82× faster |
| logical or | 3 elements | 254.2 | 140.0 | 1.82× faster |
| integer not equal | 3 elements, int64 | 250.0 | 137.6 | 1.82× faster |
| deg2rad | 3 elements | 229.5 | 126.3 | 1.82× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,000.0 | 550.0 | 1.82× faster |
| radians | 3 elements | 228.9 | 125.8 | 1.82× faster |
| Array method: astype | 3 elements | 202.2 | 110.9 | 1.82× faster |
| integer greater | 3 elements, int64 | 250.6 | 137.4 | 1.82× faster |
| bitwise or | 1,024 elements | 476.7 | 261.3 | 1.82× faster |
| integer less equal | 3 elements, int64 | 252.0 | 138.1 | 1.82× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,100.0 | 600.0 | 1.83× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 550.0 | 300.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,100.0 | 600.0 | 1.83× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 330.0 | 180.0 | 1.83× faster |
| bitwise and | 1,024 elements | 478.3 | 260.4 | 1.84× faster |
| isinf | 1,024 elements | 425.0 | 230.5 | 1.84× faster |
| less equal | 3 elements | 256.9 | 139.2 | 1.85× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,400.0 | 1,300.0 | 1.85× faster |
| bitwise xor | 1,024 elements | 480.6 | 260.1 | 1.85× faster |
| less | 3 elements | 256.5 | 138.7 | 1.85× faster |
| integer operator.not equal | 1,024 elements, int64 | 474.9 | 256.6 | 1.85× faster |
| not equal | 3 elements | 256.5 | 138.5 | 1.85× faster |
| equal | 3 elements | 256.8 | 138.1 | 1.86× faster |
| arctan2 | 3 elements | 268.6 | 144.0 | 1.87× faster |
| divide | 1,024 elements | 482.3 | 258.3 | 1.87× faster |
| Array method: copy | 1,024 elements | 338.2 | 181.1 | 1.87× faster |
| unique: return counts | 512 elements | 7,210.0 | 3,860.0 | 1.87× faster |
| nanmin | 1,024 elements, finite/NaN | 1,729.0 | 925.0 | 1.87× faster |
| greater | 3 elements | 259.0 | 138.4 | 1.87× faster |
| nanmax | 1,024 elements, finite/NaN | 1,736.0 | 927.5 | 1.87× faster |
| Array method: flatten | 1,024 elements | 337.6 | 180.3 | 1.87× faster |
| integer greater equal | 3 elements, int64 | 256.0 | 136.7 | 1.87× faster |
| greater equal | 3 elements | 259.9 | 138.1 | 1.88× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 320.0 | 170.0 | 1.88× faster |
| rint | 3 elements | 240.0 | 127.5 | 1.88× faster |
| integer operator.equal | 1,024 elements, int64 | 448.0 | 237.7 | 1.88× faster |
| integer operator.less | 1,024 elements, int64 | 448.1 | 237.5 | 1.89× faster |
| integer operator.add | 3 elements, int64 | 260.8 | 138.2 | 1.89× faster |
| in-place floor divide | 1,024 elements | 1,700.0 | 900.0 | 1.89× faster |
| divmod | 1,024 elements | 7,860.2 | 4,154.0 | 1.89× faster |
| true divide | 1,024 elements | 488.8 | 258.1 | 1.89× faster |
| log2 | 3 elements | 262.0 | 138.0 | 1.90× faster |
| integer operator.subtract | 1,024 elements, int64 | 485.0 | 254.6 | 1.90× faster |
| integer operator.greater | 1,024 elements, int64 | 454.5 | 238.4 | 1.91× faster |
| integer divmod | 3 elements, int64 | 564.6 | 296.1 | 1.91× faster |
| log | 3 elements | 259.5 | 136.0 | 1.91× faster |
| integer operator.less equal | 1,024 elements, int64 | 455.2 | 238.5 | 1.91× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,100.0 | 1.91× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,100.0 | 1,100.0 | 1.91× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,100.0 | 1.91× faster |
| Array protocol: pickle | 3 int64 elements | 3,114.7 | 1,628.7 | 1.91× faster |
| degrees | 3 elements | 227.7 | 118.6 | 1.92× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,400.0 | 1,250.0 | 1.92× faster |
| copysign | 3 elements | 267.0 | 139.0 | 1.92× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,500.0 | 1,300.0 | 1.92× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 905.0 | 470.0 | 1.93× faster |
| rad2deg | 3 elements | 227.8 | 118.3 | 1.93× faster |
| integer operator.subtract | 3 elements, int64 | 259.6 | 134.7 | 1.93× faster |
| where(condition): 1d | 8 elements | 270.0 | 140.0 | 1.93× faster |
| integer operator.greater equal | 1,024 elements, int64 | 456.6 | 236.6 | 1.93× faster |
| logical and | 3 elements | 253.4 | 131.1 | 1.93× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 310.0 | 160.0 | 1.94× faster |
| logical and | 1,024 elements | 996.4 | 512.8 | 1.94× faster |
| fmin | 1,024 elements | 516.5 | 265.5 | 1.95× faster |
| fmax | 1,024 elements | 517.5 | 266.0 | 1.95× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 481.3 | 247.2 | 1.95× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,910.0 | 980.0 | 1.95× faster |
| hypot | 3 elements | 252.5 | 129.4 | 1.95× faster |
| minimum | 1,024 elements | 491.7 | 251.9 | 1.95× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 8,400.0 | 4,300.0 | 1.95× faster |
| integer multiply | 1,024 elements, int64 | 763.8 | 389.9 | 1.96× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 483.7 | 246.8 | 1.96× faster |
| isscalar | 3 elements | 443.0 | 226.0 | 1.96× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,550.0 | 1,300.0 | 1.96× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,530.0 | 780.0 | 1.96× faster |
| integer operator.multiply | 3 elements, int64 | 261.1 | 132.9 | 1.96× faster |
| operator.xor | 1,024 elements | 487.4 | 246.7 | 1.98× faster |
| maximum | 1,024 elements | 491.9 | 248.8 | 1.98× faster |
| operator.left shift | 3 elements | 259.7 | 131.3 | 1.98× faster |
| Array method: min | 1,024 elements | 482.5 | 243.9 | 1.98× faster |
| right shift | 1,024 elements | 526.3 | 265.6 | 1.98× faster |
| operator.floordiv | 3 elements | 261.2 | 131.6 | 1.98× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,950.0 | 5,000.0 | 1.99× faster |
| concatenate | 3 elements | 414.0 | 208.0 | 1.99× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,550.0 | 5,300.0 | 1.99× faster |
| integer minimum | 3 elements, int64 | 248.7 | 124.5 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 600.0 | 300.0 | 2.00× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 1,350.0 | 2.00× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,600.0 | 4,800.0 | 2.00× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,200.0 | 5,100.0 | 2.00× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,600.0 | 5,300.0 | 2.00× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 8,400.0 | 4,200.0 | 2.00× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 500.0 | 250.0 | 2.00× faster |
| where(condition): 2d | 8 × 2 | 440.0 | 220.0 | 2.00× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 400.0 | 200.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 400.0 | 200.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 400.0 | 200.0 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 900.0 | 450.0 | 2.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 900.0 | 450.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 800.0 | 400.0 | 2.00× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 600.0 | 300.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 400.0 | 200.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 400.0 | 200.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 400.0 | 200.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 300.0 | 150.0 | 2.00× faster |
| operator.right shift | 3 elements | 260.7 | 130.3 | 2.00× faster |
| isscalar | 1,024 elements | 448.5 | 224.0 | 2.00× faster |
| full like | 1,024 elements | 810.5 | 403.5 | 2.01× faster |
| integer maximum | 3 elements, int64 | 247.3 | 122.8 | 2.01× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,230.0 | 610.0 | 2.02× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 11,500.0 | 5,700.0 | 2.02× faster |
| squeeze | 1 × 16 × 64 | 241.5 | 119.5 | 2.02× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 8,300.0 | 4,100.0 | 2.02× faster |
| isfinite | 1,024 elements | 421.5 | 208.0 | 2.03× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 238.6 | 117.7 | 2.03× faster |
| fmin.different | 1,024 elements | 487.0 | 239.5 | 2.03× faster |
| Array method: max | 1,024 elements | 486.3 | 239.1 | 2.03× faster |
| integer operator.power | 3 elements, int64 | 262.2 | 128.7 | 2.04× faster |
| left shift | 1,024 elements | 506.3 | 248.2 | 2.04× faster |
| around.decimals | 3 elements | 1,423.0 | 697.5 | 2.04× faster |
| round.decimals | 3 elements | 1,437.5 | 704.5 | 2.04× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,800.0 | 4,800.0 | 2.04× faster |
| signbit | 1,024 elements | 395.5 | 193.5 | 2.04× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 8,200.0 | 4,000.0 | 2.05× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 11,300.0 | 5,500.0 | 2.05× faster |
| Arguments: bincount weights | 512 elements | 1,070.0 | 520.0 | 2.06× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,300.0 | 5,000.0 | 2.06× faster |
| rint | 1,024 elements | 426.5 | 207.0 | 2.06× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 6,800.0 | 3,300.0 | 2.06× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 330.0 | 160.0 | 2.06× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,700.0 | 4,700.0 | 2.06× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 620.0 | 300.0 | 2.07× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,945.0 | 940.0 | 2.07× faster |
| linspace: dtype=float64 | 512 samples | 3,270.0 | 1,580.0 | 2.07× faster |
| copy | 3 elements | 309.5 | 149.5 | 2.07× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,945.0 | 1,420.0 | 2.07× faster |
| integer operator.bitwise or | 3 elements, int64 | 263.0 | 126.8 | 2.07× faster |
| signbit | 3 elements | 250.0 | 120.5 | 2.07× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,250.0 | 3,000.0 | 2.08× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,190.0 | 1,050.0 | 2.09× faster |
| integer operator.multiply | 1,024 elements, int64 | 774.6 | 370.6 | 2.09× faster |
| integer operator.remainder | 3 elements, int64 | 259.4 | 124.1 | 2.09× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,300.0 | 1,100.0 | 2.09× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,300.0 | 1,100.0 | 2.09× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,300.0 | 1,100.0 | 2.09× faster |
| isinf | 3 elements | 256.5 | 122.5 | 2.09× faster |
| integer operator.bitwise and | 3 elements, int64 | 261.2 | 124.7 | 2.09× faster |
| operator.xor | 3 elements | 261.1 | 124.6 | 2.10× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 6,500.0 | 3,100.0 | 2.10× faster |
| isnan | 3 elements | 258.0 | 123.0 | 2.10× faster |
| operator.right shift | 1,024 elements | 537.9 | 255.8 | 2.10× faster |
| shape | 1,024 elements | 165.5 | 78.5 | 2.11× faster |
| shape | 3 elements | 164.5 | 78.0 | 2.11× faster |
| copy | 1,024 elements | 494.5 | 234.0 | 2.11× faster |
| maximum | 3 elements | 253.3 | 119.7 | 2.12× faster |
| Arguments: transpose axes | 8 × 3, float64 | 360.0 | 170.0 | 2.12× faster |
| Arguments: transpose axes | 512 × 3, float64 | 360.0 | 170.0 | 2.12× faster |
| result type | 3 elements | 143.1 | 67.5 | 2.12× faster |
| result type | 1,024 elements | 143.1 | 67.5 | 2.12× faster |
| minimum | 3 elements | 254.0 | 119.8 | 2.12× faster |
| where(condition): 1d | 512 elements | 1,145.0 | 540.0 | 2.12× faster |
| arccos | 3 elements | 238.0 | 112.2 | 2.12× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 850.0 | 400.0 | 2.12× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 850.0 | 400.0 | 2.12× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 850.0 | 400.0 | 2.12× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 850.0 | 400.0 | 2.12× faster |
| sin | 3 elements | 236.8 | 111.4 | 2.13× faster |
| tan | 3 elements | 234.2 | 109.6 | 2.14× faster |
| fmax | 3 elements | 280.5 | 131.0 | 2.14× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 985.0 | 460.0 | 2.14× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 1,400.0 | 2.14× faster |
| tan | 1,024 elements | 3,705.7 | 1,729.3 | 2.14× faster |
| cos | 3 elements | 232.0 | 108.1 | 2.15× faster |
| expm1 | 1,024 elements | 2,951.0 | 1,372.0 | 2.15× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,800.0 | 1,300.0 | 2.15× faster |
| integer operator.not equal | 3 elements, int64 | 264.6 | 122.6 | 2.16× faster |
| integer negative | 1,024 elements, int64 | 406.2 | 188.1 | 2.16× faster |
| integer operator.equal | 3 elements, int64 | 263.5 | 121.7 | 2.17× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 650.0 | 300.0 | 2.17× faster |
| exp | 1,024 elements | 2,284.0 | 1,054.0 | 2.17× faster |
| not equal | 1,024 elements | 580.8 | 267.8 | 2.17× faster |
| bitwise invert | 3 elements | 231.8 | 106.8 | 2.17× faster |
| integer operator.less equal | 3 elements, int64 | 264.4 | 121.8 | 2.17× faster |
| invert | 3 elements | 232.6 | 107.1 | 2.17× faster |
| Arguments: astype dtype | 8 × 3, float64 | 240.0 | 110.0 | 2.18× faster |
| bitwise not | 3 elements | 233.3 | 106.9 | 2.18× faster |
| indices | 32 × 32 | 2,186.0 | 999.0 | 2.19× faster |
| integer operator.less | 3 elements, int64 | 265.8 | 121.3 | 2.19× faster |
| fmin | 3 elements | 286.0 | 130.5 | 2.19× faster |
| operator.left shift | 1,024 elements | 517.8 | 236.2 | 2.19× faster |
| integer absolute | 1,024 elements, int64 | 418.0 | 190.5 | 2.19× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,010.0 | 460.0 | 2.20× faster |
| count nonzero | 3 elements | 216.5 | 98.5 | 2.20× faster |
| integer operator.greater equal | 3 elements, int64 | 267.7 | 121.7 | 2.20× faster |
| integer negative | 3 elements, int64 | 227.7 | 103.5 | 2.20× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 550.0 | 250.0 | 2.20× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 550.0 | 250.0 | 2.20× faster |
| integer operator.greater | 3 elements, int64 | 270.7 | 122.5 | 2.21× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 1,400.0 | 2.21× faster |
| ceil | 1,024 elements | 413.5 | 185.4 | 2.23× faster |
| invert | 1,024 elements | 421.0 | 188.5 | 2.23× faster |
| integer abs | 1,024 elements, int64 | 425.4 | 190.4 | 2.23× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,800.0 | 1,700.0 | 2.24× faster |
| isfinite | 3 elements | 275.0 | 123.0 | 2.24× faster |
| integer absolute | 3 elements, int64 | 229.4 | 102.6 | 2.24× faster |
| integer positive | 1,024 elements, int64 | 412.1 | 184.2 | 2.24× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 1,250.0 | 2.24× faster |
| bitwise not | 1,024 elements | 422.3 | 188.4 | 2.24× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 899.9 | 400.0 | 2.25× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 450.0 | 200.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,700.0 | 1,200.0 | 2.25× faster |
| Arguments: bincount weights | 8 elements | 360.0 | 160.0 | 2.25× faster |
| integer abs | 3 elements, int64 | 231.0 | 102.5 | 2.25× faster |
| bitwise invert | 1,024 elements | 425.2 | 188.6 | 2.25× faster |
| arctan | 1,024 elements | 3,570.5 | 1,583.0 | 2.26× faster |
| integer positive | 3 elements, int64 | 229.3 | 101.5 | 2.26× faster |
| reshape | 1,024 elements | 444.0 | 196.0 | 2.27× faster |
| bincount | 3 elements | 264.0 | 116.5 | 2.27× faster |
| floor | 1,024 elements | 417.5 | 184.2 | 2.27× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,020.0 | 450.0 | 2.27× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,020.0 | 450.0 | 2.27× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 294.0 | 129.5 | 2.27× faster |
| Arguments: interp period | 512 elements | 10,720.0 | 4,710.0 | 2.28× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,600.0 | 700.0 | 2.29× faster |
| sign | 3 elements | 237.1 | 103.7 | 2.29× faster |
| transpose | 1 × 3 | 281.0 | 122.5 | 2.29× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 1,000.0 | 2.30× faster |
| cos | 1,024 elements | 2,833.5 | 1,231.9 | 2.30× faster |
| around.decimals | 1,024 elements | 2,068.5 | 897.5 | 2.30× faster |
| unravel index | 3 elements | 506.0 | 219.0 | 2.31× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 370.0 | 160.0 | 2.31× faster |
| operator.divmod | 1,024 elements | 1,937.6 | 835.3 | 2.32× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 12,300.0 | 5,300.0 | 2.32× faster |
| transpose | 16 × 64 | 284.5 | 122.5 | 2.32× faster |
| Array method: all | 1,024 elements | 1,138.6 | 489.8 | 2.32× faster |
| linspace: retstep=True | 512 samples | 3,070.0 | 1,320.0 | 2.33× faster |
| positive | 3 elements | 231.0 | 99.3 | 2.33× faster |
| integer operator.negative | 1,024 elements, int64 | 421.7 | 180.8 | 2.33× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 700.0 | 300.0 | 2.33× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 700.0 | 300.0 | 2.33× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 700.0 | 300.0 | 2.33× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 700.0 | 300.0 | 2.33× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 700.0 | 300.0 | 2.33× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 700.0 | 300.0 | 2.33× faster |
| less equal | 1,024 elements | 580.3 | 248.4 | 2.34× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 15,200.0 | 6,500.0 | 2.34× faster |
| round.decimals | 1,024 elements | 2,086.0 | 891.0 | 2.34× faster |
| arange | 1,024 elements | 448.8 | 191.5 | 2.34× faster |
| bool | scalar 1,024 | 180.5 | 77.0 | 2.34× faster |
| less | 1,024 elements | 582.3 | 248.3 | 2.35× faster |
| equal | 1,024 elements | 581.1 | 247.1 | 2.35× faster |
| 3D vector absolute value | pre-existing rows | 233.8 | 99.1 | 2.36× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 15,100.0 | 6,400.0 | 2.36× faster |
| prod | 1,024 elements | 2,135.0 | 904.5 | 2.36× faster |
| absolute | 3 elements | 234.6 | 99.3 | 2.36× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,600.0 | 1,100.0 | 2.36× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,600.0 | 6,600.0 | 2.36× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,600.0 | 1,100.0 | 2.36× faster |
| Arguments: tobytes order | 8 × 3, float64 | 260.0 | 110.0 | 2.36× faster |
| greater | 1,024 elements | 584.6 | 247.3 | 2.36× faster |
| greater equal | 1,024 elements | 585.8 | 247.6 | 2.37× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 15,500.0 | 6,550.0 | 2.37× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,400.0 | 6,500.0 | 2.37× faster |
| 2D vector absolute value | pre-existing rows | 234.3 | 98.8 | 2.37× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 11,150.0 | 4,700.0 | 2.37× faster |
| sqrt | 3 elements | 227.2 | 95.7 | 2.37× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,800.0 | 1,600.0 | 2.38× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,900.0 | 800.0 | 2.38× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,900.0 | 800.0 | 2.38× faster |
| integer operator.absolute | 1,024 elements, int64 | 436.0 | 183.5 | 2.38× faster |
| integer operator.positive | 1,024 elements, int64 | 423.7 | 178.2 | 2.38× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 15,000.0 | 6,300.0 | 2.38× faster |
| bool | scalar 3 | 183.0 | 76.5 | 2.39× faster |
| abs | 3 elements | 237.8 | 99.3 | 2.39× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 11,500.0 | 4,800.0 | 2.40× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,100.0 | 6,300.0 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 600.0 | 250.0 | 2.40× faster |
| arccos | 1,024 elements | 4,254.3 | 1,770.5 | 2.40× faster |
| frombuffer.offset | 1,024 elements | 327.0 | 136.0 | 2.40× faster |
| isclose | 1,024 elements | 10,377.0 | 4,310.0 | 2.41× faster |
| frombuffer.offset | 3 elements | 329.0 | 136.5 | 2.41× faster |
| Array method: min | 3 elements | 375.8 | 155.7 | 2.41× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,900.0 | 4,100.0 | 2.41× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,100.0 | 5,000.0 | 2.42× faster |
| linspace: dtype=bool | 512 samples | 3,730.0 | 1,540.0 | 2.42× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,400.0 | 4,700.0 | 2.43× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 14,800.0 | 6,100.0 | 2.43× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,800.0 | 2,800.0 | 2.43× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,200.0 | 4,200.0 | 2.43× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 850.0 | 350.0 | 2.43× faster |
| arange | 3 elements | 259.4 | 106.8 | 2.43× faster |
| where | 1,024 elements | 1,087.1 | 446.2 | 2.44× faster |
| pow | 3 elements | 271.3 | 111.3 | 2.44× faster |
| arcsin | 1,024 elements | 4,210.5 | 1,727.0 | 2.44× faster |
| reshape | 3 elements | 439.0 | 180.0 | 2.44× faster |
| logical not | 3 elements | 232.2 | 95.2 | 2.44× faster |
| power | 3 elements | 271.4 | 111.2 | 2.44× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,270.0 | 930.0 | 2.44× faster |
| integer divmod | 1,024 elements, int64 | 1,910.0 | 781.7 | 2.44× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,200.0 | 900.0 | 2.44× faster |
| Arguments: index range | 512 × 3, float64 | 17,140.0 | 7,005.0 | 2.45× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,700.0 | 1,100.0 | 2.45× faster |
| pow | 1,024 elements | 6,836.1 | 2,784.3 | 2.46× faster |
| ceil | 3 elements | 230.6 | 93.9 | 2.46× faster |
| column stack | 1,024 elements | 2,285.5 | 930.0 | 2.46× faster |
| power | 1,024 elements | 6,843.5 | 2,783.4 | 2.46× faster |
| fmin.different | 3 elements | 257.0 | 104.5 | 2.46× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 9,350.0 | 3,800.0 | 2.46× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,600.0 | 650.0 | 2.46× faster |
| negative | 3 elements | 234.1 | 95.1 | 2.46× faster |
| nonzero | 3 elements | 388.0 | 157.5 | 2.46× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,550.0 | 2,250.0 | 2.47× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,550.0 | 2,250.0 | 2.47× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,350.0 | 4,600.0 | 2.47× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,100.0 | 850.0 | 2.47× faster |
| concatenate | 1,024 elements | 941.5 | 380.5 | 2.47× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,900.0 | 4,000.0 | 2.48× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,450.0 | 2,600.0 | 2.48× faster |
| add | 3 elements | 249.5 | 100.4 | 2.49× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,200.0 | 4,500.0 | 2.49× faster |
| Array method: max | 3 elements | 377.0 | 151.2 | 2.49× faster |
| normalize | 1,024 elements | 1,897.4 | 760.4 | 2.50× faster |
| integer operator.invert | 1,024 elements, int64 | 437.8 | 175.3 | 2.50× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,500.0 | 2,200.0 | 2.50× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,500.0 | 2,600.0 | 2.50× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 400.0 | 2.50× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 200.0 | 2.50× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 200.0 | 2.50× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 200.0 | 2.50× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 500.0 | 200.0 | 2.50× faster |
| in-place floor divide | 3 elements | 500.0 | 200.0 | 2.50× faster |
| in-place bitwise and | 3 elements | 500.0 | 200.0 | 2.50× faster |
| in-place bitwise xor | 3 elements | 500.0 | 200.0 | 2.50× faster |
| in-place left shift | 3 elements | 500.0 | 200.0 | 2.50× faster |
| fliplr | 1,024 elements | 262.0 | 104.5 | 2.51× faster |
| integer operator.negative | 3 elements, int64 | 242.3 | 96.6 | 2.51× faster |
| remainder | 1,024 elements | 7,485.4 | 2,971.7 | 2.52× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 1,900.0 | 750.0 | 2.53× faster |
| floor | 3 elements | 233.0 | 91.9 | 2.54× faster |
| diagonal | 1 × 3 | 455.5 | 179.5 | 2.54× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,900.0 | 3,900.0 | 2.54× faster |
| mod | 1,024 elements | 7,504.9 | 2,951.5 | 2.54× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,600.0 | 2,200.0 | 2.55× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,200.0 | 4,400.0 | 2.55× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 900.0 | 2.56× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 900.0 | 2.56× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 900.0 | 2.56× faster |
| integer operator.absolute | 3 elements, int64 | 243.7 | 95.3 | 2.56× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,400.0 | 2,500.0 | 2.56× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,900.0 | 2,300.0 | 2.57× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,900.0 | 2,300.0 | 2.57× faster |
| linspace: dtype=int64 | 512 samples | 4,085.0 | 1,590.0 | 2.57× faster |
| ones like | 1,024 elements | 1,146.0 | 446.0 | 2.57× faster |
| atleast 1d | 1,024 elements | 227.5 | 88.5 | 2.57× faster |
| integer operator.invert | 3 elements, int64 | 247.1 | 96.1 | 2.57× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 900.0 | 350.0 | 2.57× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 350.0 | 2.57× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 900.0 | 350.0 | 2.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 900.0 | 350.0 | 2.57× faster |
| fliplr | 3 elements | 270.0 | 105.0 | 2.57× faster |
| atleast 1d | 3 elements | 228.0 | 88.5 | 2.58× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,530.0 | 980.0 | 2.58× faster |
| integer pow | 1,024 elements, int64 | 1,300.5 | 503.3 | 2.58× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 9,100.0 | 3,500.0 | 2.60× faster |
| 2D vector unary plus | pre-existing rows | 240.5 | 92.3 | 2.61× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,000.0 | 2,300.0 | 2.61× faster |
| integer power | 1,024 elements, int64 | 1,305.7 | 499.4 | 2.61× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,800.0 | 2,600.0 | 2.62× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,400.0 | 1,300.0 | 2.62× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,800.0 | 2,600.0 | 2.62× faster |
| Arguments: reshape copy | 512 × 3, float64 | 970.0 | 370.0 | 2.62× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,100.0 | 800.0 | 2.62× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 799.9 | 2.63× faster |
| integer operator.positive | 3 elements, int64 | 242.6 | 92.4 | 2.63× faster |
| where(condition): 2d | 512 × 2 | 4,285.0 | 1,630.0 | 2.63× faster |
| int64 | scalar 3 | 196.0 | 74.5 | 2.63× faster |
| divmod | 3 elements | 567.9 | 215.0 | 2.64× faster |
| 3D vector unary plus | pre-existing rows | 243.1 | 92.0 | 2.64× faster |
| 2D vector addition | indexed row, tuple as right operand | 508.0 | 192.2 | 2.64× faster |
| int64 | scalar 1,024 | 198.5 | 75.0 | 2.65× faster |
| intp | scalar 1,024 | 198.5 | 75.0 | 2.65× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,060.0 | 400.0 | 2.65× faster |
| integer floor divide | 1,024 elements, int64 | 1,402.1 | 529.0 | 2.65× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,100.0 | 2,300.0 | 2.65× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,100.0 | 2,300.0 | 2.65× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,450.0 | 1,300.0 | 2.65× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,900.0 | 2,600.0 | 2.65× faster |
| atleast 2d | 1,024 elements | 394.0 | 148.0 | 2.66× faster |
| variable-count repeat | 8 elements, float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| variable-count repeat | 8 elements, int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 800.0 | 300.0 | 2.67× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,000.0 | 2,250.0 | 2.67× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 800.0 | 300.0 | 2.67× faster |
| in-place power | 1,024 elements | 800.0 | 300.0 | 2.67× faster |
| Array method: prod | 3 elements | 432.5 | 162.0 | 2.67× faster |
| squeeze | 1 × 3 | 248.5 | 93.0 | 2.67× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 14,700.0 | 5,500.0 | 2.67× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,950.0 | 2,600.0 | 2.67× faster |
| operator.floordiv | 1,024 elements | 1,414.3 | 528.5 | 2.68× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 15,000.0 | 5,600.0 | 2.68× faster |
| integer operator.power | 1,024 elements, int64 | 1,313.1 | 489.7 | 2.68× faster |
| unravel index | 1,024 elements | 1,870.5 | 696.5 | 2.69× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 514.8 | 191.6 | 2.69× faster |
| subtract | 3 elements | 258.1 | 96.0 | 2.69× faster |
| Array method: sum | 1,024 elements | 564.2 | 209.6 | 2.69× faster |
| array equal | 3 elements | 879.0 | 326.5 | 2.69× faster |
| Arguments: tobytes order | 512 × 3, float64 | 970.0 | 360.0 | 2.69× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,200.0 | 2,300.0 | 2.70× faster |
| sinh | 1,024 elements | 4,918.5 | 1,822.5 | 2.70× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,300.0 | 850.0 | 2.71× faster |
| multiply | 3 elements | 259.3 | 95.8 | 2.71× faster |
| variable-count repeat | 512 elements, float64, reversed | 11,100.0 | 4,100.0 | 2.71× faster |
| atleast 2d | 3 elements | 399.5 | 147.5 | 2.71× faster |
| integer remainder | 1,024 elements, int64 | 1,395.6 | 515.2 | 2.71× faster |
| array equiv | 3 elements | 1,062.5 | 391.5 | 2.71× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| diag | 32 elements | 964.0 | 354.5 | 2.72× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,450.0 | 900.0 | 2.72× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 515.7 | 189.4 | 2.72× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,800.0 | 5,800.0 | 2.72× faster |
| diagonal | 32 × 32 | 489.5 | 179.5 | 2.73× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,300.0 | 2,300.0 | 2.74× faster |
| variable-count repeat | 512 elements, int64, reversed | 11,100.0 | 4,050.0 | 2.74× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 513.9 | 187.4 | 2.74× faster |
| allclose | 1,024 elements | 11,583.5 | 4,223.5 | 2.74× faster |
| 2D vector addition | indexed row, tuple as left operand | 509.6 | 185.8 | 2.74× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 510.4 | 185.9 | 2.75× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 9,200.0 | 3,350.0 | 2.75× faster |
| 3D vector negation | pre-existing rows | 243.6 | 88.7 | 2.75× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,200.0 | 800.0 | 2.75× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,400.0 | 5,600.0 | 2.75× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,100.0 | 400.0 | 2.75× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 935.0 | 340.0 | 2.75× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 9,100.0 | 3,300.0 | 2.76× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 15,450.0 | 5,600.0 | 2.76× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,900.0 | 2,500.0 | 2.76× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 503.5 | 182.4 | 2.76× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 533.6 | 193.1 | 2.76× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 15,200.0 | 5,500.0 | 2.76× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,700.0 | 1,700.0 | 2.76× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,700.0 | 1,700.0 | 2.76× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 529.8 | 191.5 | 2.77× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,500.0 | 5,600.0 | 2.77× faster |
| intp | scalar 3 | 208.0 | 75.0 | 2.77× faster |
| 3D vector addition | indexed row, tuple as right operand | 536.7 | 193.5 | 2.77× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 504.0 | 181.5 | 2.78× faster |
| integer mod | 1,024 elements, int64 | 1,404.2 | 505.6 | 2.78× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,500.0 | 900.0 | 2.78× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,700.0 | 2,050.0 | 2.78× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 15,300.0 | 5,500.0 | 2.78× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,300.0 | 5,500.0 | 2.78× faster |
| matmul | 1,024 elements | 907.1 | 325.8 | 2.78× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,950.0 | 700.0 | 2.79× faster |
| Array method: any | 3 elements | 742.5 | 266.5 | 2.79× faster |
| 2D vector negation | pre-existing rows | 243.4 | 87.2 | 2.79× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,600.0 | 2,000.0 | 2.80× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,000.0 | 2,500.0 | 2.80× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 15,700.0 | 5,600.0 | 2.80× faster |
| sort | 3 elements, non-monotonic | 572.0 | 204.0 | 2.80× faster |
| linspace: endpoint=False | 512 samples | 2,870.0 | 1,020.0 | 2.81× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,700.0 | 3,800.0 | 2.82× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 1,100.0 | 2.82× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,100.0 | 1,100.0 | 2.82× faster |
| Arguments: index range | 8 × 3, float64 | 1,240.0 | 440.0 | 2.82× faster |
| flip | 1,024 elements | 351.0 | 124.5 | 2.82× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,400.0 | 850.0 | 2.82× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,400.0 | 850.0 | 2.82× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,600.0 | 3,750.0 | 2.83× faster |
| sign | 1,024 elements | 958.6 | 338.6 | 2.83× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 850.0 | 300.0 | 2.83× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,411.0 | 497.5 | 2.84× faster |
| flip | 3 elements | 353.5 | 124.5 | 2.84× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 538.3 | 189.5 | 2.84× faster |
| column stack | 3 elements | 1,253.0 | 440.5 | 2.84× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,305.0 | 1,160.0 | 2.85× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,340.0 | 820.0 | 2.85× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,000.0 | 350.0 | 2.86× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 538.5 | 188.3 | 2.86× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 14,300.0 | 5,000.0 | 2.86× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 259.0 | 90.5 | 2.86× faster |
| Array method: astype | 1,024 elements | 618.0 | 215.8 | 2.86× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,600.0 | 2,300.0 | 2.87× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,600.0 | 2,300.0 | 2.87× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,600.0 | 2,300.0 | 2.87× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 8,900.0 | 3,100.0 | 2.87× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 8,900.0 | 3,100.0 | 2.87× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 526.5 | 183.3 | 2.87× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,450.0 | 1,200.0 | 2.88× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,300.0 | 800.0 | 2.88× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,750.0 | 2,000.0 | 2.88× faster |
| Arguments: reshape copy | 8 × 3, float64 | 690.0 | 240.0 | 2.88× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 920.0 | 320.0 | 2.88× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 533.0 | 185.3 | 2.88× faster |
| diag | 3 elements | 745.5 | 259.0 | 2.88× faster |
| 3D vector addition | indexed row, tuple as left operand | 537.8 | 186.8 | 2.88× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,220.0 | 770.0 | 2.88× faster |
| random.rand | 3 elements | 383.5 | 133.0 | 2.88× faster |
| log2 | 1,024 elements | 3,108.0 | 1,077.0 | 2.89× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,600.0 | 900.0 | 2.89× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,650.0 | 2,300.0 | 2.89× faster |
| log | 1,024 elements | 3,120.0 | 1,077.0 | 2.90× faster |
| array equiv | 1,024 elements | 1,465.5 | 502.5 | 2.92× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 14,000.0 | 4,800.0 | 2.92× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,290.0 | 785.0 | 2.92× faster |
| eye | 32 × 32 | 1,036.0 | 355.0 | 2.92× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,850.0 | 2,000.0 | 2.92× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,050.0 | 700.0 | 2.93× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,600.0 | 4,300.0 | 2.93× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,230.0 | 760.0 | 2.93× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,350.0 | 800.0 | 2.94× faster |
| linalg.norm | 1,024 elements | 1,208.2 | 411.2 | 2.94× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,000.0 | 1,700.0 | 2.94× faster |
| clip | 1,024 elements | 1,913.5 | 650.3 | 2.94× faster |
| sort | 1,024 elements, non-monotonic, repeated | 11,493.5 | 3,903.5 | 2.94× faster |
| Arguments: var correction | 512 × 3, float64 | 13,250.0 | 4,500.0 | 2.94× faster |
| Arguments: var dtype | 512 × 3, float64 | 13,250.0 | 4,490.0 | 2.95× faster |
| vstack | 1,024 elements | 1,932.0 | 654.0 | 2.95× faster |
| logical or | 1,024 elements | 1,000.7 | 338.7 | 2.95× faster |
| Arguments: var ddof | 512 × 3, float64 | 13,330.0 | 4,510.0 | 2.96× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,540.0 | 520.0 | 2.96× faster |
| log1p | 1,024 elements | 4,848.0 | 1,636.0 | 2.96× faster |
| array equal | 1,024 elements | 1,299.5 | 438.0 | 2.97× faster |
| outer | 1,024 elements | 7,292.5 | 2,455.5 | 2.97× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,050.0 | 1,700.0 | 2.97× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,500.0 | 4,200.0 | 2.98× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,800.0 | 4,300.0 | 2.98× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,800.0 | 4,300.0 | 2.98× faster |
| 3D vector addition | pre-existing rows | 262.6 | 88.1 | 2.98× faster |
| variable-count repeat | 8 elements, float64, reversed | 900.0 | 300.0 | 3.00× faster |
| variable-count repeat | 8 elements, int64, reversed | 900.0 | 300.0 | 3.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 600.0 | 200.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 500.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,400.0 | 800.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 500.0 | 3.00× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,900.0 | 4,300.0 | 3.00× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,000.0 | 2,000.0 | 3.00× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 900.0 | 300.0 | 3.00× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 900.0 | 300.0 | 3.00× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,830.0 | 610.0 | 3.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,400.0 | 800.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 900.0 | 300.0 | 3.00× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 300.0 | 100.0 | 3.00× faster |
| in-place power | 3 elements | 300.0 | 100.0 | 3.00× faster |
| Arguments: index tuple | 8 × 3, float64 | 930.0 | 310.0 | 3.00× faster |
| Arguments: index tuple | 512 × 3, float64 | 930.0 | 310.0 | 3.00× faster |
| 2D vector addition | pre-existing rows | 261.9 | 87.0 | 3.01× faster |
| eye | 2 × 2 | 753.0 | 250.0 | 3.01× faster |
| trace | 32 × 32 | 723.0 | 240.0 | 3.01× faster |
| squared distance | 1,024 elements | 1,365.6 | 452.9 | 3.02× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,840.0 | 610.0 | 3.02× faster |
| random.rand | 1,024 elements | 3,830.0 | 1,269.5 | 3.02× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,510.0 | 500.0 | 3.02× faster |
| arctan2 | 1,024 elements | 8,668.5 | 2,869.7 | 3.02× faster |
| 2D vector addition | existing row, tuple as right operand | 428.0 | 141.1 | 3.03× faster |
| vstack | 3 elements | 1,344.0 | 443.0 | 3.03× faster |
| matmul | 3 elements | 475.2 | 156.5 | 3.04× faster |
| logical xor | 1,024 elements | 910.7 | 299.7 | 3.04× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,650.0 | 1,200.0 | 3.04× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,350.0 | 1,100.0 | 3.05× faster |
| 3D vector subtraction | pre-existing rows | 261.5 | 85.8 | 3.05× faster |
| 2D vector subtraction | existing row, tuple as right operand | 428.5 | 140.1 | 3.06× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,450.0 | 800.0 | 3.06× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 420.9 | 137.4 | 3.06× faster |
| 2D vector addition | existing row, tuple as left operand | 415.7 | 135.5 | 3.07× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,310.0 | 750.0 | 3.08× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 417.5 | 135.3 | 3.09× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D vector subtraction | existing row, tuple as left operand | 430.0 | 138.2 | 3.11× faster |
| 3D vector subtraction | existing row, tuple as right operand | 442.7 | 142.1 | 3.12× faster |
| 2D vector subtraction | pre-existing rows | 263.1 | 84.4 | 3.12× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 13,100.0 | 4,200.0 | 3.12× faster |
| 3D vector component-wise multiplication | pre-existing rows | 261.9 | 83.9 | 3.12× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,250.0 | 400.0 | 3.12× faster |
| 3D vector addition | existing row, tuple as right operand | 445.8 | 142.4 | 3.13× faster |
| 3D vector subtraction | existing row, tuple as left operand | 442.1 | 140.7 | 3.14× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 700.0 | 3.14× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 700.0 | 3.14× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 12,900.0 | 4,100.0 | 3.15× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 12,900.0 | 4,100.0 | 3.15× faster |
| integer divide | 3 elements, int64 | 521.7 | 165.7 | 3.15× faster |
| Arguments: searchsorted right | 8 elements | 630.0 | 200.0 | 3.15× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,000.0 | 1,900.0 | 3.16× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,200.0 | 695.0 | 3.17× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 950.0 | 300.0 | 3.17× faster |
| 2D vector component-wise multiplication | pre-existing rows | 261.4 | 82.5 | 3.17× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 420.6 | 132.5 | 3.17× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 12,700.0 | 4,000.0 | 3.17× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 5,400.0 | 1,700.0 | 3.18× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,700.0 | 850.0 | 3.18× faster |
| random.uniform | 1,024 elements | 4,656.0 | 1,465.0 | 3.18× faster |
| Arguments: take clip | 8 × 3, float64 | 700.0 | 220.0 | 3.18× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,900.0 | 4,050.0 | 3.19× faster |
| Arguments: std dtype | 512 × 3, float64 | 13,780.0 | 4,320.0 | 3.19× faster |
| Arguments: unique equal nan | 512 elements | 7,690.0 | 2,410.0 | 3.19× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 444.6 | 139.1 | 3.20× faster |
| 3D vector addition | existing row, tuple as left operand | 439.1 | 137.3 | 3.20× faster |
| Arguments: fromiter count | 512 Python integers | 7,020.0 | 2,195.0 | 3.20× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 800.0 | 250.0 | 3.20× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 800.0 | 250.0 | 3.20× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 800.0 | 250.0 | 3.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 800.0 | 250.0 | 3.20× faster |
| take | 3 elements | 592.0 | 185.0 | 3.20× faster |
| operator.matmul | 1,024 elements | 917.0 | 286.0 | 3.21× faster |
| Arguments: std correction | 512 × 3, float64 | 13,910.0 | 4,330.0 | 3.21× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 12,850.0 | 4,000.0 | 3.21× faster |
| integer true divide | 3 elements, int64 | 532.4 | 165.7 | 3.21× faster |
| Arguments: std ddof | 512 × 3, float64 | 13,885.0 | 4,320.0 | 3.21× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 13,200.0 | 4,100.0 | 3.22× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 900.0 | 3.22× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,900.0 | 900.0 | 3.22× faster |
| diff | 1,024 elements | 1,512.5 | 468.0 | 3.23× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 5,500.0 | 1,700.0 | 3.24× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,500.0 | 1,700.0 | 3.24× faster |
| count nonzero | 1,024 elements | 577.5 | 178.5 | 3.24× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 12,650.0 | 3,900.0 | 3.24× faster |
| determinant | 32 × 32 | 6,341.1 | 1,952.8 | 3.25× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 650.0 | 200.0 | 3.25× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,600.0 | 800.0 | 3.25× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 650.0 | 200.0 | 3.25× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 20,200.0 | 6,200.0 | 3.26× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,410.0 | 1,350.0 | 3.27× faster |
| diff | 3 elements | 1,277.5 | 391.0 | 3.27× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,600.0 | 1,100.0 | 3.27× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,600.0 | 1,100.0 | 3.27× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 422.2 | 128.9 | 3.28× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 449.3 | 137.1 | 3.28× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,070.0 | 2,155.0 | 3.28× faster |
| trace | 1 × 3 | 710.5 | 216.0 | 3.29× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,600.0 | 1,700.0 | 3.29× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,600.0 | 1,700.0 | 3.29× faster |
| repeat | 1,024 elements | 1,714.0 | 519.0 | 3.30× faster |
| linalg.det | 32 × 32 | 6,355.1 | 1,922.4 | 3.31× faster |
| fromiter | 1,024 elements | 13,595.5 | 4,112.0 | 3.31× faster |
| empty like | 1,024 elements | 410.5 | 124.0 | 3.31× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 445.4 | 134.1 | 3.32× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 13,300.0 | 4,000.0 | 3.33× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,000.0 | 1,200.0 | 3.33× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 20,000.0 | 6,000.0 | 3.33× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,000.0 | 1,200.0 | 3.33× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,000.0 | 300.0 | 3.33× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 12,700.0 | 3,800.0 | 3.34× faster |
| cumprod | 1,024 elements | 4,275.8 | 1,273.9 | 3.36× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 1,750.0 | 520.0 | 3.37× faster |
| ravel multi index | 3 elements | 609.5 | 181.0 | 3.37× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,700.0 | 800.0 | 3.38× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,700.0 | 800.0 | 3.38× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,400.0 | 1,600.0 | 3.38× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,700.0 | 800.0 | 3.38× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,700.0 | 800.0 | 3.38× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 650.0 | 3.38× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 441.7 | 130.4 | 3.39× faster |
| in-place mod | 1,024 elements | 1,700.0 | 500.0 | 3.40× faster |
| dot | 1,024 elements | 815.4 | 239.7 | 3.40× faster |
| inner | 1,024 elements | 950.0 | 278.5 | 3.41× faster |
| integer operator.matmul | 3 elements, int64 | 463.5 | 135.7 | 3.42× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 13,000.0 | 3,800.0 | 3.42× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 448.5 | 131.1 | 3.42× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,400.0 | 700.0 | 3.43× faster |
| Arguments: take wrap | 8 × 3, float64 | 720.0 | 210.0 | 3.43× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 1,750.0 | 510.0 | 3.43× faster |
| Array protocol: iter | 3 int64 elements | 387.0 | 112.6 | 3.44× faster |
| positive | 1,024 elements | 632.7 | 184.0 | 3.44× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,960.0 | 570.0 | 3.44× faster |
| rollaxis | 16 × 64 | 509.5 | 148.0 | 3.44× faster |
| stack | 1,024 elements | 1,885.6 | 547.6 | 3.44× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 900.0 | 3.44× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 900.0 | 3.44× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,100.0 | 900.0 | 3.44× faster |
| vecdot | 3 elements | 444.5 | 128.0 | 3.47× faster |
| rollaxis | 1 × 3 | 514.0 | 148.0 | 3.47× faster |
| broadcast arrays | 1,024 elements | 818.5 | 234.5 | 3.49× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 800.0 | 3.50× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,800.0 | 800.0 | 3.50× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,800.0 | 800.0 | 3.50× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,800.0 | 800.0 | 3.50× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,800.0 | 800.0 | 3.50× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,400.0 | 400.0 | 3.50× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,400.0 | 400.0 | 3.50× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 700.0 | 200.0 | 3.50× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 700.0 | 200.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 700.0 | 200.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 700.0 | 200.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 700.0 | 200.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 700.0 | 200.0 | 3.50× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 700.0 | 200.0 | 3.50× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 700.0 | 200.0 | 3.50× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 700.0 | 200.0 | 3.50× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 700.0 | 200.0 | 3.50× faster |
| in-place bitwise or | 1,024 elements | 700.0 | 200.0 | 3.50× faster |
| in-place bitwise xor | 1,024 elements | 700.0 | 200.0 | 3.50× faster |
| in-place left shift | 1,024 elements | 700.0 | 200.0 | 3.50× faster |
| sin | 1,024 elements | 4,099.1 | 1,165.4 | 3.52× faster |
| flatnonzero | 3 elements | 753.0 | 214.0 | 3.52× faster |
| broadcast arrays | 3 elements | 820.0 | 233.0 | 3.52× faster |
| all | 1,024 elements | 1,563.2 | 443.5 | 3.52× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,230.0 | 1,200.0 | 3.52× faster |
| moveaxis | 16 × 64 | 1,687.5 | 478.5 | 3.53× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| isneginf | 1,024 elements | 1,264.0 | 355.5 | 3.56× faster |
| moveaxis | 1 × 3 | 1,688.0 | 474.0 | 3.56× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,850.0 | 800.0 | 3.56× faster |
| identity | 32 × 32 | 1,370.5 | 384.0 | 3.57× faster |
| Array protocol: iter | 1,024 int64 elements | 19,298.0 | 5,392.5 | 3.58× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,345.3 | 374.9 | 3.59× faster |
| Array protocol: reversed | 1,024 int64 elements | 19,632.0 | 5,467.9 | 3.59× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 899.9 | 250.0 | 3.60× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 3,600.0 | 1,000.0 | 3.60× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 1,000.0 | 3.60× faster |
| Arguments: astype dtype | 512 × 3, float64 | 900.0 | 250.0 | 3.60× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 10,500.0 | 2,900.0 | 3.62× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,900.0 | 800.0 | 3.62× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,450.0 | 400.0 | 3.62× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,450.0 | 400.0 | 3.62× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,560.0 | 980.0 | 3.63× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,000.0 | 1,100.0 | 3.64× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 800.0 | 220.0 | 3.64× faster |
| Arguments: full like shape | 8 × 3, float64 | 800.0 | 220.0 | 3.64× faster |
| distance | 1,024 elements | 1,803.9 | 492.4 | 3.66× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,300.0 | 900.0 | 3.67× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,200.0 | 600.0 | 3.67× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,100.0 | 300.0 | 3.67× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,100.0 | 300.0 | 3.67× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 600.0 | 3.67× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 600.0 | 3.67× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 600.0 | 3.67× faster |
| in-place right shift | 3 elements | 550.0 | 150.0 | 3.67× faster |
| arcsinh | 1,024 elements | 6,708.5 | 1,829.5 | 3.67× faster |
| ix  | 1,024 elements | 1,473.8 | 401.3 | 3.67× faster |
| cross | 1,024 × 3 | 16,361.0 | 4,446.5 | 3.68× faster |
| squared length | 1,024 elements | 850.2 | 230.2 | 3.69× faster |
| full like | 3 elements | 618.5 | 167.0 | 3.70× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,150.0 | 850.0 | 3.71× faster |
| argmax | 1,024 elements | 1,189.0 | 320.5 | 3.71× faster |
| unique with inverse indices | 512 elements, int64, reversed | 10,400.0 | 2,800.0 | 3.71× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 2,600.0 | 700.0 | 3.71× faster |
| where | 3 elements | 475.3 | 127.6 | 3.72× faster |
| Arguments: ones like shape | 8 × 3, float64 | 820.0 | 220.0 | 3.73× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 750.0 | 200.0 | 3.75× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,000.0 | 800.0 | 3.75× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 3,000.0 | 800.0 | 3.75× faster |
| in-place bitwise and | 1,024 elements | 750.0 | 200.0 | 3.75× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 850.0 | 3.76× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,280.0 | 340.0 | 3.76× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 4,900.0 | 1,300.0 | 3.77× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 4,900.0 | 1,300.0 | 3.77× faster |
| meshgrid | two 32-element vectors | 7,016.0 | 1,855.5 | 3.78× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,535.0 | 1,460.0 | 3.79× faster |
| full | 3 elements | 486.0 | 128.0 | 3.80× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,200.0 | 1,100.0 | 3.82× faster |
| integer operator.true divide | 3 elements, int64 | 553.2 | 144.8 | 3.82× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 880.0 | 230.0 | 3.83× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 880.0 | 230.0 | 3.83× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,300.0 | 600.0 | 3.83× faster |
| stack | 3 elements | 1,338.4 | 348.9 | 3.84× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,690.0 | 1,220.0 | 3.84× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,810.0 | 470.0 | 3.85× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 2,700.0 | 700.0 | 3.86× faster |
| Arguments: take clip | 512 × 3, float64 | 3,700.0 | 955.0 | 3.87× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,550.0 | 400.0 | 3.88× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| ix  | 3 elements | 1,490.0 | 383.8 | 3.88× faster |
| identity | 2 × 2 | 1,071.5 | 276.0 | 3.88× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,500.0 | 900.0 | 3.89× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,500.0 | 900.0 | 3.89× faster |
| interp.unordered | 3 elements | 641.5 | 164.5 | 3.90× faster |
| broadcast shapes | 1,024 elements | 817.5 | 209.5 | 3.90× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,350.0 | 600.0 | 3.92× faster |
| interp.unordered | 1,024 elements | 42,144.0 | 10,727.5 | 3.93× faster |
| around | 1,024 elements | 858.0 | 218.0 | 3.94× faster |
| ptp | 1,024 elements | 1,539.5 | 390.5 | 3.94× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,090.0 | 530.0 | 3.94× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,170.0 | 550.0 | 3.95× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 799.9 | 200.0 | 4.00× faster |
| in-place right shift | 1,024 elements | 799.9 | 200.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,400.0 | 600.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,400.0 | 350.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 800.0 | 200.0 | 4.00× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,600.0 | 400.0 | 4.00× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,400.0 | 600.0 | 4.00× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,000.0 | 250.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 800.0 | 200.0 | 4.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 800.0 | 200.0 | 4.00× faster |
| unique: return index | 512 elements | 13,105.0 | 3,270.0 | 4.01× faster |
| Array protocol: repr | 1,024 int64 elements | 15,687.0 | 3,913.5 | 4.01× faster |
| rad2deg | 1,024 elements | 1,200.4 | 299.2 | 4.01× faster |
| broadcast shapes | 3 elements | 841.5 | 209.5 | 4.02× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,650.0 | 410.0 | 4.02× faster |
| degrees | 1,024 elements | 1,208.6 | 299.4 | 4.04× faster |
| operator.matmul | 3 elements | 470.5 | 116.5 | 4.04× faster |
| Array method: all | 3 elements | 641.8 | 158.9 | 4.04× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,250.0 | 800.0 | 4.06× faster |
| Array method: sum | 3 elements | 372.3 | 91.3 | 4.08× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,760.0 | 430.0 | 4.09× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,465.0 | 1,330.0 | 4.11× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,770.0 | 430.0 | 4.12× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,650.0 | 400.0 | 4.12× faster |
| repeat | 3 elements | 578.0 | 140.0 | 4.13× faster |
| interp | 3 elements | 640.5 | 155.0 | 4.13× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,090.0 | 505.0 | 4.14× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,450.0 | 350.0 | 4.14× faster |
| searchsorted | 3 elements | 622.0 | 150.0 | 4.15× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,530.0 | 1,330.0 | 4.16× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,500.0 | 600.0 | 4.17× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,500.0 | 600.0 | 4.17× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 13,800.0 | 3,300.0 | 4.18× faster |
| vecdot | 1,024 elements | 889.5 | 212.5 | 4.19× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,350.0 | 800.0 | 4.19× faster |
| cumsum | 1,024 elements | 4,242.0 | 1,011.5 | 4.19× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 500.0 | 4.20× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,345.0 | 320.0 | 4.20× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,950.0 | 700.0 | 4.21× faster |
| hypot | 1,024 elements | 3,041.9 | 721.6 | 4.22× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,800.0 | 900.0 | 4.22× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 400.0 | 4.25× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 350.0 | 4.29× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,150.0 | 500.0 | 4.30× faster |
| Array method: mean | 1,024 elements | 1,563.5 | 363.5 | 4.30× faster |
| integer true divide | 1,024 elements, int64 | 1,684.7 | 391.2 | 4.31× faster |
| integer divide | 1,024 elements, int64 | 1,687.5 | 390.5 | 4.32× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,600.0 | 600.0 | 4.33× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,300.0 | 300.0 | 4.33× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,300.0 | 300.0 | 4.33× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,300.0 | 300.0 | 4.33× faster |
| Array protocol: contains | 1,024 int64 elements | 1,127.8 | 260.1 | 4.34× faster |
| round | 1,024 elements | 812.1 | 186.6 | 4.35× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,700.0 | 850.0 | 4.35× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 13,500.0 | 3,100.0 | 4.35× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,400.0 | 550.0 | 4.36× faster |
| log10 | 1,024 elements | 4,710.0 | 1,078.5 | 4.37× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,500.0 | 800.0 | 4.38× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,500.0 | 800.0 | 4.38× faster |
| broadcast to | 3 elements | 1,474.0 | 336.0 | 4.39× faster |
| expand dims | 1,024 elements | 1,026.5 | 233.5 | 4.40× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,200.0 | 500.0 | 4.40× faster |
| broadcast to | 1,024 elements | 1,472.5 | 334.5 | 4.40× faster |
| expand dims | 3 elements | 1,026.5 | 233.0 | 4.41× faster |
| isposinf | 1,024 elements | 1,551.5 | 352.0 | 4.41× faster |
| argmax | 3 elements | 661.5 | 149.5 | 4.42× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D vector cross product | pre-existing rows | 313.6 | 70.7 | 4.44× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,600.0 | 800.0 | 4.50× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,600.0 | 800.0 | 4.50× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 2,700.0 | 600.0 | 4.50× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 900.0 | 200.0 | 4.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 800.0 | 4.50× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 800.0 | 4.50× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 31,515.0 | 6,970.0 | 4.52× faster |
| nansum | 1,024 elements, finite/NaN | 4,379.5 | 959.5 | 4.56× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 350.0 | 4.57× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 350.0 | 4.57× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,600.0 | 350.0 | 4.57× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,701.5 | 368.4 | 4.62× faster |
| Array method: any | 1,024 elements | 1,227.0 | 265.5 | 4.62× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 32,085.0 | 6,935.0 | 4.63× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,710.0 | 800.0 | 4.64× faster |
| argmin | 3 elements | 666.5 | 143.5 | 4.64× faster |
| hstack | 1,024 elements | 1,536.3 | 329.8 | 4.66× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,400.0 | 300.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,400.0 | 300.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,400.0 | 300.0 | 4.67× faster |
| ravel multi index | 1,024 elements | 3,642.5 | 780.0 | 4.67× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,520.0 | 325.0 | 4.68× faster |
| take | 1,024 elements | 2,425.5 | 518.0 | 4.68× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 27,940.0 | 5,950.0 | 4.70× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,340.0 | 710.0 | 4.70× faster |
| around | 3 elements | 668.0 | 142.0 | 4.70× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,600.0 | 550.0 | 4.73× faster |
| inner | 3 elements | 516.0 | 109.0 | 4.73× faster |
| fabs | 1,024 elements | 1,531.0 | 322.0 | 4.75× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,340.0 | 700.0 | 4.77× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,440.0 | 300.0 | 4.80× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,915.0 | 605.0 | 4.82× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,450.0 | 300.0 | 4.83× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,450.0 | 300.0 | 4.83× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,450.0 | 300.0 | 4.83× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,450.0 | 300.0 | 4.83× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,450.0 | 300.0 | 4.83× faster |
| sum | 1,024 elements | 1,082.3 | 222.5 | 4.86× faster |
| array split | 1,024 elements | 3,854.5 | 791.5 | 4.87× faster |
| meshgrid | two 3-element vectors | 6,346.0 | 1,300.0 | 4.88× faster |
| amin | 1,024 elements | 965.5 | 196.5 | 4.91× faster |
| split | 1,024 elements | 4,254.5 | 865.5 | 4.92× faster |
| array split | 3 elements | 3,232.0 | 656.5 | 4.92× faster |
| amax | 1,024 elements | 966.3 | 196.2 | 4.93× faster |
| split | 3 elements | 3,640.5 | 739.0 | 4.93× faster |
| argsort | 3 elements, non-monotonic | 773.5 | 155.5 | 4.97× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,500.0 | 500.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| zeros like: dtype=bool | 8 elements | 750.0 | 150.0 | 5.00× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,000.0 | 200.0 | 5.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,000.0 | 200.0 | 5.00× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,000.0 | 200.0 | 5.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,000.0 | 200.0 | 5.00× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,500.0 | 1,100.0 | 5.00× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,500.0 | 1,100.0 | 5.00× faster |
| in-place bitwise or | 3 elements | 500.0 | 100.0 | 5.00× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 25,225.0 | 5,030.0 | 5.01× faster |
| Arguments: take wrap | 512 × 3, float64 | 4,720.0 | 940.0 | 5.02× faster |
| zeros like | 1,024 elements | 871.7 | 173.2 | 5.03× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,380.0 | 470.0 | 5.06× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,710.0 | 335.0 | 5.10× faster |
| nonzero | 1,024 elements | 2,956.0 | 579.0 | 5.11× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,550.0 | 300.0 | 5.17× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,550.0 | 300.0 | 5.17× faster |
| zeros like: dtype=int | 512 elements | 880.0 | 170.0 | 5.18× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,150.0 | 800.0 | 5.19× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,500.0 | 1,060.0 | 5.19× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,200.0 | 1,000.0 | 5.20× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,200.0 | 999.9 | 5.20× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,930.0 | 370.0 | 5.22× faster |
| zeros like: dtype=float | 512 elements | 890.0 | 170.0 | 5.24× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,200.0 | 800.0 | 5.25× faster |
| flatnonzero | 1,024 elements | 3,364.0 | 639.0 | 5.26× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,700.0 | 700.0 | 5.29× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,700.0 | 700.0 | 5.29× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 26,700.0 | 5,050.0 | 5.29× faster |
| array | 1,024 elements | 21,040.0 | 3,972.4 | 5.30× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,300.0 | 1,000.0 | 5.30× faster |
| Array method: mean | 3 elements | 1,316.0 | 247.5 | 5.32× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,600.0 | 300.0 | 5.33× faster |
| zeros like: dtype=int | 8 elements | 750.0 | 140.0 | 5.36× faster |
| dot | 3 elements | 385.8 | 71.7 | 5.38× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,910.0 | 540.0 | 5.39× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 27,135.0 | 5,000.0 | 5.43× faster |
| 3D vector dot product | pre-existing rows | 388.2 | 71.5 | 5.43× faster |
| interp | 1,024 elements | 4,800.5 | 881.0 | 5.45× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 6,000.0 | 1,100.0 | 5.45× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,200.0 | 400.0 | 5.50× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,200.0 | 400.0 | 5.50× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 600.0 | 5.50× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,100.0 | 200.0 | 5.50× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,300.0 | 600.0 | 5.50× faster |
| in-place mod | 3 elements | 550.0 | 100.0 | 5.50× faster |
| 2D vector dot product | pre-existing rows | 388.3 | 70.4 | 5.52× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,270.0 | 590.0 | 5.54× faster |
| argwhere | 1,024 elements | 3,958.6 | 714.0 | 5.54× faster |
| round | 3 elements | 600.0 | 108.2 | 5.55× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 5,550.0 | 1,000.0 | 5.55× faster |
| zeros like: dtype=bool | 512 elements | 810.0 | 145.0 | 5.59× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,400.0 | 250.0 | 5.60× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,400.0 | 250.0 | 5.60× faster |
| radians | 1,024 elements | 1,200.4 | 213.5 | 5.62× faster |
| deg2rad | 1,024 elements | 1,202.1 | 213.4 | 5.63× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,260.0 | 400.0 | 5.65× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,605.0 | 460.0 | 5.66× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,400.0 | 600.0 | 5.67× faster |
| zeros like: dtype=float | 8 elements | 740.0 | 130.0 | 5.69× faster |
| ones like | 3 elements | 759.5 | 131.5 | 5.78× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,200.0 | 900.0 | 5.78× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 28,835.0 | 4,990.0 | 5.78× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 550.0 | 5.82× faster |
| argmin | 1,024 elements | 1,193.5 | 204.5 | 5.84× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 34,715.0 | 5,920.0 | 5.86× faster |
| searchsorted | 1,024 elements | 9,539.5 | 1,598.0 | 5.97× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 300.0 | 6.00× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 300.0 | 6.00× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,085.0 | 180.0 | 6.03× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,030.0 | 170.0 | 6.06× faster |
| diagflat | 32 elements | 2,484.5 | 410.0 | 6.06× faster |
| ones | 3 elements | 531.9 | 87.7 | 6.06× faster |
| unique: return index, return counts, return inverse | 512 elements | 20,865.0 | 3,440.0 | 6.07× faster |
| bincount | 1,024 elements | 1,546.0 | 254.0 | 6.09× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,200.0 | 850.0 | 6.12× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,700.0 | 600.0 | 6.17× faster |
| random.randint | 1,024 elements | 8,082.0 | 1,310.0 | 6.17× faster |
| ptp | 3 elements | 1,314.5 | 213.0 | 6.17× faster |
| cumsum | 3 elements | 849.0 | 137.0 | 6.20× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,120.0 | 180.0 | 6.22× faster |
| Arguments: interp period | 8 elements | 5,815.0 | 930.0 | 6.25× faster |
| Arguments: unique options | 512 elements | 20,765.0 | 3,310.0 | 6.27× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 300.0 | 6.33× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 1,900.0 | 300.0 | 6.33× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,100.0 | 800.0 | 6.38× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,200.0 | 500.0 | 6.40× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,200.0 | 500.0 | 6.40× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,200.0 | 500.0 | 6.40× faster |
| random.uniform | 3 elements | 1,102.5 | 172.0 | 6.41× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,480.0 | 230.0 | 6.43× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,300.0 | 200.0 | 6.50× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,300.0 | 200.0 | 6.50× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,730.0 | 420.0 | 6.50× faster |
| unique: return index | 8 elements | 2,730.0 | 420.0 | 6.50× faster |
| prod | 3 elements | 896.0 | 137.5 | 6.52× faster |
| mean | 1,024 elements | 1,789.0 | 273.0 | 6.55× faster |
| outer | 3 elements | 1,164.5 | 176.5 | 6.60× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,300.0 | 500.0 | 6.60× faster |
| hstack | 3 elements | 959.8 | 144.1 | 6.66× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 15,670.0 | 2,350.0 | 6.67× faster |
| any | 3 elements | 1,137.0 | 170.0 | 6.69× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,700.0 | 700.0 | 6.71× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,700.0 | 700.0 | 6.71× faster |
| Arguments: sort descending | 512 × 3, float64 | 8,270.0 | 1,230.0 | 6.72× faster |
| Arguments: argsort descending | 512 × 3, float64 | 8,200.0 | 1,215.0 | 6.75× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,350.0 | 200.0 | 6.75× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 13,651.0 | 2,001.5 | 6.82× faster |
| squared length | 3 elements | 424.8 | 61.9 | 6.86× faster |
| 3D vector squared length | pre-existing rows | 422.5 | 61.5 | 6.87× faster |
| tile | 1,024 elements | 2,162.5 | 314.5 | 6.88× faster |
| clip | 3 elements | 1,163.1 | 168.3 | 6.91× faster |
| isneginf | 3 elements | 831.5 | 120.0 | 6.93× faster |
| zeros like | 3 elements | 680.1 | 97.8 | 6.95× faster |
| 2D vector squared length | pre-existing rows | 423.9 | 60.6 | 7.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,400.0 | 200.0 | 7.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,400.0 | 200.0 | 7.00× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,200.0 | 600.0 | 7.00× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,200.0 | 600.0 | 7.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,400.0 | 200.0 | 7.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,400.0 | 200.0 | 7.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,400.0 | 200.0 | 7.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,400.0 | 200.0 | 7.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,400.0 | 200.0 | 7.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,400.0 | 200.0 | 7.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,400.0 | 200.0 | 7.00× faster |
| Arguments: index memoryview | 8 × 3, float64 | 980.0 | 140.0 | 7.00× faster |
| interp.periodic | 3 elements | 5,521.0 | 788.0 | 7.01× faster |
| diagflat | 3 elements | 2,208.5 | 312.0 | 7.08× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,905.0 | 410.0 | 7.09× faster |
| linspace: dtype=int64 | 8 samples | 3,200.0 | 450.0 | 7.11× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,220.0 | 170.0 | 7.18× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,595.0 | 360.0 | 7.21× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,010.0 | 140.0 | 7.21× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,200.0 | 300.0 | 7.33× faster |
| unique with inverse indices | 512 elements, float64, reversed | 11,800.0 | 1,600.0 | 7.38× faster |
| linspace: dtype=float64 | 8 samples | 2,810.0 | 380.0 | 7.39× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 12,690.0 | 1,710.0 | 7.42× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,200.0 | 700.0 | 7.43× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,200.0 | 700.0 | 7.43× faster |
| var | 1,024 elements | 5,477.0 | 735.0 | 7.45× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,500.0 | 200.0 | 7.50× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,500.0 | 200.0 | 7.50× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 12,465.0 | 1,660.0 | 7.51× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 12,410.0 | 1,650.0 | 7.52× faster |
| indices | 2 × 2 | 1,504.5 | 199.5 | 7.54× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,800.0 | 500.0 | 7.60× faster |
| std | 1,024 elements | 5,830.5 | 764.5 | 7.63× faster |
| amax | 3 elements | 847.3 | 108.6 | 7.80× faster |
| amin | 3 elements | 847.4 | 108.2 | 7.83× faster |
| cumprod | 3 elements | 823.4 | 104.5 | 7.88× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 11,900.0 | 1,500.0 | 7.93× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 200.0 | 8.00× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,280.0 | 160.0 | 8.00× faster |
| linspace: dtype=bool | 8 samples | 3,015.0 | 370.0 | 8.15× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,500.0 | 300.0 | 8.33× faster |
| sum | 3 elements | 869.8 | 103.3 | 8.42× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,550.0 | 300.0 | 8.50× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,200.0 | 140.0 | 8.57× faster |
| isposinf | 3 elements | 1,022.5 | 118.0 | 8.67× faster |
| linspace: retstep=True | 8 samples | 2,600.0 | 300.0 | 8.67× faster |
| linspace: endpoint=False | 8 samples | 2,435.0 | 280.0 | 8.70× faster |
| 3D vector squared distance | pre-existing rows | 666.1 | 76.0 | 8.76× faster |
| squared distance | 3 elements | 672.3 | 75.8 | 8.87× faster |
| roll | 1,024 elements | 3,880.5 | 437.0 | 8.88× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 13,320.0 | 1,500.0 | 8.88× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,290.0 | 370.0 | 8.89× faster |
| linspace | 1,024 elements | 3,153.4 | 354.3 | 8.90× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,400.0 | 700.0 | 9.14× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,400.0 | 700.0 | 9.14× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 1,850.0 | 200.0 | 9.25× faster |
| 2D vector squared distance | pre-existing rows | 670.1 | 72.2 | 9.28× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,500.0 | 700.0 | 9.29× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,550.0 | 700.0 | 9.36× faster |
| any | 1,024 elements | 1,614.0 | 172.0 | 9.38× faster |
| distance | 3 elements | 1,093.5 | 115.9 | 9.43× faster |
| all | 3 elements | 1,066.7 | 113.0 | 9.44× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,180.0 | 230.0 | 9.48× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,180.0 | 230.0 | 9.48× faster |
| 3D vector distance | pre-existing rows | 1,089.7 | 114.9 | 9.48× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 1,900.0 | 200.0 | 9.50× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,900.0 | 200.0 | 9.50× faster |
| nansum | 3 elements, finite/NaN | 2,225.0 | 234.0 | 9.51× faster |
| 2D vector distance | pre-existing rows | 1,080.0 | 113.5 | 9.52× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,730.0 | 180.0 | 9.61× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 7,970.0 | 820.0 | 9.72× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,770.0 | 180.0 | 9.83× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,900.0 | 700.0 | 9.86× faster |
| random.randint | 3 elements | 2,282.5 | 231.5 | 9.86× faster |
| linalg.norm | 3 elements | 772.4 | 78.1 | 9.89× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 250.0 | 10.00× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,000.0 | 700.0 | 10.00× faster |
| mean | 3 elements | 1,540.5 | 154.0 | 10.00× faster |
| 3D vector length (norm) | pre-existing rows | 781.1 | 78.0 | 10.01× faster |
| determinant | 3 × 3 | 1,382.0 | 136.6 | 10.12× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,100.0 | 700.0 | 10.14× faster |
| 2D vector length (norm) | pre-existing rows | 780.2 | 76.1 | 10.25× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,100.0 | 300.0 | 10.33× faster |
| linalg.det | 3 × 3 | 1,425.7 | 136.6 | 10.44× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,200.0 | 300.0 | 10.67× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,300.0 | 300.0 | 11.00× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,300.0 | 300.0 | 11.00× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,400.0 | 300.0 | 11.33× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,400.0 | 300.0 | 11.33× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,300.0 | 200.0 | 11.50× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,900.1 | 600.0 | 11.50× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,550.0 | 300.0 | 11.83× faster |
| tile | 3 elements | 1,700.0 | 142.0 | 11.97× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,600.0 | 300.0 | 12.00× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,560.0 | 130.0 | 12.00× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,100.0 | 500.0 | 12.20× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,100.0 | 500.0 | 12.20× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,200.0 | 500.0 | 12.40× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,200.0 | 500.0 | 12.40× faster |
| nanmax | 3 elements, finite/NaN | 1,557.5 | 124.0 | 12.56× faster |
| argwhere | 3 elements | 1,337.1 | 105.6 | 12.66× faster |
| normalize | 3 elements | 1,196.1 | 94.3 | 12.68× faster |
| unique: return counts | 8 elements | 4,830.0 | 380.0 | 12.71× faster |
| linspace: array endpoints, axis=1 | 512 samples | 11,850.0 | 930.0 | 12.74× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,325.0 | 570.0 | 12.85× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,600.0 | 200.0 | 13.00× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,500.0 | 500.0 | 13.00× faster |
| 3D vector normalization | pre-existing rows | 1,234.2 | 94.3 | 13.09× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 27,370.0 | 2,090.0 | 13.10× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,550.0 | 500.0 | 13.10× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,550.0 | 500.0 | 13.10× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 27,800.0 | 2,120.0 | 13.11× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,600.0 | 500.0 | 13.20× faster |
| nanmin | 3 elements, finite/NaN | 1,590.0 | 119.5 | 13.31× faster |
| roll | 3 elements | 3,541.5 | 266.0 | 13.31× faster |
| unique: return index, return counts, return inverse | 8 elements | 8,175.0 | 610.0 | 13.40× faster |
| 2D vector normalization | pre-existing rows | 1,233.9 | 92.0 | 13.41× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,890.0 | 140.0 | 13.50× faster |
| unique with inverse indices | 8 elements, int64, reversed | 5,500.0 | 400.0 | 13.75× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 5,550.0 | 400.0 | 13.88× faster |
| linspace | 3 elements | 2,444.0 | 175.4 | 13.93× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,700.0 | 400.0 | 14.25× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,750.0 | 400.0 | 14.38× faster |
| Arguments: unique equal nan | 8 elements | 4,630.0 | 320.0 | 14.47× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,900.0 | 400.0 | 14.75× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 29,600.0 | 1,990.0 | 14.87× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,950.0 | 400.0 | 14.88× faster |
| Array protocol: contains | 3 int64 elements | 890.6 | 59.7 | 14.92× faster |
| random.seed | seed value | 1,426.5 | 92.5 | 15.42× faster |
| Arguments: unique options | 8 elements | 8,240.0 | 530.0 | 15.55× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 6,250.0 | 400.0 | 15.62× faster |
| unique with inverse indices | 8 elements, float64, reversed | 6,250.0 | 400.0 | 15.62× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 25,240.0 | 1,610.0 | 15.68× faster |
| linspace: array endpoints, axis=1 | 8 samples | 7,420.0 | 470.0 | 15.79× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,400.0 | 340.0 | 15.88× faster |
| Arguments: var correction | 8 × 3, float64 | 5,250.0 | 330.0 | 15.91× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 33,265.0 | 1,990.0 | 16.72× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 33,640.0 | 1,955.0 | 17.21× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,220.0 | 300.0 | 17.40× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 36,530.0 | 1,950.0 | 18.73× faster |
| Arguments: std correction | 8 × 3, float64 | 5,540.0 | 295.0 | 18.78× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 29,570.0 | 1,570.0 | 18.83× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,665.0 | 300.0 | 18.88× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,570.0 | 290.0 | 19.21× faster |
| unique | 3 elements | 5,000.0 | 194.2 | 25.75× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 17,280.0 | 640.0 | 27.00× faster |
| unique | 1,024 elements | 12,307.0 | 441.0 | 27.91× faster |
| isclose | 3 elements | 7,930.5 | 272.5 | 29.10× faster |
| std | 3 elements | 4,941.0 | 155.5 | 31.77× faster |
| unique: axis=0, return index | 8 × 2 | 14,025.0 | 415.0 | 33.80× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 19,500.0 | 560.0 | 34.82× faster |
| var | 3 elements | 4,590.5 | 127.0 | 36.15× faster |
| unique: axis=0, return counts | 512 × 2 | 137,610.0 | 3,775.0 | 36.45× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 192,545.0 | 5,240.0 | 36.75× faster |
| unique: axis=0, return counts | 8 × 2 | 16,210.0 | 420.0 | 38.60× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 154,235.0 | 3,780.0 | 40.80× faster |
| unique: axis=0, return index | 512 × 2 | 146,485.0 | 3,500.0 | 41.85× faster |
| allclose | 3 elements | 8,934.0 | 181.5 | 49.22× faster |
| 3D vector cross product | pre-existing rows | 9,808.0 | 97.2 | 100.91× faster |
| cross | 3 elements | 9,920.0 | 97.4 | 101.85× faster |
| Array protocol: repr | 3 int64 elements | 11,206.0 | 86.2 | 130.00× faster |
| coplanar | 4 points | 12,174.5 | 65.5 | 185.87× faster |
| coplanar | 1,024 points | 743,417.5 | 986.5 | 753.59× faster |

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
