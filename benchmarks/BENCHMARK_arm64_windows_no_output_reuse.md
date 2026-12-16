# nvarray native benchmark with output reuse disabled (arm64, Windows)

**2026-12-16 11:33 Mountain Standard Time** · **3138 benchmark measurements** · **1569 NumPy comparisons**
**Host** Fred Windows ARM64 · **Source** `2e8c3b1a2a124fe8123a705dddaa9d925025f32b`

Timing includes the native benchmark inventory with caller-provided `out=`
destinations excluded. In-place and assignment fixtures create fresh
destinations for each timed round.

nvarray faster than NumPy: **1559/1569**
Median nvarray vs NumPy: **3.00× faster** · Average nvarray vs NumPy: **4.96× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| bitwise invert **NumPy wins** | 1,024 elements | 423.3 | 888.7 | 2.10× slower |
| bitwise not **NumPy wins** | 1,024 elements | 423.4 | 888.2 | 2.10× slower |
| invert **NumPy wins** | 1,024 elements | 428.1 | 887.0 | 2.07× slower |
| integer operator.invert **NumPy wins** | 1,024 elements, int64 | 439.0 | 891.7 | 2.03× slower |
| asarray **NumPy wins** | 3 elements | 77.0 | 81.5 | 1.06× slower |
| asarray **NumPy wins** | 1,024 elements | 77.0 | 81.5 | 1.06× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 76.5 | 79.5 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 76.5 | 79.5 | 1.04× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 51.1 | 51.2 | 1.00× slower |
| Arguments: array copy | 8 × 3, float64 | 100.0 | 100.0 | same speed |
| Array protocol: len | 3 int64 elements | 52.0 | 51.3 | 1.01× faster |
| Array method: tobytes | 1,024 elements | 197.6 | 194.6 | 1.02× faster |
| Array method: tolist | 3 elements | 100.1 | 98.5 | 1.02× faster |
| Array method: tobytes | 3 elements | 81.1 | 77.5 | 1.05× faster |
| Arguments: array copy | 512 × 3, float64 | 100.0 | 95.0 | 1.05× faster |
| Array method: reshape | 1,024 elements | 137.8 | 130.0 | 1.06× faster |
| Arguments: astype copy | 8 × 3, float64 | 110.0 | 100.0 | 1.10× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 50,505.0 | 45,543.5 | 1.11× faster |
| integer maximum | 1,024 elements, int64 | 507.8 | 457.4 | 1.11× faster |
| Arguments: asarray copy | 512 × 3, float64 | 100.0 | 90.0 | 1.11× faster |
| Array protocol: reversed | 3 int64 elements | 208.5 | 185.8 | 1.12× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 112.0 | 99.5 | 1.13× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 56,289.0 | 49,623.5 | 1.13× faster |
| Array method: tolist.rows | 3 × 3 float64 | 155.5 | 136.5 | 1.14× faster |
| Array method: transpose | 1,024 elements | 175.0 | 151.5 | 1.16× faster |
| Arguments: asarray copy | 8 × 3, float64 | 110.0 | 95.0 | 1.16× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,360.1 | 1,169.7 | 1.16× faster |
| Array method: tolist | 1,024 elements | 11,506.5 | 9,882.8 | 1.16× faster |
| Array method: transpose | 3 elements | 176.5 | 151.0 | 1.17× faster |
| Array method: reshape | 3 elements | 137.4 | 115.4 | 1.19× faster |
| Arguments: astype copy | 512 × 3, float64 | 110.0 | 90.0 | 1.22× faster |
| Array method: ravel | 3 elements | 97.7 | 79.1 | 1.24× faster |
| Array method: ravel | 1,024 elements | 98.0 | 79.2 | 1.24× faster |
| float64 | scalar 1,024 | 104.5 | 81.0 | 1.29× faster |
| float64 | scalar 3 | 105.0 | 81.0 | 1.30× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 51,481.0 | 39,200.0 | 1.31× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 46,994.5 | 35,656.5 | 1.32× faster |
| nvarray | 3 elements | 119.4 | 90.5 | 1.32× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,552.8 | 1,167.0 | 1.33× faster |
| zeros | 1,024 elements | 229.1 | 170.1 | 1.35× faster |
| remainder | 3 elements | 270.4 | 199.8 | 1.35× faster |
| mod | 3 elements | 268.8 | 198.5 | 1.35× faster |
| zeros | 3 elements | 119.5 | 87.7 | 1.36× faster |
| iterable | 1,024 elements | 109.5 | 80.0 | 1.37× faster |
| iterable | 3 elements | 110.0 | 79.5 | 1.38× faster |
| true divide | 3 elements | 242.5 | 174.0 | 1.39× faster |
| divide | 3 elements | 243.2 | 173.9 | 1.40× faster |
| empty | 3 elements | 119.8 | 85.4 | 1.40× faster |
| nvarray | 1,024 elements | 229.2 | 160.1 | 1.43× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,835.0 | 3,970.0 | 1.47× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 5,860.0 | 3,970.0 | 1.48× faster |
| integer add | 1,024 elements, int64 | 470.7 | 317.3 | 1.48× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 300.0 | 200.0 | 1.50× faster |
| Arguments: empty like shape | 8 × 3, float64 | 270.0 | 180.0 | 1.50× faster |
| floor divide | 3 elements | 270.0 | 175.4 | 1.54× faster |
| interp.periodic | 1,024 elements | 25,317.0 | 16,437.0 | 1.54× faster |
| empty | 1,024 elements | 141.4 | 91.7 | 1.54× faster |
| trunc | 3 elements | 261.0 | 169.0 | 1.54× faster |
| frombuffer.writable | 1,024 elements | 161.5 | 104.0 | 1.55× faster |
| integer operator.add | 1,024 elements, int64 | 475.7 | 306.3 | 1.55× faster |
| integer add | 3 elements, int64 | 246.5 | 158.5 | 1.56× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,310.3 | 1,484.5 | 1.56× faster |
| abs | 1,024 elements | 415.1 | 263.6 | 1.57× faster |
| ndim | 1,024 elements | 152.5 | 96.5 | 1.58× faster |
| integer subtract | 3 elements, int64 | 246.1 | 155.7 | 1.58× faster |
| sqrt | 1,024 elements | 622.0 | 390.8 | 1.59× faster |
| ndim | 3 elements | 152.0 | 95.5 | 1.59× faster |
| array | 3 elements | 219.5 | 137.9 | 1.59× faster |
| frombuffer.writable | 3 elements | 165.5 | 103.5 | 1.60× faster |
| absolute | 1,024 elements | 422.8 | 263.8 | 1.60× faster |
| Array protocol: pickle | 1,024 int64 elements | 3,835.7 | 2,382.7 | 1.61× faster |
| Arguments: empty like shape | 512 × 3, float64 | 290.0 | 180.0 | 1.61× faster |
| integer multiply | 3 elements, int64 | 248.4 | 153.8 | 1.62× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 15,675.0 | 9,700.0 | 1.62× faster |
| negative | 1,024 elements | 423.7 | 262.1 | 1.62× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 15,930.0 | 9,820.0 | 1.62× faster |
| fabs | 3 elements | 252.5 | 155.5 | 1.62× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 15,805.0 | 9,730.0 | 1.62× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,300.0 | 800.0 | 1.62× faster |
| integer minimum | 1,024 elements, int64 | 508.1 | 310.6 | 1.64× faster |
| integer floor divide | 3 elements, int64 | 247.5 | 150.7 | 1.64× faster |
| empty like | 3 elements | 204.0 | 124.0 | 1.65× faster |
| left shift | 3 elements | 246.5 | 149.1 | 1.65× faster |
| Arguments: fromiter count | 8 Python integers | 480.0 | 290.0 | 1.66× faster |
| sinh | 3 elements | 265.0 | 160.0 | 1.66× faster |
| fromiter | 3 elements | 378.0 | 228.0 | 1.66× faster |
| integer power | 3 elements, int64 | 246.5 | 148.5 | 1.66× faster |
| right shift | 3 elements | 246.7 | 148.5 | 1.66× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| integer pow | 3 elements, int64 | 245.8 | 147.2 | 1.67× faster |
| frombuffer | 1,024 elements | 163.5 | 97.0 | 1.69× faster |
| Array method: copy | 3 elements | 163.9 | 97.1 | 1.69× faster |
| frombuffer | 3 elements | 166.0 | 97.5 | 1.70× faster |
| 3D vector component-wise division | pre-existing rows | 257.3 | 151.1 | 1.70× faster |
| logical xor | 3 elements | 247.9 | 145.5 | 1.70× faster |
| logical not | 1,024 elements | 670.5 | 393.3 | 1.70× faster |
| Array method: flatten | 3 elements | 164.1 | 96.0 | 1.71× faster |
| integer subtract | 1,024 elements, int64 | 467.4 | 273.2 | 1.71× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,200.0 | 700.0 | 1.71× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,200.0 | 700.0 | 1.71× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,200.0 | 700.0 | 1.71× faster |
| Arguments: searchsorted right | 512 elements | 660.0 | 385.0 | 1.71× faster |
| integer not equal | 1,024 elements, int64 | 463.7 | 270.1 | 1.72× faster |
| deg2rad | 3 elements | 226.1 | 131.7 | 1.72× faster |
| arcsin | 3 elements | 255.5 | 148.5 | 1.72× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,310.0 | 760.0 | 1.72× faster |
| ones | 1,024 elements | 720.4 | 417.4 | 1.73× faster |
| 2D vector component-wise division | pre-existing rows | 256.5 | 148.6 | 1.73× faster |
| radians | 3 elements | 227.6 | 131.6 | 1.73× faster |
| copysign | 1,024 elements | 714.0 | 412.5 | 1.73× faster |
| log1p | 3 elements | 257.0 | 147.5 | 1.74× faster |
| arcsinh | 3 elements | 271.0 | 155.5 | 1.74× faster |
| integer less | 1,024 elements, int64 | 438.2 | 251.3 | 1.74× faster |
| integer mod | 3 elements, int64 | 247.5 | 141.7 | 1.75× faster |
| integer equal | 1,024 elements, int64 | 440.8 | 252.2 | 1.75× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,100.0 | 1,200.0 | 1.75× faster |
| subtract | 1,024 elements | 480.8 | 274.6 | 1.75× faster |
| arctan | 3 elements | 260.5 | 148.5 | 1.75× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 9,500.0 | 5,400.0 | 1.76× faster |
| square | 3 elements | 253.5 | 144.0 | 1.76× faster |
| integer remainder | 3 elements, int64 | 248.1 | 140.9 | 1.76× faster |
| integer less equal | 1,024 elements, int64 | 442.8 | 251.2 | 1.76× faster |
| add | 1,024 elements | 483.6 | 274.1 | 1.76× faster |
| expm1 | 3 elements | 257.0 | 145.5 | 1.77× faster |
| integer greater | 1,024 elements, int64 | 443.1 | 250.8 | 1.77× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 9,200.0 | 5,200.0 | 1.77× faster |
| bitwise xor | 3 elements | 248.6 | 140.4 | 1.77× faster |
| logical or | 3 elements | 255.2 | 143.7 | 1.78× faster |
| trunc | 1,024 elements | 442.5 | 249.0 | 1.78× faster |
| integer equal | 3 elements, int64 | 248.3 | 139.7 | 1.78× faster |
| bitwise and | 3 elements | 250.8 | 141.1 | 1.78× faster |
| degrees | 3 elements | 228.9 | 128.6 | 1.78× faster |
| bitwise or | 3 elements | 252.0 | 141.4 | 1.78× faster |
| multiply | 1,024 elements | 484.1 | 271.3 | 1.78× faster |
| integer not equal | 3 elements, int64 | 248.2 | 138.9 | 1.79× faster |
| integer greater equal | 1,024 elements, int64 | 447.9 | 250.3 | 1.79× faster |
| integer less | 3 elements, int64 | 248.0 | 138.4 | 1.79× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,380.0 | 770.0 | 1.79× faster |
| arctan2 | 3 elements | 268.5 | 149.6 | 1.79× faster |
| rad2deg | 3 elements | 229.2 | 127.7 | 1.79× faster |
| integer less equal | 3 elements, int64 | 248.8 | 138.5 | 1.80× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 450.0 | 250.0 | 1.80× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 900.0 | 500.0 | 1.80× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 500.0 | 1.80× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 900.0 | 500.0 | 1.80× faster |
| integer greater | 3 elements, int64 | 250.6 | 139.1 | 1.80× faster |
| floor divide | 1,024 elements | 7,511.9 | 4,164.9 | 1.80× faster |
| integer greater equal | 3 elements, int64 | 250.7 | 138.8 | 1.81× faster |
| Array method: prod | 1,024 elements | 1,675.5 | 927.5 | 1.81× faster |
| exp | 3 elements | 254.0 | 140.5 | 1.81× faster |
| Array method: astype | 3 elements | 202.3 | 111.9 | 1.81× faster |
| size | 3 elements | 181.0 | 100.0 | 1.81× faster |
| log10 | 3 elements | 263.0 | 145.0 | 1.81× faster |
| size | 1,024 elements | 180.5 | 99.5 | 1.81× faster |
| bitwise xor | 1,024 elements | 469.2 | 258.6 | 1.81× faster |
| operator.divmod | 3 elements | 562.6 | 309.8 | 1.82× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,000.0 | 550.0 | 1.82× faster |
| less | 3 elements | 256.2 | 140.9 | 1.82× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 310.0 | 170.0 | 1.82× faster |
| equal | 3 elements | 255.4 | 139.9 | 1.83× faster |
| isinf | 1,024 elements | 420.5 | 230.0 | 1.83× faster |
| bitwise or | 1,024 elements | 474.8 | 259.3 | 1.83× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 330.0 | 180.0 | 1.83× faster |
| bitwise and | 1,024 elements | 477.2 | 259.6 | 1.84× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 570.0 | 310.0 | 1.84× faster |
| less equal | 3 elements | 256.6 | 139.4 | 1.84× faster |
| not equal | 3 elements | 254.9 | 138.4 | 1.84× faster |
| integer operator.add | 3 elements, int64 | 260.2 | 140.8 | 1.85× faster |
| Array protocol: unpickle | 3 int64 elements | 1,969.2 | 1,064.8 | 1.85× faster |
| full | 1,024 elements | 668.0 | 361.0 | 1.85× faster |
| greater | 3 elements | 257.4 | 138.7 | 1.86× faster |
| integer divmod | 3 elements, int64 | 546.7 | 294.3 | 1.86× faster |
| greater equal | 3 elements | 257.9 | 138.8 | 1.86× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,850.0 | 995.0 | 1.86× faster |
| Array method: copy | 1,024 elements | 333.4 | 179.2 | 1.86× faster |
| isnan | 1,024 elements | 429.0 | 230.5 | 1.86× faster |
| Array method: flatten | 1,024 elements | 335.5 | 178.9 | 1.88× faster |
| unique: return counts | 512 elements | 7,225.0 | 3,840.0 | 1.88× faster |
| integer operator.not equal | 1,024 elements, int64 | 483.9 | 256.3 | 1.89× faster |
| isscalar | 1,024 elements | 439.0 | 232.5 | 1.89× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 850.0 | 450.0 | 1.89× faster |
| nanmax | 1,024 elements, finite/NaN | 1,750.0 | 923.5 | 1.89× faster |
| log | 3 elements | 259.0 | 136.5 | 1.90× faster |
| integer operator.subtract | 3 elements, int64 | 260.1 | 136.8 | 1.90× faster |
| divide | 1,024 elements | 489.3 | 256.9 | 1.90× faster |
| true divide | 1,024 elements | 488.4 | 256.4 | 1.90× faster |
| divmod | 1,024 elements | 7,903.1 | 4,146.9 | 1.91× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,500.0 | 5,500.0 | 1.91× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,100.0 | 1,100.0 | 1.91× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,100.0 | 1.91× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,100.0 | 1.91× faster |
| integer operator.less equal | 1,024 elements, int64 | 450.4 | 235.9 | 1.91× faster |
| integer operator.less | 1,024 elements, int64 | 452.2 | 236.6 | 1.91× faster |
| integer operator.equal | 1,024 elements, int64 | 452.8 | 236.7 | 1.91× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 900.0 | 470.0 | 1.91× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,150.0 | 600.0 | 1.92× faster |
| integer operator.subtract | 1,024 elements, int64 | 485.0 | 253.0 | 1.92× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 1,300.0 | 1.92× faster |
| nanmin | 1,024 elements, finite/NaN | 1,777.0 | 924.0 | 1.92× faster |
| log2 | 3 elements | 264.5 | 137.5 | 1.92× faster |
| rint | 3 elements | 245.5 | 127.5 | 1.93× faster |
| integer operator.multiply | 3 elements, int64 | 260.1 | 135.0 | 1.93× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,600.0 | 5,500.0 | 1.93× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,530.0 | 790.0 | 1.94× faster |
| integer operator.greater equal | 1,024 elements, int64 | 455.4 | 234.9 | 1.94× faster |
| hypot | 3 elements | 251.7 | 129.8 | 1.94× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,900.0 | 5,100.0 | 1.94× faster |
| operator.left shift | 3 elements | 259.7 | 133.5 | 1.95× faster |
| square | 1,024 elements | 448.5 | 230.5 | 1.95× faster |
| integer operator.greater | 1,024 elements, int64 | 458.8 | 235.6 | 1.95× faster |
| logical and | 3 elements | 255.5 | 131.1 | 1.95× faster |
| maximum | 1,024 elements | 488.7 | 250.5 | 1.95× faster |
| minimum | 1,024 elements | 489.1 | 250.7 | 1.95× faster |
| integer multiply | 1,024 elements, int64 | 767.5 | 392.7 | 1.95× faster |
| operator.floordiv | 3 elements | 261.6 | 133.7 | 1.96× faster |
| isscalar | 3 elements | 441.5 | 225.5 | 1.96× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,600.0 | 4,900.0 | 1.96× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,000.0 | 5,100.0 | 1.96× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,200.0 | 5,200.0 | 1.96× faster |
| logical and | 1,024 elements | 1,005.3 | 510.4 | 1.97× faster |
| integer minimum | 3 elements, int64 | 246.7 | 125.2 | 1.97× faster |
| operator.right shift | 3 elements | 261.6 | 132.3 | 1.98× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,500.0 | 4,800.0 | 1.98× faster |
| right shift | 1,024 elements | 523.0 | 264.2 | 1.98× faster |
| operator.xor | 1,024 elements | 484.4 | 244.2 | 1.98× faster |
| integer operator.power | 3 elements, int64 | 258.8 | 130.4 | 1.98× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 487.2 | 244.5 | 1.99× faster |
| copysign | 3 elements | 272.0 | 136.5 | 1.99× faster |
| integer maximum | 3 elements, int64 | 247.0 | 123.6 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 899.9 | 450.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 600.0 | 300.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,500.0 | 1,250.0 | 2.00× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| where(condition): 1d | 8 elements | 280.0 | 140.0 | 2.00× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 400.0 | 200.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 400.0 | 200.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 400.0 | 200.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 400.0 | 200.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 800.0 | 400.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 800.0 | 400.0 | 2.00× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 600.0 | 300.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 400.0 | 200.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 400.0 | 200.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 300.0 | 150.0 | 2.00× faster |
| Arguments: astype dtype | 8 × 3, float64 | 230.0 | 115.0 | 2.00× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 490.2 | 244.5 | 2.00× faster |
| squeeze | 1 × 16 × 64 | 240.0 | 119.5 | 2.01× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,050.0 | 5,000.0 | 2.01× faster |
| isinf | 3 elements | 249.0 | 123.5 | 2.02× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,050.0 | 3,000.0 | 2.02× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,940.0 | 960.0 | 2.02× faster |
| fmin | 1,024 elements | 531.5 | 262.5 | 2.02× faster |
| round.decimals | 3 elements | 1,474.0 | 726.5 | 2.03× faster |
| fmax | 1,024 elements | 534.0 | 263.0 | 2.03× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,890.0 | 1,420.0 | 2.04× faster |
| Array protocol: pickle | 3 int64 elements | 3,200.2 | 1,572.1 | 2.04× faster |
| full like | 1,024 elements | 819.0 | 402.0 | 2.04× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,250.0 | 1,100.0 | 2.05× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,250.0 | 1,100.0 | 2.05× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,250.0 | 1,100.0 | 2.05× faster |
| left shift | 1,024 elements | 502.3 | 245.5 | 2.05× faster |
| where(condition): 2d | 8 × 2 | 440.0 | 215.0 | 2.05× faster |
| isfinite | 1,024 elements | 423.0 | 206.5 | 2.05× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 8,400.0 | 4,100.0 | 2.05× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,250.0 | 610.0 | 2.05× faster |
| signbit | 3 elements | 249.0 | 121.5 | 2.05× faster |
| Array method: min | 1,024 elements | 488.9 | 238.5 | 2.05× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 11,500.0 | 5,600.0 | 2.05× faster |
| Array method: max | 1,024 elements | 494.5 | 239.8 | 2.06× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 620.0 | 300.0 | 2.07× faster |
| linspace: dtype=float64 | 512 samples | 3,250.0 | 1,570.0 | 2.07× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 241.5 | 116.6 | 2.07× faster |
| arccos | 3 elements | 236.9 | 114.3 | 2.07× faster |
| sin | 3 elements | 236.3 | 114.0 | 2.07× faster |
| Arguments: bincount weights | 512 elements | 1,070.0 | 515.0 | 2.08× faster |
| integer operator.remainder | 3 elements, int64 | 261.2 | 125.5 | 2.08× faster |
| around.decimals | 3 elements | 1,457.0 | 699.5 | 2.08× faster |
| isnan | 3 elements | 261.5 | 125.5 | 2.08× faster |
| minimum | 3 elements | 252.7 | 121.2 | 2.08× faster |
| isfinite | 3 elements | 255.5 | 122.5 | 2.09× faster |
| operator.xor | 3 elements | 262.9 | 125.8 | 2.09× faster |
| tan | 3 elements | 234.9 | 112.4 | 2.09× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,300.0 | 1,100.0 | 2.09× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,300.0 | 1,100.0 | 2.09× faster |
| integer operator.bitwise or | 3 elements, int64 | 264.8 | 126.6 | 2.09× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 11,300.0 | 5,400.0 | 2.09× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 6,700.0 | 3,200.0 | 2.09× faster |
| integer operator.bitwise and | 3 elements, int64 | 264.5 | 126.3 | 2.09× faster |
| maximum | 3 elements | 252.8 | 120.6 | 2.10× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 325.0 | 155.0 | 2.10× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,050.0 | 500.0 | 2.10× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 8,300.0 | 3,950.0 | 2.10× faster |
| cos | 3 elements | 231.9 | 110.3 | 2.10× faster |
| signbit | 1,024 elements | 406.5 | 193.0 | 2.11× faster |
| integer operator.multiply | 1,024 elements, int64 | 780.8 | 370.4 | 2.11× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 950.0 | 450.0 | 2.11× faster |
| fmin.different | 1,024 elements | 502.5 | 238.0 | 2.11× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,220.0 | 1,050.0 | 2.11× faster |
| copy | 3 elements | 315.0 | 148.5 | 2.12× faster |
| bitwise not | 3 elements | 228.0 | 107.4 | 2.12× faster |
| result type | 1,024 elements | 143.6 | 67.6 | 2.12× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 850.0 | 400.0 | 2.12× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 850.0 | 400.0 | 2.12× faster |
| in-place floor divide | 1,024 elements | 1,700.0 | 800.0 | 2.12× faster |
| result type | 3 elements | 143.5 | 67.5 | 2.13× faster |
| operator.right shift | 1,024 elements | 541.5 | 254.1 | 2.13× faster |
| concatenate | 3 elements | 439.0 | 206.0 | 2.13× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 320.0 | 150.0 | 2.13× faster |
| ones like | 1,024 elements | 952.5 | 446.0 | 2.14× faster |
| invert | 3 elements | 229.4 | 107.4 | 2.14× faster |
| integer operator.not equal | 3 elements, int64 | 264.2 | 123.6 | 2.14× faster |
| bitwise invert | 3 elements | 230.2 | 107.6 | 2.14× faster |
| tan | 1,024 elements | 3,708.8 | 1,733.5 | 2.14× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 1,400.0 | 2.14× faster |
| integer operator.less equal | 3 elements, int64 | 264.4 | 123.3 | 2.14× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 8,400.0 | 3,900.0 | 2.15× faster |
| shape | 3 elements | 168.0 | 78.0 | 2.15× faster |
| shape | 1,024 elements | 168.0 | 78.0 | 2.15× faster |
| integer operator.equal | 3 elements, int64 | 265.7 | 123.2 | 2.16× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 8,200.0 | 3,800.0 | 2.16× faster |
| integer operator.greater equal | 3 elements, int64 | 268.2 | 124.2 | 2.16× faster |
| integer operator.less | 3 elements, int64 | 265.5 | 122.9 | 2.16× faster |
| integer negative | 3 elements, int64 | 230.0 | 106.4 | 2.16× faster |
| rint | 1,024 elements | 445.5 | 206.0 | 2.16× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 6,500.0 | 3,000.0 | 2.17× faster |
| expm1 | 1,024 elements | 2,980.0 | 1,374.0 | 2.17× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 370.0 | 170.0 | 2.18× faster |
| integer absolute | 3 elements, int64 | 229.1 | 105.1 | 2.18× faster |
| exp | 1,024 elements | 2,303.0 | 1,053.0 | 2.19× faster |
| Arguments: transpose axes | 8 × 3, float64 | 350.0 | 160.0 | 2.19× faster |
| integer abs | 3 elements, int64 | 230.2 | 105.1 | 2.19× faster |
| integer operator.greater | 3 elements, int64 | 268.9 | 122.7 | 2.19× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,850.0 | 1,300.0 | 2.19× faster |
| copy | 1,024 elements | 505.5 | 230.5 | 2.19× faster |
| operator.left shift | 1,024 elements | 516.5 | 235.2 | 2.20× faster |
| fmin | 3 elements | 283.5 | 129.0 | 2.20× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 990.0 | 450.0 | 2.20× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,650.0 | 1,200.0 | 2.21× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 1,400.0 | 2.21× faster |
| not equal | 1,024 elements | 589.6 | 265.9 | 2.22× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,000.0 | 450.0 | 2.22× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,000.0 | 450.0 | 2.22× faster |
| integer abs | 1,024 elements, int64 | 425.2 | 191.3 | 2.22× faster |
| integer absolute | 1,024 elements, int64 | 428.3 | 192.4 | 2.23× faster |
| fmax | 3 elements | 285.5 | 128.0 | 2.23× faster |
| sign | 3 elements | 235.8 | 105.5 | 2.24× faster |
| integer negative | 1,024 elements, int64 | 420.1 | 187.6 | 2.24× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 1,250.0 | 2.24× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 1,250.0 | 2.24× faster |
| where(condition): 1d | 512 elements | 1,200.0 | 535.0 | 2.24× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,010.0 | 450.0 | 2.24× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 450.0 | 200.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 900.0 | 400.0 | 2.25× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,700.0 | 1,200.0 | 2.25× faster |
| Arguments: transpose axes | 512 × 3, float64 | 360.0 | 160.0 | 2.25× faster |
| positive | 3 elements | 229.8 | 102.0 | 2.25× faster |
| ceil | 1,024 elements | 415.9 | 184.2 | 2.26× faster |
| arctan | 1,024 elements | 3,584.5 | 1,583.5 | 2.26× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,020.0 | 450.0 | 2.27× faster |
| integer positive | 3 elements, int64 | 231.0 | 101.7 | 2.27× faster |
| unravel index | 3 elements | 497.5 | 218.0 | 2.28× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,600.0 | 700.0 | 2.29× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,600.0 | 700.0 | 2.29× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 800.0 | 350.0 | 2.29× faster |
| Arguments: interp period | 512 elements | 10,755.0 | 4,700.0 | 2.29× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,900.0 | 1,700.0 | 2.29× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 1,000.0 | 2.30× faster |
| bincount | 3 elements | 269.5 | 117.0 | 2.30× faster |
| cos | 1,024 elements | 2,839.7 | 1,229.5 | 2.31× faster |
| abs | 3 elements | 233.6 | 101.1 | 2.31× faster |
| linspace: retstep=True | 512 samples | 3,050.0 | 1,320.0 | 2.31× faster |
| Arguments: bincount weights | 8 elements | 370.0 | 160.0 | 2.31× faster |
| count nonzero | 3 elements | 217.5 | 94.0 | 2.31× faster |
| 2D vector absolute value | pre-existing rows | 232.9 | 100.6 | 2.32× faster |
| transpose | 1 × 3 | 283.0 | 122.0 | 2.32× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,500.0 | 2,800.0 | 2.32× faster |
| floor | 1,024 elements | 424.6 | 182.8 | 2.32× faster |
| absolute | 3 elements | 233.4 | 100.4 | 2.32× faster |
| 3D vector absolute value | pre-existing rows | 234.8 | 100.8 | 2.33× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,250.0 | 4,400.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 700.0 | 300.0 | 2.33× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 700.0 | 300.0 | 2.33× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 700.0 | 300.0 | 2.33× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 700.0 | 300.0 | 2.33× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 560.0 | 240.0 | 2.33× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,300.0 | 4,400.0 | 2.34× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,700.0 | 1,150.0 | 2.35× faster |
| sqrt | 3 elements | 226.5 | 96.3 | 2.35× faster |
| integer operator.absolute | 1,024 elements, int64 | 432.3 | 183.7 | 2.35× faster |
| integer positive | 1,024 elements, int64 | 430.1 | 182.7 | 2.35× faster |
| bool | scalar 3 | 182.5 | 77.5 | 2.35× faster |
| around.decimals | 1,024 elements | 2,118.5 | 899.0 | 2.36× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,550.0 | 4,900.0 | 2.36× faster |
| reshape | 1,024 elements | 458.5 | 194.0 | 2.36× faster |
| Arguments: tobytes order | 8 × 3, float64 | 260.0 | 110.0 | 2.36× faster |
| indices | 32 × 32 | 2,355.5 | 996.5 | 2.36× faster |
| arange | 1,024 elements | 447.5 | 189.2 | 2.37× faster |
| transpose | 16 × 64 | 290.0 | 122.5 | 2.37× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 305.5 | 129.0 | 2.37× faster |
| equal | 1,024 elements | 588.0 | 248.1 | 2.37× faster |
| Array method: all | 1,024 elements | 1,145.9 | 483.2 | 2.37× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,800.0 | 1,600.0 | 2.38× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 950.0 | 400.0 | 2.38× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,900.0 | 800.0 | 2.38× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,900.0 | 800.0 | 2.38× faster |
| round.decimals | 1,024 elements | 2,158.0 | 908.5 | 2.38× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 950.0 | 399.9 | 2.38× faster |
| pow | 3 elements | 270.0 | 113.5 | 2.38× faster |
| less | 1,024 elements | 586.7 | 246.5 | 2.38× faster |
| prod | 1,024 elements | 2,155.5 | 905.0 | 2.38× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 11,200.0 | 4,700.0 | 2.38× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 15,500.0 | 6,500.0 | 2.38× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,500.0 | 6,500.0 | 2.38× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,500.0 | 6,500.0 | 2.38× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 12,400.0 | 5,200.0 | 2.38× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 11,450.0 | 4,800.0 | 2.39× faster |
| integer operator.negative | 1,024 elements, int64 | 430.6 | 180.4 | 2.39× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,500.0 | 2,300.0 | 2.39× faster |
| arccos | 1,024 elements | 4,266.0 | 1,783.3 | 2.39× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,500.0 | 4,800.0 | 2.40× faster |
| bool | scalar 1,024 | 184.5 | 77.0 | 2.40× faster |
| logical not | 3 elements | 230.2 | 96.0 | 2.40× faster |
| power | 3 elements | 270.3 | 112.7 | 2.40× faster |
| less equal | 1,024 elements | 590.2 | 245.9 | 2.40× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,300.0 | 4,700.0 | 2.40× faster |
| greater equal | 1,024 elements | 589.9 | 245.3 | 2.40× faster |
| operator.divmod | 1,024 elements | 1,913.2 | 795.5 | 2.41× faster |
| greater | 1,024 elements | 591.0 | 245.7 | 2.41× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 15,050.0 | 6,250.0 | 2.41× faster |
| negative | 3 elements | 233.2 | 96.8 | 2.41× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 14,700.0 | 6,100.0 | 2.41× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,900.0 | 4,100.0 | 2.41× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,900.0 | 4,100.0 | 2.41× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 15,700.0 | 6,500.0 | 2.42× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,100.0 | 5,000.0 | 2.42× faster |
| ceil | 3 elements | 230.8 | 95.3 | 2.42× faster |
| nonzero | 3 elements | 381.5 | 157.5 | 2.42× faster |
| frombuffer.offset | 3 elements | 332.0 | 137.0 | 2.42× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 14,800.0 | 6,100.0 | 2.43× faster |
| frombuffer.offset | 1,024 elements | 332.5 | 137.0 | 2.43× faster |
| add | 3 elements | 249.2 | 102.6 | 2.43× faster |
| concatenate | 1,024 elements | 921.0 | 379.0 | 2.43× faster |
| linspace: dtype=bool | 512 samples | 3,720.0 | 1,530.0 | 2.43× faster |
| integer operator.invert | 3 elements, int64 | 241.6 | 99.3 | 2.43× faster |
| arange | 3 elements | 261.1 | 107.3 | 2.43× faster |
| floor | 3 elements | 229.3 | 94.2 | 2.43× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,600.0 | 2,300.0 | 2.43× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,600.0 | 2,300.0 | 2.43× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,100.0 | 6,200.0 | 2.44× faster |
| arcsin | 1,024 elements | 4,227.0 | 1,734.5 | 2.44× faster |
| where | 1,024 elements | 1,085.2 | 444.5 | 2.44× faster |
| Arguments: index range | 512 × 3, float64 | 17,130.0 | 7,015.0 | 2.44× faster |
| pow | 1,024 elements | 6,830.6 | 2,794.6 | 2.44× faster |
| power | 1,024 elements | 6,823.8 | 2,790.2 | 2.45× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,280.0 | 930.0 | 2.45× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,700.0 | 1,100.0 | 2.45× faster |
| fmin.different | 3 elements | 256.5 | 104.5 | 2.45× faster |
| integer divmod | 1,024 elements, int64 | 1,917.9 | 781.1 | 2.46× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 9,350.0 | 3,800.0 | 2.46× faster |
| Array method: max | 3 elements | 374.0 | 152.0 | 2.46× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,400.0 | 2,600.0 | 2.46× faster |
| isclose | 1,024 elements | 10,622.0 | 4,308.0 | 2.47× faster |
| integer operator.absolute | 3 elements, int64 | 241.0 | 97.7 | 2.47× faster |
| integer operator.negative | 3 elements, int64 | 247.8 | 99.6 | 2.49× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,200.0 | 4,500.0 | 2.49× faster |
| integer operator.positive | 1,024 elements, int64 | 440.2 | 176.3 | 2.50× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 800.0 | 2.50× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,750.0 | 1,100.0 | 2.50× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,500.0 | 2,200.0 | 2.50× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,500.0 | 2,600.0 | 2.50× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,500.0 | 2,600.0 | 2.50× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 750.0 | 300.0 | 2.50× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,000.0 | 800.0 | 2.50× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 200.0 | 2.50× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 200.0 | 2.50× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 200.0 | 2.50× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 500.0 | 200.0 | 2.50× faster |
| in-place floor divide | 3 elements | 500.0 | 200.0 | 2.50× faster |
| in-place bitwise or | 3 elements | 500.0 | 200.0 | 2.50× faster |
| in-place bitwise xor | 3 elements | 500.0 | 200.0 | 2.50× faster |
| in-place left shift | 3 elements | 500.0 | 200.0 | 2.50× faster |
| Array method: min | 3 elements | 374.5 | 149.6 | 2.50× faster |
| atleast 1d | 1,024 elements | 225.5 | 90.0 | 2.51× faster |
| normalize | 1,024 elements | 1,904.4 | 758.8 | 2.51× faster |
| atleast 1d | 3 elements | 227.0 | 90.0 | 2.52× faster |
| subtract | 3 elements | 248.7 | 98.4 | 2.53× faster |
| column stack | 1,024 elements | 2,308.5 | 912.0 | 2.53× faster |
| fliplr | 1,024 elements | 262.0 | 103.5 | 2.53× faster |
| 2D vector unary plus | pre-existing rows | 241.5 | 95.1 | 2.54× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,540.0 | 1,000.0 | 2.54× faster |
| remainder | 1,024 elements | 7,476.9 | 2,942.0 | 2.54× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,100.0 | 2,400.0 | 2.54× faster |
| multiply | 3 elements | 248.9 | 97.9 | 2.54× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,800.0 | 1,100.0 | 2.55× faster |
| mod | 1,024 elements | 7,489.6 | 2,938.9 | 2.55× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 900.0 | 2.56× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 900.0 | 2.56× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 900.0 | 2.56× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,300.0 | 900.0 | 2.56× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,400.0 | 2,500.0 | 2.56× faster |
| diagonal | 1 × 3 | 457.0 | 178.5 | 2.56× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,050.0 | 800.0 | 2.56× faster |
| 3D vector unary plus | pre-existing rows | 245.3 | 95.5 | 2.57× faster |
| integer power | 1,024 elements, int64 | 1,294.4 | 503.6 | 2.57× faster |
| linspace: dtype=int64 | 512 samples | 4,080.0 | 1,580.0 | 2.58× faster |
| fliplr | 3 elements | 270.0 | 104.5 | 2.58× faster |
| integer operator.positive | 3 elements, int64 | 246.6 | 95.4 | 2.58× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,950.0 | 2,300.0 | 2.59× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 9,100.0 | 3,500.0 | 2.60× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 9,100.0 | 3,500.0 | 2.60× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,260.0 | 1,250.0 | 2.61× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,000.0 | 2,300.0 | 2.61× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,000.0 | 2,300.0 | 2.61× faster |
| integer pow | 1,024 elements, int64 | 1,295.6 | 496.6 | 2.61× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,550.0 | 2,500.0 | 2.62× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,100.0 | 800.0 | 2.62× faster |
| divmod | 3 elements | 570.9 | 217.4 | 2.63× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 9,200.0 | 3,500.0 | 2.63× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,900.0 | 1,100.0 | 2.64× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 504.0 | 191.1 | 2.64× faster |
| intp | scalar 1,024 | 198.5 | 75.0 | 2.65× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,100.0 | 2,300.0 | 2.65× faster |
| atleast 2d | 1,024 elements | 390.0 | 147.0 | 2.65× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,900.0 | 2,600.0 | 2.65× faster |
| reshape | 3 elements | 470.5 | 177.0 | 2.66× faster |
| diagonal | 32 × 32 | 475.0 | 178.5 | 2.66× faster |
| integer floor divide | 1,024 elements, int64 | 1,399.0 | 524.7 | 2.67× faster |
| variable-count repeat | 8 elements, int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 800.0 | 300.0 | 2.67× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,400.0 | 900.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,400.0 | 900.0 | 2.67× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 800.0 | 300.0 | 2.67× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 800.0 | 300.0 | 2.67× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 800.0 | 300.0 | 2.67× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 800.0 | 300.0 | 2.67× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 800.0 | 300.0 | 2.67× faster |
| in-place power | 1,024 elements | 800.0 | 300.0 | 2.67× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 920.0 | 345.0 | 2.67× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 532.1 | 199.5 | 2.67× faster |
| 2D vector addition | indexed row, tuple as right operand | 510.9 | 191.4 | 2.67× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 505.2 | 189.2 | 2.67× faster |
| Array method: prod | 3 elements | 434.5 | 162.5 | 2.67× faster |
| variable-count repeat | 512 elements, float64, reversed | 11,100.0 | 4,150.0 | 2.67× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 15,000.0 | 5,600.0 | 2.68× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 504.1 | 188.1 | 2.68× faster |
| squeeze | 1 × 3 | 249.5 | 93.0 | 2.68× faster |
| array equiv | 3 elements | 1,052.5 | 392.0 | 2.68× faster |
| integer remainder | 1,024 elements, int64 | 1,392.8 | 517.8 | 2.69× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,500.0 | 1,300.0 | 2.69× faster |
| Arguments: reshape copy | 8 × 3, float64 | 700.0 | 260.0 | 2.69× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,200.0 | 2,300.0 | 2.70× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 8,900.0 | 3,300.0 | 2.70× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 8,900.0 | 3,300.0 | 2.70× faster |
| sinh | 1,024 elements | 4,928.5 | 1,825.0 | 2.70× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,000.0 | 370.0 | 2.70× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 850.0 | 2.71× faster |
| Arguments: tobytes order | 512 × 3, float64 | 975.0 | 360.0 | 2.71× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,700.0 | 2,100.0 | 2.71× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,800.0 | 2,500.0 | 2.72× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 14,700.0 | 5,400.0 | 2.72× faster |
| log2 | 1,024 elements | 3,132.0 | 1,150.0 | 2.72× faster |
| array equal | 3 elements | 889.5 | 326.5 | 2.72× faster |
| Array method: sum | 1,024 elements | 568.9 | 208.6 | 2.73× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 1,100.0 | 2.73× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,000.0 | 1,100.0 | 2.73× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,000.0 | 2,200.0 | 2.73× faster |
| 3D vector addition | indexed row, tuple as right operand | 527.4 | 193.3 | 2.73× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 504.3 | 184.6 | 2.73× faster |
| integer mod | 1,024 elements, int64 | 1,393.5 | 510.0 | 2.73× faster |
| Arguments: index range | 8 × 3, float64 | 1,230.0 | 450.0 | 2.73× faster |
| log | 1,024 elements | 3,143.0 | 1,149.5 | 2.73× faster |
| integer operator.power | 1,024 elements, int64 | 1,312.3 | 479.4 | 2.74× faster |
| 2D vector negation | pre-existing rows | 245.6 | 89.7 | 2.74× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 15,750.0 | 5,750.0 | 2.74× faster |
| atleast 2d | 3 elements | 408.5 | 149.0 | 2.74× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,650.0 | 5,700.0 | 2.75× faster |
| 2D vector addition | indexed row, tuple as left operand | 505.2 | 183.8 | 2.75× faster |
| variable-count repeat | 512 elements, int64, reversed | 11,000.0 | 4,000.0 | 2.75× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,200.0 | 800.0 | 2.75× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,100.0 | 400.0 | 2.75× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,200.0 | 800.0 | 2.75× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 550.0 | 200.0 | 2.75× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,100.0 | 400.0 | 2.75× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 800.0 | 2.75× faster |
| in-place mod | 3 elements | 550.0 | 200.0 | 2.75× faster |
| in-place bitwise and | 3 elements | 550.0 | 200.0 | 2.75× faster |
| int64 | scalar 3 | 205.5 | 74.5 | 2.76× faster |
| intp | scalar 3 | 207.0 | 75.0 | 2.76× faster |
| 3D vector negation | pre-existing rows | 250.4 | 90.7 | 2.76× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,800.0 | 2,100.0 | 2.76× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 15,750.0 | 5,700.0 | 2.76× faster |
| linspace: endpoint=False | 512 samples | 2,820.0 | 1,020.0 | 2.76× faster |
| diag | 32 elements | 976.5 | 353.0 | 2.77× faster |
| flip | 3 elements | 342.0 | 123.5 | 2.77× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 15,400.0 | 5,550.0 | 2.77× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,500.0 | 900.0 | 2.78× faster |
| operator.floordiv | 1,024 elements | 1,415.2 | 509.3 | 2.78× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,850.0 | 5,700.0 | 2.78× faster |
| matmul | 1,024 elements | 899.8 | 323.5 | 2.78× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,300.0 | 5,500.0 | 2.78× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 532.9 | 191.5 | 2.78× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,950.0 | 700.0 | 2.79× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,950.0 | 700.0 | 2.79× faster |
| unravel index | 1,024 elements | 1,943.0 | 696.0 | 2.79× faster |
| int64 | scalar 1,024 | 208.0 | 74.5 | 2.79× faster |
| sign | 1,024 elements | 948.1 | 339.3 | 2.79× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,600.0 | 2,000.0 | 2.80× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,000.0 | 2,500.0 | 2.80× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 700.0 | 250.0 | 2.80× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 700.0 | 250.0 | 2.80× faster |
| Array method: any | 3 elements | 724.5 | 258.0 | 2.81× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,700.0 | 3,800.0 | 2.82× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,700.0 | 3,800.0 | 2.82× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,900.0 | 2,450.0 | 2.82× faster |
| sort | 3 elements, non-monotonic | 567.5 | 201.5 | 2.82× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 508.3 | 180.4 | 2.82× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,200.0 | 2,200.0 | 2.82× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 15,500.0 | 5,500.0 | 2.82× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,500.0 | 5,500.0 | 2.82× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,411.8 | 500.9 | 2.82× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 508.8 | 180.5 | 2.82× faster |
| flip | 1,024 elements | 347.0 | 123.0 | 2.82× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,800.0 | 1,700.0 | 2.82× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,800.0 | 1,700.0 | 2.82× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 920.0 | 325.0 | 2.83× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 850.0 | 300.0 | 2.83× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 531.2 | 187.2 | 2.84× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 14,200.0 | 5,000.0 | 2.84× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 536.2 | 188.7 | 2.84× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 13,100.0 | 4,600.0 | 2.85× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,700.0 | 2,000.0 | 2.85× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,000.0 | 350.0 | 2.86× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 259.0 | 90.5 | 2.86× faster |
| allclose | 1,024 elements | 12,076.0 | 4,214.5 | 2.87× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,380.0 | 830.0 | 2.87× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,600.0 | 2,300.0 | 2.87× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,450.0 | 1,200.0 | 2.88× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,300.0 | 800.0 | 2.88× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,300.0 | 800.0 | 2.88× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,300.0 | 800.0 | 2.88× faster |
| diag | 3 elements | 737.5 | 256.0 | 2.88× faster |
| 3D vector addition | indexed row, tuple as left operand | 532.7 | 184.7 | 2.88× faster |
| Array method: astype | 1,024 elements | 619.5 | 214.7 | 2.89× faster |
| 3D vector addition | pre-existing rows | 263.0 | 91.1 | 2.89× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 14,150.0 | 4,900.0 | 2.89× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,600.0 | 900.0 | 2.89× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,600.0 | 900.0 | 2.89× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 528.5 | 182.9 | 2.89× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,650.0 | 2,300.0 | 2.89× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,070.0 | 370.0 | 2.89× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,810.0 | 625.0 | 2.90× faster |
| where(condition): 2d | 512 × 2 | 4,520.0 | 1,560.0 | 2.90× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,260.0 | 780.0 | 2.90× faster |
| 2D vector addition | pre-existing rows | 260.6 | 89.3 | 2.92× faster |
| column stack | 3 elements | 1,253.0 | 429.0 | 2.92× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| array equiv | 1,024 elements | 1,452.0 | 496.5 | 2.92× faster |
| sort | 1,024 elements, non-monotonic, repeated | 11,374.0 | 3,885.0 | 2.93× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 13,200.0 | 4,500.0 | 2.93× faster |
| linalg.norm | 1,024 elements | 1,209.1 | 412.0 | 2.93× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,820.0 | 620.0 | 2.94× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,350.0 | 800.0 | 2.94× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,350.0 | 800.0 | 2.94× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 536.0 | 182.3 | 2.94× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,500.0 | 850.0 | 2.94× faster |
| eye | 32 × 32 | 1,034.0 | 351.0 | 2.95× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,270.0 | 770.0 | 2.95× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,500.0 | 2,200.0 | 2.95× faster |
| log1p | 1,024 elements | 4,859.0 | 1,639.5 | 2.96× faster |
| Arguments: index tuple | 8 × 3, float64 | 920.0 | 310.0 | 2.97× faster |
| logical or | 1,024 elements | 1,011.8 | 340.9 | 2.97× faster |
| clip | 1,024 elements | 1,929.6 | 648.9 | 2.97× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 13,400.0 | 4,500.0 | 2.98× faster |
| Arguments: var ddof | 512 × 3, float64 | 13,520.0 | 4,525.0 | 2.99× faster |
| random.rand | 3 elements | 387.0 | 129.5 | 2.99× faster |
| 3D vector subtraction | pre-existing rows | 260.3 | 87.1 | 2.99× faster |
| Arguments: var correction | 512 × 3, float64 | 13,450.0 | 4,500.0 | 2.99× faster |
| array equal | 1,024 elements | 1,294.5 | 433.0 | 2.99× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,495.0 | 500.0 | 2.99× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,555.0 | 520.0 | 2.99× faster |
| 2D vector addition | existing row, tuple as right operand | 422.5 | 141.2 | 2.99× faster |
| 2D vector subtraction | existing row, tuple as right operand | 420.2 | 140.3 | 3.00× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 899.9 | 300.0 | 3.00× faster |
| variable-count repeat | 8 elements, float64, contiguous | 900.0 | 300.0 | 3.00× faster |
| variable-count repeat | 8 elements, int64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 500.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,400.0 | 800.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 900.0 | 300.0 | 3.00× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,100.0 | 1,700.0 | 3.00× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 900.0 | 300.0 | 3.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 600.0 | 200.0 | 3.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 600.0 | 200.0 | 3.00× faster |
| in-place power | 3 elements | 300.0 | 100.0 | 3.00× faster |
| Arguments: searchsorted right | 8 elements | 630.0 | 210.0 | 3.00× faster |
| Arguments: index tuple | 512 × 3, float64 | 930.0 | 310.0 | 3.00× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,400.0 | 799.9 | 3.00× faster |
| 2D vector subtraction | existing row, tuple as left operand | 415.1 | 138.1 | 3.01× faster |
| Arguments: var dtype | 512 × 3, float64 | 13,455.0 | 4,470.0 | 3.01× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,500.0 | 4,150.0 | 3.01× faster |
| vstack | 3 elements | 1,330.0 | 441.5 | 3.01× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 420.0 | 139.0 | 3.02× faster |
| arctan2 | 1,024 elements | 8,659.5 | 2,865.5 | 3.02× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 13,600.0 | 4,500.0 | 3.02× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,650.1 | 2,200.0 | 3.02× faster |
| 2D vector subtraction | pre-existing rows | 260.6 | 86.2 | 3.02× faster |
| squared distance | 1,024 elements | 1,363.1 | 450.8 | 3.02× faster |
| 3D vector component-wise multiplication | pre-existing rows | 261.9 | 86.3 | 3.03× faster |
| matmul | 3 elements | 467.4 | 154.0 | 3.04× faster |
| vstack | 1,024 elements | 1,935.5 | 637.5 | 3.04× faster |
| outer | 1,024 elements | 7,502.5 | 2,464.5 | 3.04× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,800.0 | 4,200.0 | 3.05× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,350.0 | 770.0 | 3.05× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 417.4 | 136.7 | 3.05× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 5,500.0 | 1,800.0 | 3.06× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 13,150.0 | 4,300.0 | 3.06× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 13,150.0 | 4,300.0 | 3.06× faster |
| 2D vector component-wise multiplication | pre-existing rows | 261.4 | 85.4 | 3.06× faster |
| trace | 32 × 32 | 722.5 | 236.0 | 3.06× faster |
| logical xor | 1,024 elements | 922.3 | 301.1 | 3.06× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 13,200.0 | 4,300.0 | 3.07× faster |
| eye | 2 × 2 | 751.5 | 243.5 | 3.09× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,100.0 | 1,650.0 | 3.09× faster |
| random.rand | 1,024 elements | 3,792.0 | 1,223.0 | 3.10× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,900.0 | 1,900.0 | 3.11× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| 2D vector addition | existing row, tuple as left operand | 421.4 | 135.4 | 3.11× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 13,400.0 | 4,300.0 | 3.12× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,250.0 | 400.0 | 3.12× faster |
| 3D vector subtraction | existing row, tuple as right operand | 448.5 | 143.4 | 3.13× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,600.0 | 1,150.0 | 3.13× faster |
| trace | 1 × 3 | 695.0 | 222.0 | 3.13× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 13,500.0 | 4,300.0 | 3.14× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,230.0 | 710.0 | 3.14× faster |
| 3D vector subtraction | existing row, tuple as left operand | 443.2 | 141.1 | 3.14× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 13,200.0 | 4,200.0 | 3.14× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 700.0 | 3.14× faster |
| 3D vector addition | existing row, tuple as right operand | 447.9 | 142.5 | 3.14× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 446.3 | 141.8 | 3.15× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 419.5 | 133.0 | 3.15× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,850.0 | 900.0 | 3.17× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| operator.matmul | 1,024 elements | 912.0 | 288.0 | 3.17× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 439.7 | 138.5 | 3.17× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 5,400.0 | 1,700.0 | 3.18× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,400.0 | 1,700.0 | 3.18× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 417.6 | 130.8 | 3.19× faster |
| Arguments: fromiter count | 512 Python integers | 7,020.0 | 2,195.0 | 3.20× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,200.0 | 1,000.0 | 3.20× faster |
| 3D vector addition | existing row, tuple as left operand | 437.9 | 136.8 | 3.20× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,365.0 | 1,360.0 | 3.21× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,100.0 | 1,900.0 | 3.21× faster |
| take | 3 elements | 592.0 | 184.0 | 3.22× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 900.0 | 3.22× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,860.0 | 575.0 | 3.23× faster |
| integer divide | 3 elements, int64 | 547.1 | 169.0 | 3.24× faster |
| Arguments: std dtype | 512 × 3, float64 | 13,955.0 | 4,310.0 | 3.24× faster |
| linalg.det | 32 × 32 | 6,425.0 | 1,980.7 | 3.24× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 437.3 | 134.7 | 3.25× faster |
| Arguments: std correction | 512 × 3, float64 | 14,060.0 | 4,330.0 | 3.25× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,600.0 | 800.0 | 3.25× faster |
| determinant | 32 × 32 | 6,360.1 | 1,954.5 | 3.25× faster |
| Arguments: std ddof | 512 × 3, float64 | 14,120.0 | 4,330.0 | 3.26× faster |
| integer true divide | 3 elements, int64 | 552.5 | 169.2 | 3.27× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,400.0 | 1,650.0 | 3.27× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,600.0 | 1,700.0 | 3.29× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,600.0 | 1,700.0 | 3.29× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 12,850.0 | 3,900.0 | 3.29× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 438.4 | 132.8 | 3.30× faster |
| count nonzero | 1,024 elements | 577.5 | 174.5 | 3.31× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,060.0 | 2,130.0 | 3.31× faster |
| empty like | 1,024 elements | 399.5 | 120.5 | 3.32× faster |
| fromiter | 1,024 elements | 13,601.0 | 4,097.5 | 3.32× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 20,250.0 | 6,100.0 | 3.32× faster |
| random.uniform | 1,024 elements | 4,579.0 | 1,378.5 | 3.32× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 1,730.0 | 520.0 | 3.33× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 432.0 | 129.8 | 3.33× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,000.0 | 900.0 | 3.33× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,000.0 | 900.0 | 3.33× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,000.0 | 300.0 | 3.33× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 500.0 | 150.0 | 3.33× faster |
| Arguments: take clip | 8 × 3, float64 | 700.0 | 210.0 | 3.33× faster |
| cumprod | 1,024 elements | 4,255.1 | 1,276.3 | 3.33× faster |
| repeat | 1,024 elements | 1,727.5 | 518.0 | 3.33× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,700.0 | 1,100.0 | 3.36× faster |
| diff | 3 elements | 1,303.5 | 387.5 | 3.36× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 1,750.0 | 520.0 | 3.37× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,700.0 | 800.0 | 3.38× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,700.0 | 800.0 | 3.38× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,700.0 | 800.0 | 3.38× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,700.0 | 800.0 | 3.38× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 13,200.0 | 3,900.0 | 3.38× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 650.0 | 3.38× faster |
| diff | 1,024 elements | 1,579.0 | 466.0 | 3.39× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 20,000.0 | 5,900.0 | 3.39× faster |
| dot | 1,024 elements | 814.9 | 239.8 | 3.40× faster |
| ravel multi index | 3 elements | 613.5 | 180.5 | 3.40× faster |
| in-place mod | 1,024 elements | 1,700.0 | 500.0 | 3.40× faster |
| Arguments: unique equal nan | 512 elements | 7,765.0 | 2,280.0 | 3.41× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 13,300.0 | 3,900.0 | 3.41× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,100.0 | 1,200.0 | 3.42× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,220.0 | 1,230.0 | 3.43× faster |
| rollaxis | 1 × 3 | 506.5 | 147.5 | 3.43× faster |
| inner | 1,024 elements | 946.5 | 275.5 | 3.44× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 13,400.0 | 3,900.0 | 3.44× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 900.0 | 3.44× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,100.0 | 900.0 | 3.44× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 900.0 | 3.44× faster |
| Array protocol: iter | 3 int64 elements | 391.2 | 112.5 | 3.48× faster |
| rollaxis | 16 × 64 | 513.0 | 147.5 | 3.48× faster |
| positive | 1,024 elements | 638.0 | 182.9 | 3.49× faster |
| integer operator.matmul | 3 elements, int64 | 468.2 | 134.0 | 3.49× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 700.0 | 200.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 700.0 | 200.0 | 3.50× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 700.0 | 200.0 | 3.50× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 700.0 | 200.0 | 3.50× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 700.0 | 200.0 | 3.50× faster |
| in-place bitwise and | 1,024 elements | 700.0 | 200.0 | 3.50× faster |
| in-place bitwise or | 1,024 elements | 700.0 | 200.0 | 3.50× faster |
| in-place bitwise xor | 1,024 elements | 700.0 | 200.0 | 3.50× faster |
| in-place left shift | 1,024 elements | 700.0 | 200.0 | 3.50× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,400.0 | 399.9 | 3.50× faster |
| moveaxis | 1 × 3 | 1,682.0 | 479.5 | 3.51× faster |
| broadcast arrays | 1,024 elements | 821.5 | 234.0 | 3.51× faster |
| stack | 1,024 elements | 1,908.1 | 542.7 | 3.52× faster |
| broadcast arrays | 3 elements | 823.0 | 233.5 | 3.52× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| all | 1,024 elements | 1,571.1 | 441.6 | 3.56× faster |
| moveaxis | 16 × 64 | 1,704.5 | 478.5 | 3.56× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,850.0 | 800.0 | 3.56× faster |
| flatnonzero | 3 elements | 768.5 | 215.5 | 3.57× faster |
| Array protocol: iter | 1,024 int64 elements | 19,263.0 | 5,398.4 | 3.57× faster |
| unique with inverse indices | 512 elements, int64, reversed | 10,550.0 | 2,950.0 | 3.58× faster |
| sin | 1,024 elements | 4,166.1 | 1,164.6 | 3.58× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,470.0 | 970.0 | 3.58× faster |
| Arguments: astype dtype | 512 × 3, float64 | 895.0 | 250.0 | 3.58× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,150.0 | 600.0 | 3.58× faster |
| Array protocol: reversed | 1,024 int64 elements | 19,613.0 | 5,470.7 | 3.59× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 10,400.0 | 2,900.0 | 3.59× faster |
| vecdot | 3 elements | 445.5 | 124.0 | 3.59× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 900.0 | 250.0 | 3.60× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 1,000.0 | 3.60× faster |
| Arguments: take wrap | 8 × 3, float64 | 720.0 | 200.0 | 3.60× faster |
| distance | 1,024 elements | 1,786.8 | 494.9 | 3.61× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,351.6 | 373.5 | 3.62× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,900.0 | 800.0 | 3.62× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,900.0 | 800.0 | 3.62× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,900.0 | 800.0 | 3.62× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,450.0 | 400.0 | 3.62× faster |
| identity | 32 × 32 | 1,377.0 | 379.0 | 3.63× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 4,000.0 | 1,100.0 | 3.64× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 4,000.0 | 1,100.0 | 3.64× faster |
| Arguments: full like shape | 8 × 3, float64 | 800.0 | 220.0 | 3.64× faster |
| arcsinh | 1,024 elements | 6,719.5 | 1,836.0 | 3.66× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,100.0 | 300.0 | 3.67× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,100.0 | 300.0 | 3.67× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,100.0 | 300.0 | 3.67× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 600.0 | 3.67× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 600.0 | 3.67× faster |
| Arguments: ones like shape | 8 × 3, float64 | 810.0 | 220.0 | 3.68× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 4,800.0 | 1,300.0 | 3.69× faster |
| squared length | 1,024 elements | 849.7 | 229.9 | 3.70× faster |
| where | 3 elements | 488.2 | 131.8 | 3.70× faster |
| cross | 1,024 × 3 | 16,596.0 | 4,473.9 | 3.71× faster |
| integer operator.true divide | 3 elements, int64 | 546.1 | 147.2 | 3.71× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,280.0 | 345.0 | 3.71× faster |
| ix  | 1,024 elements | 1,461.7 | 393.7 | 3.71× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,550.0 | 1,485.0 | 3.74× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 860.0 | 230.0 | 3.74× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 860.0 | 230.0 | 3.74× faster |
| full like | 3 elements | 620.0 | 165.5 | 3.75× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,800.0 | 480.0 | 3.75× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 750.0 | 200.0 | 3.75× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 750.0 | 200.0 | 3.75× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,000.0 | 800.0 | 3.75× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 3,000.0 | 800.0 | 3.75× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,750.0 | 1,000.0 | 3.75× faster |
| meshgrid | two 32-element vectors | 7,004.0 | 1,862.5 | 3.76× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 4,900.0 | 1,300.0 | 3.77× faster |
| full | 3 elements | 478.0 | 126.5 | 3.78× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 3,600.0 | 950.0 | 3.79× faster |
| ix  | 3 elements | 1,457.8 | 384.3 | 3.79× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 800.0 | 210.0 | 3.81× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,300.0 | 600.0 | 3.83× faster |
| argmax | 1,024 elements | 1,200.0 | 313.0 | 3.83× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,680.0 | 1,220.0 | 3.84× faster |
| identity | 2 × 2 | 1,058.0 | 275.0 | 3.85× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 2,700.0 | 700.0 | 3.86× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 2,700.0 | 700.0 | 3.86× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 13,700.0 | 3,550.0 | 3.86× faster |
| interp.unordered | 3 elements | 637.5 | 165.0 | 3.86× faster |
| isneginf | 1,024 elements | 1,372.0 | 354.5 | 3.87× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,550.0 | 400.0 | 3.88× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,550.0 | 400.0 | 3.88× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,550.0 | 400.0 | 3.88× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,550.0 | 400.0 | 3.88× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,550.0 | 400.0 | 3.88× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,500.0 | 900.0 | 3.89× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,500.0 | 900.0 | 3.89× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,120.0 | 545.0 | 3.89× faster |
| Arguments: take clip | 512 × 3, float64 | 3,705.0 | 950.0 | 3.90× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,300.0 | 1,100.0 | 3.91× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,770.0 | 450.0 | 3.93× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,150.0 | 800.0 | 3.94× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,150.0 | 800.0 | 3.94× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,210.0 | 560.0 | 3.95× faster |
| Array protocol: repr | 1,024 int64 elements | 15,843.0 | 4,007.1 | 3.95× faster |
| stack | 3 elements | 1,356.4 | 343.0 | 3.95× faster |
| degrees | 1,024 elements | 1,204.8 | 303.8 | 3.97× faster |
| rad2deg | 1,024 elements | 1,205.2 | 303.8 | 3.97× faster |
| unique: return index | 512 elements | 13,140.0 | 3,300.0 | 3.98× faster |
| broadcast shapes | 3 elements | 811.5 | 203.5 | 3.99× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,095.0 | 525.0 | 3.99× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,400.0 | 600.0 | 4.00× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,400.0 | 600.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,600.0 | 900.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,760.0 | 440.0 | 4.00× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,400.0 | 600.0 | 4.00× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,600.0 | 400.0 | 4.00× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 800.0 | 200.0 | 4.00× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 800.0 | 200.0 | 4.00× faster |
| in-place right shift | 1,024 elements | 800.0 | 200.0 | 4.00× faster |
| searchsorted | 3 elements | 601.5 | 149.5 | 4.02× faster |
| broadcast shapes | 1,024 elements | 824.0 | 204.0 | 4.04× faster |
| operator.matmul | 3 elements | 477.5 | 117.5 | 4.06× faster |
| ptp | 1,024 elements | 1,584.5 | 389.0 | 4.07× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,630.0 | 400.0 | 4.08× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,450.0 | 600.0 | 4.08× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 13,500.0 | 3,300.0 | 4.09× faster |
| log10 | 1,024 elements | 4,712.0 | 1,149.5 | 4.10× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,700.0 | 900.0 | 4.11× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,700.0 | 900.0 | 4.11× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,440.0 | 1,320.0 | 4.12× faster |
| around | 1,024 elements | 880.5 | 213.5 | 4.12× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,650.0 | 400.0 | 4.12× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 2,700.0 | 650.0 | 4.15× faster |
| interp | 3 elements | 646.0 | 155.0 | 4.17× faster |
| Array method: mean | 1,024 elements | 1,557.5 | 373.5 | 4.17× faster |
| Array method: sum | 3 elements | 376.1 | 90.1 | 4.17× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,550.0 | 850.0 | 4.18× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,525.0 | 1,320.0 | 4.19× faster |
| Array method: all | 3 elements | 646.2 | 154.3 | 4.19× faster |
| vecdot | 1,024 elements | 878.0 | 209.5 | 4.19× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,100.0 | 500.0 | 4.20× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 500.0 | 4.20× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,190.0 | 520.0 | 4.21× faster |
| hypot | 1,024 elements | 3,033.4 | 719.1 | 4.22× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,350.0 | 320.0 | 4.22× faster |
| cumsum | 1,024 elements | 4,262.5 | 1,008.0 | 4.23× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,550.0 | 600.0 | 4.25× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,700.0 | 400.0 | 4.25× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 350.0 | 4.29× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,500.0 | 350.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 350.0 | 4.29× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 350.0 | 4.29× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 350.0 | 4.29× faster |
| repeat | 3 elements | 603.0 | 140.0 | 4.31× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,600.0 | 600.0 | 4.33× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,600.0 | 600.0 | 4.33× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,500.0 | 800.0 | 4.38× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,200.0 | 500.0 | 4.40× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,200.0 | 500.0 | 4.40× faster |
| Array protocol: contains | 1,024 int64 elements | 1,147.8 | 259.7 | 4.42× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D vector cross product | pre-existing rows | 312.9 | 70.5 | 4.44× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,900.0 | 650.0 | 4.46× faster |
| expand dims | 1,024 elements | 1,026.5 | 230.0 | 4.46× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 31,020.0 | 6,940.0 | 4.47× faster |
| integer divide | 1,024 elements, int64 | 1,749.6 | 391.2 | 4.47× faster |
| integer true divide | 1,024 elements, int64 | 1,745.5 | 389.7 | 4.48× faster |
| round | 1,024 elements | 832.0 | 185.6 | 4.48× faster |
| expand dims | 3 elements | 1,020.5 | 227.5 | 4.49× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,600.0 | 800.0 | 4.50× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,600.0 | 800.0 | 4.50× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 900.0 | 200.0 | 4.50× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 900.0 | 200.0 | 4.50× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 900.0 | 200.0 | 4.50× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 900.0 | 200.0 | 4.50× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 900.0 | 200.0 | 4.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 800.0 | 4.50× faster |
| broadcast to | 3 elements | 1,481.5 | 329.0 | 4.50× faster |
| broadcast to | 1,024 elements | 1,505.5 | 331.5 | 4.54× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 350.0 | 4.57× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,600.0 | 350.0 | 4.57× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 31,500.0 | 6,870.0 | 4.59× faster |
| hstack | 1,024 elements | 1,472.0 | 320.9 | 4.59× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,694.3 | 367.4 | 4.61× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,530.0 | 330.0 | 4.64× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 27,850.0 | 5,985.0 | 4.65× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,200.0 | 900.0 | 4.67× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,400.0 | 300.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,400.0 | 300.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,400.0 | 300.0 | 4.67× faster |
| Array method: any | 1,024 elements | 1,200.5 | 257.0 | 4.67× faster |
| argmin | 3 elements | 669.5 | 143.0 | 4.68× faster |
| ravel multi index | 1,024 elements | 3,643.0 | 776.5 | 4.69× faster |
| nansum | 1,024 elements, finite/NaN | 4,505.0 | 959.5 | 4.70× faster |
| argmax | 3 elements | 665.5 | 141.5 | 4.70× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,250.0 | 900.0 | 4.72× faster |
| around | 3 elements | 654.5 | 138.5 | 4.73× faster |
| interp.unordered | 1,024 elements | 50,766.0 | 10,714.0 | 4.74× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,365.0 | 710.0 | 4.74× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,365.0 | 710.0 | 4.74× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,800.0 | 800.0 | 4.75× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,850.0 | 600.0 | 4.75× faster |
| inner | 3 elements | 514.0 | 107.0 | 4.80× faster |
| take | 1,024 elements | 2,448.5 | 509.0 | 4.81× faster |
| meshgrid | two 3-element vectors | 6,332.0 | 1,315.0 | 4.82× faster |
| fabs | 1,024 elements | 1,541.0 | 320.0 | 4.82× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 28,620.0 | 5,930.0 | 4.83× faster |
| array split | 1,024 elements | 3,824.5 | 792.0 | 4.83× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,450.0 | 300.0 | 4.83× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,450.0 | 300.0 | 4.83× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,650.0 | 340.0 | 4.85× faster |
| isposinf | 1,024 elements | 1,709.5 | 351.5 | 4.86× faster |
| split | 1,024 elements | 4,246.5 | 869.5 | 4.88× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,985.0 | 610.0 | 4.89× faster |
| sum | 1,024 elements | 1,082.0 | 220.7 | 4.90× faster |
| amin | 1,024 elements | 961.5 | 195.3 | 4.92× faster |
| zeros like: dtype=bool | 8 elements | 740.0 | 150.0 | 4.93× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,480.0 | 300.0 | 4.93× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,480.0 | 300.0 | 4.93× faster |
| amax | 1,024 elements | 963.6 | 195.3 | 4.93× faster |
| array split | 3 elements | 3,279.0 | 660.5 | 4.96× faster |
| zeros like | 1,024 elements | 856.0 | 172.2 | 4.97× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,750.0 | 350.0 | 5.00× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,000.0 | 200.0 | 5.00× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,000.0 | 200.0 | 5.00× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,000.0 | 200.0 | 5.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,000.0 | 200.0 | 5.00× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,500.0 | 1,100.0 | 5.00× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,500.0 | 1,100.0 | 5.00× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,500.0 | 700.0 | 5.00× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,715.0 | 740.0 | 5.02× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 25,300.0 | 5,030.0 | 5.03× faster |
| Arguments: take wrap | 512 × 3, float64 | 4,730.0 | 940.0 | 5.03× faster |
| argsort | 3 elements, non-monotonic | 783.5 | 154.0 | 5.09× faster |
| split | 3 elements | 3,782.0 | 743.0 | 5.09× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,860.0 | 365.0 | 5.10× faster |
| nonzero | 1,024 elements | 2,964.0 | 580.5 | 5.11× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,550.0 | 300.0 | 5.17× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,550.0 | 300.0 | 5.17× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,550.0 | 300.0 | 5.17× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,550.0 | 300.0 | 5.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,550.0 | 300.0 | 5.17× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 25,810.0 | 4,980.0 | 5.18× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,200.0 | 1,000.0 | 5.20× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,600.0 | 500.0 | 5.20× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,520.0 | 1,060.0 | 5.21× faster |
| zeros like: dtype=int | 512 elements | 890.0 | 170.0 | 5.24× faster |
| zeros like: dtype=float | 512 elements | 890.0 | 170.0 | 5.24× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,100.0 | 400.0 | 5.25× faster |
| flatnonzero | 1,024 elements | 3,379.0 | 641.5 | 5.27× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,430.0 | 460.0 | 5.28× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,700.0 | 700.0 | 5.29× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,870.0 | 540.0 | 5.31× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 26,795.0 | 5,040.0 | 5.32× faster |
| array | 1,024 elements | 20,985.0 | 3,934.8 | 5.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| zeros like: dtype=bool | 512 elements | 800.0 | 150.0 | 5.33× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,600.0 | 300.0 | 5.33× faster |
| dot | 3 elements | 384.5 | 71.6 | 5.37× faster |
| Array method: mean | 3 elements | 1,339.5 | 247.0 | 5.42× faster |
| interp | 1,024 elements | 4,792.0 | 881.5 | 5.44× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,610.0 | 480.0 | 5.44× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,230.0 | 410.0 | 5.44× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 27,205.0 | 5,000.0 | 5.44× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 6,000.0 | 1,100.0 | 5.45× faster |
| 3D vector dot product | pre-existing rows | 387.5 | 71.0 | 5.46× faster |
| round | 3 elements | 605.9 | 111.0 | 5.46× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,200.0 | 400.0 | 5.50× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,300.0 | 600.0 | 5.50× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 600.0 | 5.50× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,300.0 | 600.0 | 5.50× faster |
| 2D vector dot product | pre-existing rows | 389.0 | 70.2 | 5.54× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 5,550.0 | 999.9 | 5.55× faster |
| deg2rad | 1,024 elements | 1,203.1 | 216.4 | 5.56× faster |
| radians | 1,024 elements | 1,205.0 | 216.7 | 5.56× faster |
| argwhere | 1,024 elements | 3,982.7 | 711.9 | 5.59× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,400.0 | 250.0 | 5.60× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,400.0 | 250.0 | 5.60× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,400.0 | 250.0 | 5.60× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,400.0 | 250.0 | 5.60× faster |
| ones like | 3 elements | 744.5 | 131.5 | 5.66× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| zeros like: dtype=int | 8 elements | 740.0 | 130.0 | 5.69× faster |
| zeros like: dtype=float | 8 elements | 740.0 | 130.0 | 5.69× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,200.0 | 900.0 | 5.78× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,200.0 | 900.0 | 5.78× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,045.0 | 180.0 | 5.81× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,200.0 | 550.0 | 5.82× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,395.0 | 580.0 | 5.85× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 15,725.0 | 2,680.0 | 5.87× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,300.0 | 900.0 | 5.89× faster |
| argmin | 1,024 elements | 1,211.5 | 204.0 | 5.94× faster |
| ones | 3 elements | 532.3 | 89.4 | 5.95× faster |
| unique: return index | 8 elements | 2,690.0 | 450.0 | 5.98× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,100.0 | 850.0 | 6.00× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 300.0 | 6.00× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 300.0 | 6.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 250.0 | 6.00× faster |
| in-place right shift | 3 elements | 600.0 | 100.0 | 6.00× faster |
| Arguments: interp period | 8 elements | 5,780.0 | 960.0 | 6.02× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,450.0 | 240.0 | 6.04× faster |
| searchsorted | 1,024 elements | 9,622.0 | 1,591.5 | 6.05× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,090.0 | 180.0 | 6.06× faster |
| unique: return index, return counts, return inverse | 512 elements | 21,165.0 | 3,480.0 | 6.08× faster |
| diagflat | 32 elements | 2,520.5 | 409.0 | 6.16× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,110.0 | 180.0 | 6.17× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| bincount | 1,024 elements | 1,541.0 | 248.5 | 6.20× faster |
| random.uniform | 3 elements | 1,086.5 | 174.5 | 6.23× faster |
| Arguments: unique options | 512 elements | 20,695.0 | 3,300.0 | 6.27× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 1,900.0 | 300.0 | 6.33× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 300.0 | 6.33× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 300.0 | 6.33× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 1,900.0 | 300.0 | 6.33× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 1,900.0 | 300.0 | 6.33× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,800.0 | 600.0 | 6.33× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,100.0 | 800.0 | 6.38× faster |
| cumsum | 3 elements | 856.5 | 134.0 | 6.39× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,200.0 | 500.0 | 6.40× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 500.0 | 6.40× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 500.0 | 6.40× faster |
| random.randint | 1,024 elements | 8,204.0 | 1,280.5 | 6.41× faster |
| prod | 3 elements | 889.5 | 138.5 | 6.42× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,300.0 | 200.0 | 6.50× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,300.0 | 200.0 | 6.50× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,250.0 | 500.0 | 6.50× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,760.0 | 420.0 | 6.57× faster |
| ptp | 3 elements | 1,391.0 | 211.5 | 6.58× faster |
| mean | 1,024 elements | 1,818.5 | 276.0 | 6.59× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,300.0 | 500.0 | 6.60× faster |
| outer | 3 elements | 1,209.0 | 182.5 | 6.62× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,700.0 | 700.0 | 6.71× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,700.0 | 700.0 | 6.71× faster |
| Arguments: argsort descending | 512 × 3, float64 | 8,215.0 | 1,220.0 | 6.73× faster |
| any | 3 elements | 1,143.0 | 169.5 | 6.74× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,350.0 | 200.0 | 6.75× faster |
| Arguments: sort descending | 512 × 3, float64 | 8,350.0 | 1,230.0 | 6.79× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,020.0 | 150.0 | 6.80× faster |
| hstack | 3 elements | 979.2 | 143.4 | 6.83× faster |
| squared length | 3 elements | 424.8 | 61.9 | 6.86× faster |
| zeros like | 3 elements | 684.2 | 99.6 | 6.87× faster |
| interp.periodic | 3 elements | 5,516.0 | 801.0 | 6.89× faster |
| tile | 1,024 elements | 2,190.0 | 318.0 | 6.89× faster |
| Arguments: index memoryview | 8 × 3, float64 | 970.0 | 140.0 | 6.93× faster |
| 3D vector squared length | pre-existing rows | 431.8 | 61.9 | 6.98× faster |
| clip | 3 elements | 1,178.1 | 168.8 | 6.98× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,100.0 | 300.0 | 7.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,400.0 | 200.0 | 7.00× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,200.0 | 600.0 | 7.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,400.0 | 200.0 | 7.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,400.0 | 200.0 | 7.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,400.0 | 200.0 | 7.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,400.0 | 200.0 | 7.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,400.0 | 200.0 | 7.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,400.0 | 200.0 | 7.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 700.0 | 100.0 | 7.00× faster |
| 2D vector squared length | pre-existing rows | 430.1 | 60.9 | 7.06× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,560.0 | 360.0 | 7.11× faster |
| diagflat | 3 elements | 2,219.5 | 311.0 | 7.14× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,300.0 | 600.0 | 7.17× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 14,317.5 | 1,985.5 | 7.21× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,450.0 | 200.0 | 7.25× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,100.0 | 699.9 | 7.29× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,210.0 | 165.0 | 7.33× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 3,025.0 | 410.0 | 7.38× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,700.0 | 500.0 | 7.40× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,200.0 | 700.0 | 7.43× faster |
| unique with inverse indices | 512 elements, float64, reversed | 11,900.0 | 1,600.0 | 7.44× faster |
| isneginf | 3 elements | 915.5 | 123.0 | 7.44× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 12,870.0 | 1,720.0 | 7.48× faster |
| linspace: dtype=float64 | 8 samples | 2,770.0 | 370.0 | 7.49× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,500.0 | 200.0 | 7.50× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,500.0 | 200.0 | 7.50× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,500.0 | 200.0 | 7.50× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,500.0 | 200.0 | 7.50× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 12,460.0 | 1,660.0 | 7.51× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 12,545.0 | 1,660.0 | 7.56× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,290.0 | 170.0 | 7.59× faster |
| cumprod | 3 elements | 814.1 | 107.0 | 7.61× faster |
| var | 1,024 elements | 5,611.0 | 735.0 | 7.63× faster |
| linspace: dtype=int64 | 8 samples | 3,230.0 | 420.0 | 7.69× faster |
| std | 1,024 elements | 5,984.0 | 766.5 | 7.81× faster |
| amax | 3 elements | 846.3 | 108.1 | 7.83× faster |
| amin | 3 elements | 843.8 | 107.4 | 7.86× faster |
| indices | 2 × 2 | 1,538.5 | 195.5 | 7.87× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 200.0 | 8.00× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,500.0 | 800.0 | 8.12× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,220.0 | 150.0 | 8.13× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 12,350.0 | 1,500.0 | 8.23× faster |
| linspace: dtype=bool | 8 samples | 2,990.0 | 360.0 | 8.31× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,500.0 | 300.0 | 8.33× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,500.0 | 300.0 | 8.33× faster |
| sum | 3 elements | 872.0 | 103.1 | 8.46× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,600.0 | 300.0 | 8.67× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,500.0 | 750.0 | 8.67× faster |
| linspace: retstep=True | 8 samples | 2,570.0 | 295.0 | 8.71× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,190.0 | 250.0 | 8.76× faster |
| linspace: endpoint=False | 8 samples | 2,390.0 | 270.0 | 8.85× faster |
| squared distance | 3 elements | 664.1 | 74.9 | 8.87× faster |
| 3D vector squared distance | pre-existing rows | 671.6 | 75.5 | 8.90× faster |
| linspace | 1,024 elements | 3,151.5 | 353.3 | 8.92× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 13,265.0 | 1,480.0 | 8.96× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,800.0 | 200.0 | 9.00× faster |
| roll | 1,024 elements | 3,957.0 | 435.5 | 9.09× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,400.0 | 700.0 | 9.14× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,400.0 | 700.0 | 9.14× faster |
| 3D vector distance | pre-existing rows | 1,069.5 | 116.7 | 9.16× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,210.0 | 240.0 | 9.21× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,430.0 | 370.0 | 9.27× faster |
| distance | 3 elements | 1,071.5 | 115.3 | 9.29× faster |
| 2D vector squared distance | pre-existing rows | 673.2 | 72.1 | 9.34× faster |
| any | 1,024 elements | 1,611.5 | 170.0 | 9.48× faster |
| 2D vector distance | pre-existing rows | 1,083.3 | 113.9 | 9.51× faster |
| all | 3 elements | 1,062.2 | 110.8 | 9.59× faster |
| isposinf | 3 elements | 1,145.5 | 118.5 | 9.67× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,760.0 | 180.0 | 9.78× faster |
| linalg.norm | 3 elements | 775.8 | 78.8 | 9.85× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,900.0 | 700.0 | 9.86× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,900.0 | 700.0 | 9.86× faster |
| nansum | 3 elements, finite/NaN | 2,322.0 | 235.0 | 9.88× faster |
| 3D vector length (norm) | pre-existing rows | 779.5 | 78.5 | 9.93× faster |
| random.randint | 3 elements | 2,276.5 | 228.0 | 9.98× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,000.0 | 700.0 | 10.00× faster |
| 2D vector length (norm) | pre-existing rows | 782.7 | 77.7 | 10.07× faster |
| mean | 3 elements | 1,600.0 | 157.5 | 10.16× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,200.0 | 700.0 | 10.29× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,750.0 | 170.0 | 10.29× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,100.0 | 300.0 | 10.33× faster |
| determinant | 3 × 3 | 1,414.3 | 136.3 | 10.38× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 7,890.0 | 750.0 | 10.52× faster |
| linalg.det | 3 × 3 | 1,432.5 | 135.7 | 10.56× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,200.0 | 300.0 | 10.67× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,300.0 | 300.0 | 11.00× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,300.0 | 300.0 | 11.00× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,550.0 | 140.0 | 11.07× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,400.0 | 300.0 | 11.33× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,400.0 | 300.0 | 11.33× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,300.0 | 200.0 | 11.50× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,500.0 | 300.0 | 11.67× faster |
| tile | 3 elements | 1,686.0 | 142.5 | 11.83× faster |
| unique with inverse indices | 8 elements, float64, reversed | 5,950.0 | 500.0 | 11.90× faster |
| unique: return counts | 8 elements | 4,795.0 | 400.0 | 11.99× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,600.0 | 300.0 | 12.00× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,000.0 | 500.0 | 12.00× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,920.0 | 160.0 | 12.00× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,100.0 | 500.0 | 12.20× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,355.0 | 600.0 | 12.26× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 6,150.0 | 500.0 | 12.30× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,150.0 | 500.0 | 12.30× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,200.0 | 500.0 | 12.40× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 200.0 | 12.50× faster |
| argwhere | 3 elements | 1,350.9 | 107.5 | 12.57× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 26,665.0 | 2,120.0 | 12.58× faster |
| normalize | 3 elements | 1,193.4 | 94.7 | 12.60× faster |
| linspace: array endpoints, axis=1 | 512 samples | 11,860.0 | 920.0 | 12.89× faster |
| 3D vector normalization | pre-existing rows | 1,232.7 | 95.1 | 12.96× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,500.0 | 500.0 | 13.00× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,500.0 | 500.0 | 13.00× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,500.0 | 500.0 | 13.00× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 27,090.0 | 2,080.0 | 13.02× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,600.0 | 500.0 | 13.20× faster |
| nanmax | 3 elements, finite/NaN | 1,610.5 | 120.5 | 13.37× faster |
| unique with inverse indices | 8 elements, int64, reversed | 5,350.0 | 400.0 | 13.38× faster |
| 2D vector normalization | pre-existing rows | 1,232.8 | 92.0 | 13.40× faster |
| roll | 3 elements | 3,624.0 | 265.5 | 13.65× faster |
| nanmin | 3 elements, finite/NaN | 1,628.0 | 118.0 | 13.80× faster |
| linspace | 3 elements | 2,435.1 | 176.1 | 13.83× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 5,700.0 | 400.0 | 14.25× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,700.0 | 400.0 | 14.25× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,800.0 | 400.0 | 14.50× faster |
| Array protocol: contains | 3 int64 elements | 882.5 | 59.6 | 14.81× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 29,665.0 | 1,990.0 | 14.91× faster |
| unique: return index, return counts, return inverse | 8 elements | 8,375.0 | 560.0 | 14.96× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,000.0 | 400.0 | 15.00× faster |
| Arguments: unique options | 8 elements | 8,220.0 | 540.0 | 15.22× faster |
| Arguments: unique equal nan | 8 elements | 4,730.0 | 310.0 | 15.26× faster |
| random.seed | seed value | 1,425.0 | 92.5 | 15.41× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,435.0 | 350.0 | 15.53× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 25,040.0 | 1,610.0 | 15.55× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 30,355.0 | 1,950.0 | 15.57× faster |
| linspace: array endpoints, axis=1 | 8 samples | 7,385.0 | 470.0 | 15.71× faster |
| Arguments: var correction | 8 × 3, float64 | 5,340.0 | 330.0 | 16.18× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 25,685.0 | 1,570.0 | 16.36× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 33,400.0 | 1,990.0 | 16.78× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 33,670.0 | 1,950.0 | 17.27× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,320.0 | 300.0 | 17.73× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,730.0 | 310.0 | 18.48× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,660.0 | 300.0 | 18.87× faster |
| Arguments: std correction | 8 × 3, float64 | 5,660.0 | 295.0 | 19.19× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,000.0 | 300.0 | 20.00× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 17,100.0 | 670.0 | 25.52× faster |
| unique | 1,024 elements | 12,306.5 | 441.0 | 27.91× faster |
| isclose | 3 elements | 8,118.5 | 268.0 | 30.29× faster |
| std | 3 elements | 5,142.0 | 161.0 | 31.94× faster |
| unique: axis=0, return index | 8 × 2 | 13,990.0 | 410.0 | 34.12× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 19,430.0 | 560.0 | 34.70× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 186,015.0 | 5,250.0 | 35.43× faster |
| unique: axis=0, return counts | 512 × 2 | 135,905.0 | 3,815.0 | 35.62× faster |
| var | 3 elements | 4,706.0 | 128.0 | 36.77× faster |
| unique | 3 elements | 7,400.0 | 195.4 | 37.87× faster |
| unique: axis=0, return counts | 8 × 2 | 15,910.0 | 410.0 | 38.80× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 152,820.0 | 3,780.0 | 40.43× faster |
| unique: axis=0, return index | 512 × 2 | 145,220.0 | 3,500.0 | 41.49× faster |
| allclose | 3 elements | 9,144.5 | 180.5 | 50.66× faster |
| 3D vector cross product | pre-existing rows | 9,687.0 | 100.1 | 96.77× faster |
| cross | 3 elements | 9,724.5 | 100.1 | 97.15× faster |
| Array protocol: repr | 3 int64 elements | 11,199.0 | 86.4 | 129.62× faster |
| coplanar | 4 points | 12,398.5 | 66.0 | 187.86× faster |
| coplanar | 1,024 points | 741,882.0 | 988.0 | 750.89× faster |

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
