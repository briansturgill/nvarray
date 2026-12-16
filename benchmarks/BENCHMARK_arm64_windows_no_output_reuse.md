# nvarray native benchmark with output reuse disabled (arm64, Windows)

**2026-12-16 12:08 Mountain Standard Time** · **3138 benchmark measurements** · **1569 NumPy comparisons**
**Host** Fred Windows ARM64 · **Source** `02fe3543fb201e9fa504fce2f1d0bf2e69cf3ac3`

Timing includes the native benchmark inventory with caller-provided `out=`
destinations excluded. In-place and assignment fixtures create fresh
destinations for each timed round.

nvarray faster than NumPy: **1565/1569**
Median nvarray vs NumPy: **3.14× faster** · Average nvarray vs NumPy: **5.11× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| asarray **NumPy wins** | 1,024 elements | 76.5 | 81.5 | 1.07× slower |
| asarray **NumPy wins** | 3 elements | 77.0 | 81.5 | 1.06× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 76.5 | 79.5 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 76.5 | 79.5 | 1.04× slower |
| Array protocol: len | 3 int64 elements | 51.2 | 51.0 | 1.00× faster |
| Array protocol: len | 1,024 int64 elements | 51.3 | 51.0 | 1.01× faster |
| Array method: tobytes | 1,024 elements | 198.2 | 192.1 | 1.03× faster |
| Array method: tobytes | 3 elements | 81.9 | 77.1 | 1.06× faster |
| Array method: tolist | 3 elements | 100.2 | 92.2 | 1.09× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,346.4 | 1,224.4 | 1.10× faster |
| Arguments: array copy | 8 × 3, float64 | 110.0 | 100.0 | 1.10× faster |
| Arguments: asarray copy | 8 × 3, float64 | 100.0 | 90.0 | 1.11× faster |
| Arguments: array copy | 512 × 3, float64 | 100.0 | 90.0 | 1.11× faster |
| Array method: tolist | 1,024 elements | 11,564.0 | 10,073.0 | 1.15× faster |
| Array method: reshape | 1,024 elements | 136.9 | 119.2 | 1.15× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 49,764.0 | 43,199.5 | 1.15× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 55,597.0 | 48,236.0 | 1.15× faster |
| Array method: transpose | 1,024 elements | 168.5 | 146.0 | 1.15× faster |
| Array protocol: reversed | 3 int64 elements | 207.0 | 178.7 | 1.16× faster |
| Arguments: asarray copy | 512 × 3, float64 | 105.0 | 90.0 | 1.17× faster |
| Array method: transpose | 3 elements | 169.0 | 142.5 | 1.19× faster |
| Arguments: astype copy | 512 × 3, float64 | 110.0 | 90.0 | 1.22× faster |
| Array method: tolist.rows | 3 × 3 float64 | 155.0 | 124.5 | 1.24× faster |
| Array method: reshape | 3 elements | 136.9 | 108.6 | 1.26× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,542.1 | 1,221.3 | 1.26× faster |
| Array method: ravel | 1,024 elements | 98.5 | 76.8 | 1.28× faster |
| Array method: ravel | 3 elements | 98.2 | 76.4 | 1.29× faster |
| float64 | scalar 3 | 103.5 | 78.5 | 1.32× faster |
| float64 | scalar 1,024 | 104.0 | 78.5 | 1.32× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 400.0 | 300.0 | 1.33× faster |
| Arguments: astype copy | 8 × 3, float64 | 120.0 | 90.0 | 1.33× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 111.0 | 81.5 | 1.36× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 51,138.0 | 37,425.0 | 1.37× faster |
| iterable | 3 elements | 108.0 | 78.0 | 1.38× faster |
| iterable | 1,024 elements | 108.0 | 78.0 | 1.38× faster |
| zeros | 1,024 elements | 229.3 | 162.9 | 1.41× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 47,028.0 | 32,397.5 | 1.45× faster |
| divide | 3 elements | 242.6 | 165.8 | 1.46× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 5,795.0 | 3,950.0 | 1.47× faster |
| mod | 3 elements | 270.2 | 183.9 | 1.47× faster |
| true divide | 3 elements | 243.5 | 165.5 | 1.47× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,830.0 | 3,950.0 | 1.48× faster |
| remainder | 3 elements | 270.6 | 183.2 | 1.48× faster |
| zeros | 3 elements | 119.8 | 80.8 | 1.48× faster |
| nvarray | 1,024 elements | 229.7 | 154.2 | 1.49× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,200.0 | 800.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 300.0 | 200.0 | 1.50× faster |
| Arguments: empty like shape | 8 × 3, float64 | 270.0 | 180.0 | 1.50× faster |
| integer add | 1,024 elements, int64 | 472.8 | 314.8 | 1.50× faster |
| nvarray | 3 elements | 119.9 | 79.6 | 1.51× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,173.2 | 1,438.8 | 1.51× faster |
| empty | 3 elements | 120.2 | 79.3 | 1.52× faster |
| interp.periodic | 1,024 elements | 25,239.5 | 16,422.5 | 1.54× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,100.0 | 700.0 | 1.57× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,100.0 | 700.0 | 1.57× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 15,925.0 | 10,060.0 | 1.58× faster |
| integer operator.add | 1,024 elements, int64 | 484.2 | 303.7 | 1.59× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 800.0 | 500.0 | 1.60× faster |
| sqrt | 1,024 elements | 620.6 | 387.4 | 1.60× faster |
| abs | 1,024 elements | 417.5 | 260.4 | 1.60× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 15,730.0 | 9,770.0 | 1.61× faster |
| absolute | 1,024 elements | 416.9 | 258.7 | 1.61× faster |
| negative | 1,024 elements | 417.8 | 259.1 | 1.61× faster |
| trunc | 3 elements | 262.5 | 162.5 | 1.62× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 15,630.0 | 9,650.0 | 1.62× faster |
| integer add | 3 elements, int64 | 247.2 | 152.0 | 1.63× faster |
| ndim | 3 elements | 151.5 | 93.0 | 1.63× faster |
| floor divide | 3 elements | 270.6 | 165.0 | 1.64× faster |
| ndim | 1,024 elements | 152.0 | 92.0 | 1.65× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| integer minimum | 1,024 elements, int64 | 509.8 | 304.0 | 1.68× faster |
| empty | 1,024 elements | 141.4 | 84.0 | 1.68× faster |
| integer subtract | 3 elements, int64 | 246.7 | 145.9 | 1.69× faster |
| Array protocol: pickle | 1,024 int64 elements | 3,928.3 | 2,321.7 | 1.69× faster |
| integer maximum | 1,024 elements, int64 | 514.7 | 303.6 | 1.70× faster |
| integer multiply | 3 elements, int64 | 248.8 | 146.0 | 1.70× faster |
| Arguments: empty like shape | 512 × 3, float64 | 290.0 | 170.0 | 1.71× faster |
| left shift | 3 elements | 248.0 | 145.0 | 1.71× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,200.0 | 700.0 | 1.71× faster |
| frombuffer.writable | 1,024 elements | 157.0 | 91.0 | 1.73× faster |
| ones | 1,024 elements | 711.0 | 411.6 | 1.73× faster |
| array | 3 elements | 219.3 | 126.6 | 1.73× faster |
| integer not equal | 1,024 elements, int64 | 461.9 | 265.8 | 1.74× faster |
| logical not | 1,024 elements | 669.5 | 385.2 | 1.74× faster |
| right shift | 3 elements | 247.4 | 141.9 | 1.74× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 9,600.0 | 5,500.0 | 1.75× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,310.0 | 750.0 | 1.75× faster |
| empty like | 3 elements | 205.5 | 117.5 | 1.75× faster |
| Arguments: fromiter count | 8 Python integers | 490.0 | 280.0 | 1.75× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 9,300.0 | 5,300.0 | 1.75× faster |
| integer floor divide | 3 elements, int64 | 249.3 | 141.8 | 1.76× faster |
| integer power | 3 elements, int64 | 246.7 | 140.2 | 1.76× faster |
| fabs | 3 elements | 261.5 | 148.5 | 1.76× faster |
| integer pow | 3 elements, int64 | 246.6 | 140.0 | 1.76× faster |
| integer less | 1,024 elements, int64 | 436.8 | 247.8 | 1.76× faster |
| integer equal | 1,024 elements, int64 | 434.7 | 246.6 | 1.76× faster |
| integer subtract | 1,024 elements, int64 | 465.7 | 263.7 | 1.77× faster |
| 3D vector component-wise division | pre-existing rows | 258.4 | 145.9 | 1.77× faster |
| integer less equal | 1,024 elements, int64 | 435.9 | 245.4 | 1.78× faster |
| square | 3 elements | 255.0 | 143.5 | 1.78× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 800.0 | 450.0 | 1.78× faster |
| fromiter | 3 elements | 380.5 | 213.5 | 1.78× faster |
| Arguments: searchsorted right | 512 elements | 660.0 | 370.0 | 1.78× faster |
| integer greater | 1,024 elements, int64 | 439.9 | 246.3 | 1.79× faster |
| add | 1,024 elements | 483.8 | 269.2 | 1.80× faster |
| 2D vector component-wise division | pre-existing rows | 257.8 | 143.4 | 1.80× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 900.0 | 500.0 | 1.80× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 500.0 | 1.80× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 900.0 | 500.0 | 1.80× faster |
| bitwise and | 1,024 elements | 463.2 | 256.0 | 1.81× faster |
| Array method: prod | 1,024 elements | 1,683.0 | 930.0 | 1.81× faster |
| sinh | 3 elements | 262.0 | 144.5 | 1.81× faster |
| integer greater equal | 1,024 elements, int64 | 446.7 | 245.9 | 1.82× faster |
| bitwise or | 1,024 elements | 466.4 | 256.6 | 1.82× faster |
| Array protocol: unpickle | 3 int64 elements | 1,945.4 | 1,068.1 | 1.82× faster |
| subtract | 1,024 elements | 481.1 | 263.9 | 1.82× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 310.0 | 170.0 | 1.82× faster |
| bitwise xor | 1,024 elements | 464.5 | 254.4 | 1.83× faster |
| bitwise and | 3 elements | 248.6 | 136.0 | 1.83× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,355.0 | 740.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| floor divide | 1,024 elements | 7,500.0 | 4,090.9 | 1.83× faster |
| frombuffer.writable | 3 elements | 166.0 | 90.5 | 1.83× faster |
| multiply | 1,024 elements | 485.2 | 264.5 | 1.83× faster |
| integer equal | 3 elements, int64 | 247.5 | 134.9 | 1.83× faster |
| arcsinh | 3 elements | 269.5 | 146.5 | 1.84× faster |
| copysign | 1,024 elements | 712.5 | 387.0 | 1.84× faster |
| size | 1,024 elements | 180.5 | 98.0 | 1.84× faster |
| Array method: flatten | 3 elements | 163.8 | 88.8 | 1.84× faster |
| Array method: copy | 3 elements | 163.7 | 88.7 | 1.85× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,200.0 | 650.0 | 1.85× faster |
| bitwise xor | 3 elements | 249.5 | 135.0 | 1.85× faster |
| integer remainder | 3 elements, int64 | 248.2 | 134.2 | 1.85× faster |
| bitwise or | 3 elements | 250.2 | 135.2 | 1.85× faster |
| arctan | 3 elements | 263.0 | 142.0 | 1.85× faster |
| size | 3 elements | 181.0 | 97.5 | 1.86× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,600.0 | 1,400.0 | 1.86× faster |
| integer mod | 3 elements, int64 | 248.6 | 133.7 | 1.86× faster |
| trunc | 1,024 elements | 447.5 | 240.0 | 1.86× faster |
| radians | 3 elements | 226.6 | 121.4 | 1.87× faster |
| integer less | 3 elements, int64 | 248.1 | 132.8 | 1.87× faster |
| logical xor | 3 elements | 249.7 | 133.5 | 1.87× faster |
| unique: return counts | 512 elements | 7,200.0 | 3,840.0 | 1.88× faster |
| integer operator.not equal | 1,024 elements, int64 | 476.5 | 254.1 | 1.88× faster |
| nanmax | 1,024 elements, finite/NaN | 1,726.5 | 920.5 | 1.88× faster |
| rad2deg | 3 elements | 227.7 | 121.3 | 1.88× faster |
| integer less equal | 3 elements, int64 | 248.9 | 132.5 | 1.88× faster |
| deg2rad | 3 elements | 227.9 | 121.2 | 1.88× faster |
| frombuffer | 3 elements | 164.0 | 87.0 | 1.89× faster |
| arcsin | 3 elements | 264.0 | 140.0 | 1.89× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,550.0 | 1,350.0 | 1.89× faster |
| in-place floor divide | 1,024 elements | 1,700.0 | 900.0 | 1.89× faster |
| degrees | 3 elements | 227.7 | 120.5 | 1.89× faster |
| expm1 | 3 elements | 259.0 | 137.0 | 1.89× faster |
| integer greater equal | 3 elements, int64 | 250.8 | 132.6 | 1.89× faster |
| full | 1,024 elements | 666.5 | 352.0 | 1.89× faster |
| less | 3 elements | 254.6 | 134.4 | 1.89× faster |
| frombuffer | 1,024 elements | 164.0 | 86.5 | 1.90× faster |
| integer not equal | 3 elements, int64 | 249.7 | 131.7 | 1.90× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 570.0 | 300.0 | 1.90× faster |
| integer greater | 3 elements, int64 | 251.4 | 131.9 | 1.91× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,100.0 | 1,100.0 | 1.91× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,100.0 | 1,100.0 | 1.91× faster |
| equal | 3 elements | 256.7 | 134.4 | 1.91× faster |
| logical or | 3 elements | 253.6 | 132.6 | 1.91× faster |
| Array method: copy | 1,024 elements | 335.5 | 175.4 | 1.91× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,200.0 | 1,150.0 | 1.91× faster |
| isnan | 1,024 elements | 432.0 | 225.5 | 1.92× faster |
| true divide | 1,024 elements | 480.8 | 250.7 | 1.92× faster |
| integer operator.subtract | 1,024 elements, int64 | 479.8 | 250.1 | 1.92× faster |
| not equal | 3 elements | 255.6 | 133.2 | 1.92× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,800.0 | 5,100.0 | 1.92× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,500.0 | 1,300.0 | 1.92× faster |
| greater | 3 elements | 258.5 | 134.2 | 1.93× faster |
| Array method: flatten | 1,024 elements | 337.9 | 175.4 | 1.93× faster |
| integer operator.less equal | 1,024 elements, int64 | 448.9 | 233.0 | 1.93× faster |
| integer operator.equal | 1,024 elements, int64 | 450.0 | 233.5 | 1.93× faster |
| nanmin | 1,024 elements, finite/NaN | 1,774.5 | 920.0 | 1.93× faster |
| less equal | 3 elements | 256.9 | 133.1 | 1.93× faster |
| divide | 1,024 elements | 485.6 | 251.3 | 1.93× faster |
| expm1 | 1,024 elements | 2,952.5 | 1,527.5 | 1.93× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 900.0 | 465.0 | 1.94× faster |
| isscalar | 1,024 elements | 433.0 | 223.5 | 1.94× faster |
| integer operator.less | 1,024 elements, int64 | 452.6 | 233.5 | 1.94× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,500.0 | 4,900.0 | 1.94× faster |
| exp | 3 elements | 255.0 | 131.5 | 1.94× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,900.0 | 5,100.0 | 1.94× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 330.0 | 170.0 | 1.94× faster |
| greater equal | 3 elements | 257.8 | 132.8 | 1.94× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,100.0 | 5,200.0 | 1.94× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,200.0 | 5,250.0 | 1.94× faster |
| integer operator.greater | 1,024 elements, int64 | 458.8 | 236.1 | 1.94× faster |
| integer operator.add | 3 elements, int64 | 259.9 | 133.7 | 1.94× faster |
| integer operator.greater equal | 1,024 elements, int64 | 452.0 | 232.5 | 1.94× faster |
| isinf | 1,024 elements | 434.0 | 223.0 | 1.95× faster |
| log10 | 3 elements | 264.0 | 135.5 | 1.95× faster |
| log1p | 3 elements | 267.0 | 137.0 | 1.95× faster |
| arctan2 | 3 elements | 268.4 | 137.5 | 1.95× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,550.0 | 5,400.0 | 1.95× faster |
| divmod | 1,024 elements | 7,869.3 | 4,025.9 | 1.95× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,545.0 | 790.0 | 1.96× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,600.0 | 5,400.0 | 1.96× faster |
| Array method: astype | 3 elements | 201.8 | 102.7 | 1.96× faster |
| log | 3 elements | 252.5 | 128.5 | 1.96× faster |
| isscalar | 3 elements | 434.0 | 220.5 | 1.97× faster |
| log2 | 3 elements | 258.5 | 131.0 | 1.97× faster |
| logical and | 1,024 elements | 1,005.5 | 508.7 | 1.98× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,840.0 | 930.0 | 1.98× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,500.0 | 4,800.0 | 1.98× faster |
| right shift | 1,024 elements | 517.5 | 261.1 | 1.98× faster |
| maximum | 1,024 elements | 489.8 | 247.1 | 1.98× faster |
| minimum | 1,024 elements | 489.8 | 246.7 | 1.99× faster |
| integer multiply | 1,024 elements, int64 | 761.7 | 383.5 | 1.99× faster |
| square | 1,024 elements | 443.0 | 222.5 | 1.99× faster |
| operator.divmod | 3 elements | 561.9 | 281.8 | 1.99× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 483.7 | 242.3 | 2.00× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 484.3 | 242.5 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 600.0 | 300.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 1,250.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 8,400.0 | 4,200.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 500.0 | 250.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 400.0 | 200.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 400.0 | 200.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 400.0 | 200.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 400.0 | 200.0 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 900.0 | 450.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 800.0 | 400.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 800.0 | 400.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 800.0 | 400.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 800.0 | 400.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 600.0 | 300.0 | 2.00× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 900.0 | 450.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 400.0 | 200.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 400.0 | 200.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 300.0 | 150.0 | 2.00× faster |
| operator.xor | 1,024 elements | 483.5 | 241.6 | 2.00× faster |
| integer operator.subtract | 3 elements, int64 | 259.6 | 128.8 | 2.02× faster |
| fmax | 1,024 elements | 525.5 | 260.5 | 2.02× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 8,300.0 | 4,100.0 | 2.02× faster |
| integer divmod | 3 elements, int64 | 545.9 | 268.3 | 2.03× faster |
| integer operator.multiply | 3 elements, int64 | 261.9 | 128.5 | 2.04× faster |
| fmin | 1,024 elements | 529.5 | 259.5 | 2.04× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,940.0 | 950.0 | 2.04× faster |
| operator.floordiv | 3 elements | 259.9 | 127.2 | 2.04× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,250.0 | 1,100.0 | 2.05× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 6,750.0 | 3,300.0 | 2.05× faster |
| operator.left shift | 3 elements | 260.0 | 126.8 | 2.05× faster |
| full like | 1,024 elements | 809.0 | 393.5 | 2.06× faster |
| logical and | 3 elements | 253.4 | 122.8 | 2.06× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 11,350.0 | 5,500.0 | 2.06× faster |
| integer minimum | 3 elements, int64 | 248.2 | 120.2 | 2.06× faster |
| operator.right shift | 3 elements | 259.7 | 125.5 | 2.07× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 11,600.0 | 5,600.0 | 2.07× faster |
| left shift | 1,024 elements | 503.8 | 242.4 | 2.08× faster |
| Arguments: bincount weights | 512 elements | 1,060.0 | 510.0 | 2.08× faster |
| Array protocol: pickle | 3 int64 elements | 3,138.5 | 1,508.7 | 2.08× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 1,200.0 | 2.08× faster |
| linspace: dtype=float64 | 512 samples | 3,230.0 | 1,550.0 | 2.08× faster |
| isfinite | 1,024 elements | 428.5 | 205.5 | 2.09× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,300.0 | 1,100.0 | 2.09× faster |
| Arguments: astype dtype | 8 × 3, float64 | 230.0 | 110.0 | 2.09× faster |
| integer maximum | 3 elements, int64 | 248.0 | 118.3 | 2.10× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 6,500.0 | 3,100.0 | 2.10× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,050.0 | 500.0 | 2.10× faster |
| integer operator.power | 3 elements, int64 | 259.9 | 123.7 | 2.10× faster |
| hypot | 3 elements | 251.5 | 119.6 | 2.10× faster |
| signbit | 1,024 elements | 405.5 | 192.5 | 2.11× faster |
| fmin.different | 1,024 elements | 494.0 | 234.5 | 2.11× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 237.9 | 112.8 | 2.11× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,750.0 | 1,300.0 | 2.12× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,180.0 | 1,030.0 | 2.12× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,230.0 | 580.0 | 2.12× faster |
| integer operator.multiply | 1,024 elements, int64 | 777.6 | 366.5 | 2.12× faster |
| shape | 1,024 elements | 165.5 | 78.0 | 2.12× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 850.0 | 400.0 | 2.12× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 850.0 | 400.0 | 2.12× faster |
| count nonzero | 3 elements | 218.0 | 102.5 | 2.13× faster |
| shape | 3 elements | 166.0 | 78.0 | 2.13× faster |
| operator.right shift | 1,024 elements | 538.7 | 252.9 | 2.13× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,500.0 | 700.0 | 2.14× faster |
| Array method: max | 1,024 elements | 488.6 | 227.9 | 2.14× faster |
| copysign | 3 elements | 273.0 | 127.0 | 2.15× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 8,600.0 | 4,000.0 | 2.15× faster |
| where(condition): 2d | 8 × 2 | 430.0 | 200.0 | 2.15× faster |
| ones like | 1,024 elements | 944.5 | 439.0 | 2.15× faster |
| rint | 1,024 elements | 440.0 | 204.5 | 2.15× faster |
| rint | 3 elements | 252.0 | 117.0 | 2.15× faster |
| integer operator.bitwise or | 3 elements, int64 | 261.8 | 121.2 | 2.16× faster |
| tan | 1,024 elements | 3,712.2 | 1,716.2 | 2.16× faster |
| result type | 3 elements | 143.2 | 66.1 | 2.17× faster |
| result type | 1,024 elements | 143.2 | 66.1 | 2.17× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 650.0 | 300.0 | 2.17× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,600.0 | 1,200.0 | 2.17× faster |
| where(condition): 1d | 8 elements | 260.0 | 120.0 | 2.17× faster |
| isfinite | 3 elements | 252.5 | 116.5 | 2.17× faster |
| arccos | 3 elements | 237.2 | 109.4 | 2.17× faster |
| Array method: min | 1,024 elements | 489.6 | 225.6 | 2.17× faster |
| integer operator.bitwise and | 3 elements, int64 | 261.7 | 120.3 | 2.18× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,400.0 | 1,100.0 | 2.18× faster |
| Arguments: transpose axes | 8 × 3, float64 | 360.0 | 165.0 | 2.18× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,970.0 | 1,360.0 | 2.18× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 8,300.0 | 3,800.0 | 2.18× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,350.0 | 2,900.0 | 2.19× faster |
| maximum | 3 elements | 253.1 | 115.5 | 2.19× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,850.0 | 1,300.0 | 2.19× faster |
| exp | 1,024 elements | 2,302.0 | 1,049.5 | 2.19× faster |
| tan | 3 elements | 234.7 | 106.9 | 2.20× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,200.0 | 1,000.0 | 2.20× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 330.0 | 150.0 | 2.20× faster |
| minimum | 3 elements | 254.1 | 115.4 | 2.20× faster |
| where(condition): 1d | 512 elements | 1,145.0 | 520.0 | 2.20× faster |
| operator.xor | 3 elements | 262.0 | 118.8 | 2.21× faster |
| signbit | 3 elements | 256.0 | 116.0 | 2.21× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 950.0 | 2.21× faster |
| sin | 3 elements | 237.9 | 107.6 | 2.21× faster |
| isinf | 3 elements | 255.5 | 115.5 | 2.21× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 1,400.0 | 2.21× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 620.0 | 280.0 | 2.21× faster |
| integer operator.remainder | 3 elements, int64 | 264.0 | 118.9 | 2.22× faster |
| operator.left shift | 1,024 elements | 520.3 | 234.1 | 2.22× faster |
| cos | 3 elements | 231.7 | 104.1 | 2.23× faster |
| integer operator.greater | 3 elements, int64 | 266.5 | 119.4 | 2.23× faster |
| isnan | 3 elements | 261.5 | 117.0 | 2.24× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,800.0 | 1,700.0 | 2.24× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,800.0 | 1,700.0 | 2.24× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,010.0 | 450.0 | 2.24× faster |
| squeeze | 1 × 16 × 64 | 241.5 | 107.5 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 899.9 | 400.0 | 2.25× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| Arguments: transpose axes | 512 × 3, float64 | 360.0 | 160.0 | 2.25× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 990.0 | 440.0 | 2.25× faster |
| integer abs | 1,024 elements, int64 | 424.8 | 188.7 | 2.25× faster |
| integer operator.equal | 3 elements, int64 | 263.9 | 117.2 | 2.25× faster |
| integer absolute | 1,024 elements, int64 | 425.7 | 188.9 | 2.25× faster |
| integer negative | 3 elements, int64 | 228.5 | 101.3 | 2.26× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 745.0 | 330.0 | 2.26× faster |
| integer operator.not equal | 3 elements, int64 | 263.4 | 116.6 | 2.26× faster |
| not equal | 1,024 elements | 587.8 | 260.1 | 2.26× faster |
| fmax | 3 elements | 280.5 | 124.0 | 2.26× faster |
| integer negative | 1,024 elements, int64 | 412.9 | 182.5 | 2.26× faster |
| integer operator.less equal | 3 elements, int64 | 264.4 | 116.7 | 2.27× faster |
| fmin | 3 elements | 280.0 | 123.5 | 2.27× faster |
| integer operator.less | 3 elements, int64 | 264.2 | 116.5 | 2.27× faster |
| arctan | 1,024 elements | 3,584.0 | 1,580.0 | 2.27× faster |
| copy | 1,024 elements | 501.5 | 221.0 | 2.27× faster |
| round.decimals | 3 elements | 1,452.0 | 639.0 | 2.27× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 330.0 | 145.0 | 2.28× faster |
| ceil | 1,024 elements | 413.3 | 181.2 | 2.28× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 365.0 | 160.0 | 2.28× faster |
| invert | 3 elements | 229.6 | 100.5 | 2.28× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 800.0 | 350.0 | 2.29× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 800.0 | 350.0 | 2.29× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,600.0 | 699.9 | 2.29× faster |
| integer operator.greater equal | 3 elements, int64 | 267.1 | 116.7 | 2.29× faster |
| around.decimals | 3 elements | 1,487.0 | 648.5 | 2.29× faster |
| Arguments: interp period | 512 elements | 10,695.0 | 4,660.0 | 2.30× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 1,350.0 | 2.30× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,300.0 | 1,000.0 | 2.30× faster |
| concatenate | 3 elements | 425.5 | 185.0 | 2.30× faster |
| integer abs | 3 elements, int64 | 233.3 | 101.3 | 2.30× faster |
| bitwise not | 3 elements | 231.7 | 100.6 | 2.30× faster |
| bitwise invert | 3 elements | 233.1 | 101.1 | 2.31× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 1,300.0 | 2.31× faster |
| cos | 1,024 elements | 2,839.9 | 1,226.5 | 2.32× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,020.0 | 440.0 | 2.32× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 12,300.0 | 5,300.0 | 2.32× faster |
| linspace: retstep=True | 512 samples | 3,030.0 | 1,305.0 | 2.32× faster |
| less equal | 1,024 elements | 586.5 | 252.4 | 2.32× faster |
| bitwise invert | 1,024 elements | 422.2 | 181.5 | 2.33× faster |
| sign | 3 elements | 235.5 | 101.2 | 2.33× faster |
| integer absolute | 3 elements, int64 | 233.0 | 100.1 | 2.33× faster |
| floor | 1,024 elements | 419.7 | 180.1 | 2.33× faster |
| bitwise not | 1,024 elements | 423.0 | 181.5 | 2.33× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 700.0 | 300.0 | 2.33× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 700.0 | 300.0 | 2.33× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 700.0 | 300.0 | 2.33× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 700.0 | 300.0 | 2.33× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 900.0 | 2.33× faster |
| in-place bitwise xor | 1,024 elements | 700.0 | 299.9 | 2.33× faster |
| integer positive | 1,024 elements, int64 | 424.7 | 181.9 | 2.33× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,200.0 | 4,350.0 | 2.34× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,700.0 | 1,150.0 | 2.35× faster |
| indices | 32 × 32 | 2,301.0 | 978.0 | 2.35× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,650.0 | 2,400.0 | 2.35× faster |
| integer positive | 3 elements, int64 | 229.3 | 97.4 | 2.35× faster |
| invert | 1,024 elements | 428.4 | 181.5 | 2.36× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,700.0 | 4,100.0 | 2.37× faster |
| around.decimals | 1,024 elements | 2,109.0 | 891.0 | 2.37× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 11,600.0 | 4,900.0 | 2.37× faster |
| copy | 3 elements | 312.5 | 132.0 | 2.37× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,700.0 | 2,400.0 | 2.38× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,700.0 | 2,400.0 | 2.38× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,700.0 | 2,400.0 | 2.38× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,900.0 | 800.0 | 2.38× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,900.0 | 800.0 | 2.38× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,150.0 | 5,100.0 | 2.38× faster |
| prod | 1,024 elements | 2,123.0 | 891.0 | 2.38× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 11,200.0 | 4,700.0 | 2.38× faster |
| bool | scalar 3 | 183.5 | 77.0 | 2.38× faster |
| positive | 3 elements | 232.6 | 97.5 | 2.39× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,150.0 | 4,250.0 | 2.39× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,150.0 | 900.0 | 2.39× faster |
| bool | scalar 1,024 | 184.0 | 77.0 | 2.39× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,500.0 | 4,800.0 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 600.0 | 250.0 | 2.40× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,500.0 | 6,450.0 | 2.40× faster |
| Array method: all | 1,024 elements | 1,130.7 | 470.3 | 2.40× faster |
| integer operator.absolute | 1,024 elements, int64 | 430.8 | 179.0 | 2.41× faster |
| Arguments: tobytes order | 8 × 3, float64 | 265.0 | 110.0 | 2.41× faster |
| pow | 1,024 elements | 6,829.6 | 2,834.0 | 2.41× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 9,400.0 | 3,900.0 | 2.41× faster |
| power | 1,024 elements | 6,825.9 | 2,830.9 | 2.41× faster |
| arccos | 1,024 elements | 4,260.6 | 1,766.9 | 2.41× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,200.0 | 6,300.0 | 2.41× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,100.0 | 4,600.0 | 2.41× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,000.0 | 6,200.0 | 2.42× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 15,000.0 | 6,200.0 | 2.42× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 15,500.0 | 6,400.0 | 2.42× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,500.0 | 6,400.0 | 2.42× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,800.0 | 2,800.0 | 2.43× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 850.0 | 350.0 | 2.43× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 15,550.0 | 6,400.0 | 2.43× faster |
| equal | 1,024 elements | 590.1 | 242.3 | 2.44× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 15,100.0 | 6,200.0 | 2.44× faster |
| greater equal | 1,024 elements | 590.2 | 242.2 | 2.44× faster |
| integer operator.negative | 1,024 elements, int64 | 426.4 | 174.7 | 2.44× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,200.0 | 900.0 | 2.44× faster |
| less | 1,024 elements | 589.5 | 241.1 | 2.45× faster |
| 3D vector absolute value | pre-existing rows | 233.8 | 95.6 | 2.45× faster |
| Arguments: index range | 512 × 3, float64 | 17,100.0 | 6,990.0 | 2.45× faster |
| operator.divmod | 1,024 elements | 1,938.5 | 792.3 | 2.45× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,500.0 | 4,700.0 | 2.45× faster |
| greater | 1,024 elements | 588.6 | 240.4 | 2.45× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,800.0 | 4,000.0 | 2.45× faster |
| absolute | 3 elements | 234.4 | 95.6 | 2.45× faster |
| arcsin | 1,024 elements | 4,217.0 | 1,719.5 | 2.45× faster |
| round.decimals | 1,024 elements | 2,159.5 | 880.5 | 2.45× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,700.0 | 1,100.0 | 2.45× faster |
| isclose | 1,024 elements | 10,503.5 | 4,279.0 | 2.45× faster |
| unravel index | 3 elements | 491.0 | 200.0 | 2.45× faster |
| bincount | 3 elements | 260.5 | 106.0 | 2.46× faster |
| linspace: dtype=bool | 512 samples | 3,690.0 | 1,500.0 | 2.46× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,010.0 | 410.0 | 2.46× faster |
| Arguments: bincount weights | 8 elements | 370.0 | 150.0 | 2.47× faster |
| 2D vector absolute value | pre-existing rows | 233.1 | 94.4 | 2.47× faster |
| abs | 3 elements | 234.1 | 94.8 | 2.47× faster |
| where | 1,024 elements | 1,087.6 | 439.4 | 2.48× faster |
| arange | 1,024 elements | 447.2 | 180.6 | 2.48× faster |
| reshape | 1,024 elements | 446.5 | 180.0 | 2.48× faster |
| sqrt | 3 elements | 228.0 | 91.8 | 2.48× faster |
| negative | 3 elements | 233.8 | 93.9 | 2.49× faster |
| power | 3 elements | 269.1 | 107.9 | 2.49× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,270.0 | 910.0 | 2.49× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 800.0 | 2.50× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 500.0 | 200.0 | 2.50× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 500.0 | 200.0 | 2.50× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 200.0 | 2.50× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 750.0 | 300.0 | 2.50× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 500.0 | 200.0 | 2.50× faster |
| in-place mod | 3 elements | 500.0 | 200.0 | 2.50× faster |
| in-place bitwise and | 3 elements | 500.0 | 200.0 | 2.50× faster |
| pow | 3 elements | 270.2 | 107.9 | 2.50× faster |
| integer operator.positive | 1,024 elements, int64 | 434.8 | 173.0 | 2.51× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 9,150.0 | 3,600.0 | 2.54× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,800.0 | 1,100.0 | 2.55× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 560.0 | 220.0 | 2.55× faster |
| atleast 1d | 3 elements | 225.5 | 88.5 | 2.55× faster |
| transpose | 1 × 3 | 276.5 | 108.5 | 2.55× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,500.0 | 4,500.0 | 2.56× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 900.0 | 2.56× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,300.0 | 899.9 | 2.56× faster |
| ceil | 3 elements | 230.1 | 89.9 | 2.56× faster |
| mod | 1,024 elements | 7,492.2 | 2,926.9 | 2.56× faster |
| integer divmod | 1,024 elements, int64 | 1,918.7 | 748.8 | 2.56× faster |
| remainder | 1,024 elements | 7,489.6 | 2,919.1 | 2.57× faster |
| integer operator.invert | 1,024 elements, int64 | 434.1 | 169.0 | 2.57× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 350.0 | 2.57× faster |
| normalize | 1,024 elements | 1,886.6 | 733.3 | 2.57× faster |
| add | 3 elements | 249.3 | 96.9 | 2.57× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,530.0 | 980.0 | 2.58× faster |
| fmin.different | 3 elements | 257.0 | 99.0 | 2.60× faster |
| atleast 1d | 1,024 elements | 228.5 | 88.0 | 2.60× faster |
| allclose | 1,024 elements | 11,705.0 | 4,503.5 | 2.60× faster |
| column stack | 1,024 elements | 2,297.0 | 883.5 | 2.60× faster |
| concatenate | 1,024 elements | 947.0 | 363.5 | 2.61× faster |
| linspace: dtype=int64 | 512 samples | 4,040.0 | 1,550.0 | 2.61× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,800.0 | 2,600.0 | 2.62× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,400.0 | 1,300.0 | 2.62× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,400.0 | 1,300.0 | 2.62× faster |
| integer operator.negative | 3 elements, int64 | 240.1 | 91.8 | 2.62× faster |
| integer pow | 1,024 elements, int64 | 1,292.5 | 494.1 | 2.62× faster |
| reshape | 3 elements | 441.5 | 168.5 | 2.62× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,050.0 | 400.0 | 2.62× faster |
| transpose | 16 × 64 | 283.5 | 108.0 | 2.62× faster |
| floor | 3 elements | 231.8 | 88.3 | 2.63× faster |
| integer operator.absolute | 3 elements, int64 | 238.4 | 90.8 | 2.63× faster |
| int64 | scalar 1,024 | 197.0 | 75.0 | 2.63× faster |
| integer power | 1,024 elements, int64 | 1,293.4 | 491.8 | 2.63× faster |
| intp | scalar 1,024 | 198.0 | 75.0 | 2.64× faster |
| Array method: min | 3 elements | 371.0 | 140.1 | 2.65× faster |
| arange | 3 elements | 256.6 | 96.7 | 2.65× faster |
| logical not | 3 elements | 231.4 | 87.2 | 2.65× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 303.0 | 114.0 | 2.66× faster |
| integer operator.invert | 3 elements, int64 | 243.8 | 91.5 | 2.66× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 799.9 | 300.0 | 2.67× faster |
| variable-count repeat | 8 elements, float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| variable-count repeat | 8 elements, int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 800.0 | 300.0 | 2.67× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,800.0 | 1,800.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,400.0 | 2,400.0 | 2.67× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,400.0 | 2,400.0 | 2.67× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,400.0 | 2,400.0 | 2.67× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 800.0 | 300.0 | 2.67× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 800.0 | 300.0 | 2.67× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 800.0 | 300.0 | 2.67× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 800.0 | 300.0 | 2.67× faster |
| in-place power | 1,024 elements | 800.0 | 300.0 | 2.67× faster |
| Arguments: tobytes order | 512 × 3, float64 | 960.0 | 360.0 | 2.67× faster |
| integer operator.positive | 3 elements, int64 | 237.0 | 88.7 | 2.67× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 15,100.0 | 5,650.0 | 2.67× faster |
| subtract | 3 elements | 249.5 | 93.2 | 2.68× faster |
| multiply | 3 elements | 249.1 | 92.9 | 2.68× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,900.0 | 2,200.0 | 2.68× faster |
| frombuffer.offset | 1,024 elements | 329.0 | 122.5 | 2.69× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,150.0 | 800.0 | 2.69× faster |
| integer floor divide | 1,024 elements, int64 | 1,394.0 | 518.6 | 2.69× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 14,800.0 | 5,500.0 | 2.69× faster |
| Arguments: reshape copy | 512 × 3, float64 | 970.0 | 360.0 | 2.69× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 14,300.0 | 5,300.0 | 2.70× faster |
| sinh | 1,024 elements | 4,923.0 | 1,823.5 | 2.70× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,750.0 | 2,500.0 | 2.70× faster |
| variable-count repeat | 512 elements, float64, reversed | 11,100.0 | 4,100.0 | 2.71× faster |
| operator.floordiv | 1,024 elements | 1,411.0 | 520.6 | 2.71× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 1,900.0 | 700.0 | 2.71× faster |
| Array method: max | 3 elements | 374.6 | 138.0 | 2.71× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 699.9 | 2.71× faster |
| frombuffer.offset | 3 elements | 334.5 | 123.0 | 2.72× faster |
| intp | scalar 3 | 204.5 | 75.0 | 2.73× faster |
| int64 | scalar 3 | 206.5 | 75.5 | 2.74× faster |
| 2D vector unary plus | pre-existing rows | 243.6 | 88.9 | 2.74× faster |
| integer operator.power | 1,024 elements, int64 | 1,305.4 | 476.0 | 2.74× faster |
| where(condition): 2d | 512 × 2 | 4,230.0 | 1,540.0 | 2.75× faster |
| 3D vector unary plus | pre-existing rows | 243.5 | 88.6 | 2.75× faster |
| variable-count repeat | 512 elements, int64, reversed | 11,000.0 | 4,000.0 | 2.75× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,200.0 | 800.0 | 2.75× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,100.0 | 400.0 | 2.75× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,200.0 | 800.0 | 2.75× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 550.0 | 200.0 | 2.75× faster |
| nonzero | 3 elements | 392.5 | 142.5 | 2.75× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 15,800.0 | 5,700.0 | 2.77× faster |
| Array method: sum | 1,024 elements | 567.3 | 204.6 | 2.77× faster |
| integer remainder | 1,024 elements, int64 | 1,392.5 | 501.4 | 2.78× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,500.0 | 900.0 | 2.78× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 9,200.0 | 3,300.0 | 2.79× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,600.0 | 3,800.0 | 2.79× faster |
| integer mod | 1,024 elements, int64 | 1,395.0 | 500.0 | 2.79× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,000.0 | 2,150.0 | 2.79× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,750.0 | 1,700.0 | 2.79× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 9,100.0 | 3,250.0 | 2.80× faster |
| 2D vector addition | indexed row, tuple as right operand | 505.5 | 180.4 | 2.80× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 503.4 | 179.6 | 2.80× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 15,700.0 | 5,600.0 | 2.80× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,900.0 | 2,100.0 | 2.81× faster |
| linspace: endpoint=False | 512 samples | 2,815.0 | 1,000.0 | 2.81× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,700.0 | 3,800.0 | 2.82× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,408.1 | 499.8 | 2.82× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,800.0 | 5,600.0 | 2.82× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,800.0 | 5,600.0 | 2.82× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 850.0 | 300.0 | 2.83× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 850.0 | 300.0 | 2.83× faster |
| Array method: prod | 3 elements | 459.0 | 162.0 | 2.83× faster |
| sign | 1,024 elements | 947.5 | 333.6 | 2.84× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,240.0 | 1,140.0 | 2.84× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 14,100.0 | 4,950.0 | 2.85× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,700.0 | 2,000.0 | 2.85× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 504.8 | 177.1 | 2.85× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,400.0 | 5,400.0 | 2.85× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,000.0 | 2,100.0 | 2.86× faster |
| unravel index | 1,024 elements | 1,943.0 | 680.0 | 2.86× faster |
| matmul | 1,024 elements | 894.0 | 312.7 | 2.86× faster |
| divmod | 3 elements | 571.5 | 199.8 | 2.86× faster |
| fliplr | 1,024 elements | 262.0 | 91.5 | 2.86× faster |
| atleast 2d | 3 elements | 391.0 | 136.5 | 2.86× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,350.0 | 820.0 | 2.87× faster |
| array equiv | 3 elements | 1,027.5 | 358.5 | 2.87× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 511.2 | 178.3 | 2.87× faster |
| 2D vector negation | pre-existing rows | 245.1 | 85.4 | 2.87× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,300.0 | 800.0 | 2.88× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,300.0 | 800.0 | 2.88× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,300.0 | 800.0 | 2.88× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,900.0 | 2,400.0 | 2.88× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 800.0 | 2.88× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,300.0 | 800.0 | 2.88× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 511.7 | 177.5 | 2.88× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 15,300.0 | 5,300.0 | 2.89× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 15,300.0 | 5,300.0 | 2.89× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,600.0 | 900.0 | 2.89× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,600.0 | 899.9 | 2.89× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,950.0 | 2,400.0 | 2.90× faster |
| fliplr | 3 elements | 266.5 | 92.0 | 2.90× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,500.0 | 5,350.0 | 2.90× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 529.9 | 182.8 | 2.90× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,800.0 | 2,000.0 | 2.90× faster |
| atleast 2d | 1,024 elements | 397.5 | 137.0 | 2.90× faster |
| log2 | 1,024 elements | 3,119.5 | 1,074.0 | 2.90× faster |
| array equal | 3 elements | 891.5 | 306.5 | 2.91× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 524.2 | 180.1 | 2.91× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,850.0 | 2,350.0 | 2.91× faster |
| log | 1,024 elements | 3,136.0 | 1,075.0 | 2.92× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 528.9 | 181.2 | 2.92× faster |
| 3D vector negation | pre-existing rows | 251.1 | 86.0 | 2.92× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,050.0 | 700.0 | 2.93× faster |
| Arguments: index range | 8 × 3, float64 | 1,230.0 | 420.0 | 2.93× faster |
| outer | 1,024 elements | 7,164.0 | 2,445.5 | 2.93× faster |
| 3D vector addition | indexed row, tuple as right operand | 535.1 | 182.2 | 2.94× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,350.0 | 800.0 | 2.94× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,000.0 | 1,700.0 | 2.94× faster |
| 2D vector addition | indexed row, tuple as left operand | 514.7 | 174.8 | 2.94× faster |
| sort | 1,024 elements, non-monotonic, repeated | 11,334.5 | 3,846.5 | 2.95× faster |
| linalg.norm | 1,024 elements | 1,211.1 | 410.2 | 2.95× faster |
| Arguments: var ddof | 512 × 3, float64 | 13,265.0 | 4,490.0 | 2.95× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 507.2 | 171.4 | 2.96× faster |
| Arguments: var correction | 512 × 3, float64 | 13,245.0 | 4,470.0 | 2.96× faster |
| 3D vector addition | indexed row, tuple as left operand | 523.4 | 176.6 | 2.96× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 8,900.0 | 3,000.0 | 2.97× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 8,900.0 | 3,000.0 | 2.97× faster |
| Arguments: var dtype | 512 × 3, float64 | 13,205.0 | 4,450.0 | 2.97× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 920.0 | 310.0 | 2.97× faster |
| log1p | 1,024 elements | 4,857.5 | 1,636.5 | 2.97× faster |
| Array method: astype | 1,024 elements | 617.2 | 207.4 | 2.98× faster |
| diag | 32 elements | 975.5 | 326.5 | 2.99× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 509.6 | 170.5 | 2.99× faster |
| clip | 1,024 elements | 1,911.0 | 637.2 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 899.9 | 300.0 | 3.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 600.0 | 200.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,400.0 | 800.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,400.0 | 800.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,450.0 | 2,150.0 | 3.00× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,900.0 | 2,300.0 | 3.00× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,400.0 | 800.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 600.0 | 200.0 | 3.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 600.0 | 200.0 | 3.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 600.0 | 200.0 | 3.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 600.0 | 200.0 | 3.00× faster |
| in-place power | 3 elements | 300.0 | 100.0 | 3.00× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,600.1 | 2,200.0 | 3.00× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 535.6 | 178.4 | 3.00× faster |
| logical or | 1,024 elements | 1,005.8 | 334.5 | 3.01× faster |
| 3D vector addition | pre-existing rows | 262.3 | 87.2 | 3.01× faster |
| diagonal | 1 × 3 | 472.5 | 157.0 | 3.01× faster |
| arctan2 | 1,024 elements | 8,656.0 | 2,871.1 | 3.01× faster |
| squeeze | 1 × 3 | 249.0 | 82.5 | 3.02× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,800.0 | 2,250.0 | 3.02× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,500.0 | 2,150.0 | 3.02× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,060.0 | 350.0 | 3.03× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,000.0 | 1,650.0 | 3.03× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 528.0 | 174.2 | 3.03× faster |
| flip | 1,024 elements | 338.5 | 111.5 | 3.04× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,840.0 | 605.0 | 3.04× faster |
| diagonal | 32 × 32 | 476.0 | 156.5 | 3.04× faster |
| Arguments: reshape copy | 8 × 3, float64 | 700.0 | 230.0 | 3.04× faster |
| flip | 3 elements | 343.0 | 112.5 | 3.05× faster |
| Array method: any | 3 elements | 726.0 | 238.0 | 3.05× faster |
| 2D vector addition | pre-existing rows | 261.6 | 85.7 | 3.05× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,600.0 | 850.0 | 3.06× faster |
| squared distance | 1,024 elements | 1,337.7 | 437.3 | 3.06× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 529.5 | 172.4 | 3.07× faster |
| 2D vector subtraction | existing row, tuple as right operand | 416.6 | 135.4 | 3.08× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,850.0 | 1,900.0 | 3.08× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 13,100.0 | 4,250.0 | 3.08× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 412.7 | 133.5 | 3.09× faster |
| 2D vector addition | existing row, tuple as right operand | 421.1 | 136.2 | 3.09× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,825.0 | 590.0 | 3.09× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 13,000.0 | 4,200.0 | 3.10× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 1,000.0 | 3.10× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,100.0 | 1,000.0 | 3.10× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,900.0 | 1,900.0 | 3.11× faster |
| array equiv | 1,024 elements | 1,463.5 | 470.5 | 3.11× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,800.0 | 4,100.0 | 3.12× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 412.8 | 132.1 | 3.12× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,250.0 | 720.0 | 3.12× faster |
| random.rand | 1,024 elements | 3,788.0 | 1,212.0 | 3.13× faster |
| array equal | 1,024 elements | 1,306.0 | 417.5 | 3.13× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,600.0 | 1,150.0 | 3.13× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,950.0 | 1,900.0 | 3.13× faster |
| logical xor | 1,024 elements | 912.4 | 291.3 | 3.13× faster |
| 2D vector addition | existing row, tuple as left operand | 414.4 | 132.2 | 3.13× faster |
| 3D vector component-wise multiplication | pre-existing rows | 261.3 | 83.2 | 3.14× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 700.0 | 3.14× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 700.0 | 3.14× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 700.0 | 3.14× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,000.0 | 1,900.0 | 3.16× faster |
| count nonzero | 1,024 elements | 578.0 | 183.0 | 3.16× faster |
| 2D vector subtraction | existing row, tuple as left operand | 423.6 | 134.1 | 3.16× faster |
| sort | 3 elements, non-monotonic | 589.5 | 186.5 | 3.16× faster |
| column stack | 3 elements | 1,250.5 | 395.5 | 3.16× faster |
| 3D vector subtraction | pre-existing rows | 265.6 | 83.9 | 3.17× faster |
| variable-count repeat | 8 elements, float64, reversed | 950.0 | 300.0 | 3.17× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| random.rand | 3 elements | 385.5 | 121.5 | 3.17× faster |
| 2D vector component-wise multiplication | pre-existing rows | 260.1 | 81.9 | 3.18× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 408.3 | 128.5 | 3.18× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,320.0 | 730.0 | 3.18× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 13,200.0 | 4,150.0 | 3.18× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,000.0 | 2,200.0 | 3.18× faster |
| 2D vector subtraction | pre-existing rows | 263.0 | 82.6 | 3.18× faster |
| 3D vector subtraction | existing row, tuple as right operand | 439.3 | 137.6 | 3.19× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,220.0 | 695.0 | 3.19× faster |
| diag | 3 elements | 754.0 | 236.0 | 3.19× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 800.0 | 250.0 | 3.20× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,050.0 | 2,200.0 | 3.20× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,260.0 | 705.0 | 3.21× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 20,200.0 | 6,300.0 | 3.21× faster |
| 3D vector addition | existing row, tuple as right operand | 438.7 | 136.8 | 3.21× faster |
| Arguments: std correction | 512 × 3, float64 | 13,805.0 | 4,300.0 | 3.21× faster |
| Arguments: std dtype | 512 × 3, float64 | 13,850.0 | 4,310.0 | 3.21× faster |
| Arguments: fromiter count | 512 Python integers | 7,030.0 | 2,180.0 | 3.22× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 12,900.0 | 4,000.0 | 3.23× faster |
| eye | 32 × 32 | 1,029.0 | 319.0 | 3.23× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 438.3 | 135.8 | 3.23× faster |
| vstack | 1,024 elements | 1,945.5 | 601.5 | 3.23× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,570.0 | 485.0 | 3.24× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,400.0 | 1,050.0 | 3.24× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 12,800.0 | 3,950.0 | 3.24× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,525.0 | 470.0 | 3.24× faster |
| Arguments: std ddof | 512 × 3, float64 | 13,985.0 | 4,310.0 | 3.24× faster |
| matmul | 3 elements | 466.3 | 143.7 | 3.24× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 13,000.0 | 4,000.0 | 3.25× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,600.0 | 800.0 | 3.25× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 650.0 | 200.0 | 3.25× faster |
| determinant | 32 × 32 | 6,328.7 | 1,946.6 | 3.25× faster |
| integer divide | 3 elements, int64 | 523.2 | 160.3 | 3.26× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 438.8 | 134.3 | 3.27× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,400.0 | 1,345.0 | 3.27× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,600.0 | 1,100.0 | 3.27× faster |
| 3D vector addition | existing row, tuple as left operand | 436.4 | 133.3 | 3.27× faster |
| 3D vector subtraction | existing row, tuple as left operand | 444.1 | 135.6 | 3.28× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 20,000.0 | 6,100.0 | 3.28× faster |
| linalg.det | 32 × 32 | 6,331.6 | 1,929.0 | 3.28× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,900.0 | 2,100.0 | 3.29× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 419.1 | 127.5 | 3.29× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 5,600.0 | 1,700.0 | 3.29× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 13,200.0 | 4,000.0 | 3.30× faster |
| integer true divide | 3 elements, int64 | 529.6 | 160.4 | 3.30× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,950.0 | 2,100.0 | 3.31× faster |
| Arguments: unique equal nan | 512 elements | 7,695.0 | 2,320.0 | 3.32× faster |
| Arguments: index tuple | 8 × 3, float64 | 930.0 | 280.0 | 3.32× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,650.0 | 1,700.0 | 3.32× faster |
| operator.matmul | 1,024 elements | 919.0 | 276.5 | 3.32× faster |
| vstack | 3 elements | 1,323.5 | 398.0 | 3.33× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,020.0 | 2,110.0 | 3.33× faster |
| fromiter | 1,024 elements | 13,603.0 | 4,087.5 | 3.33× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,330.0 | 700.0 | 3.33× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,000.0 | 300.0 | 3.33× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 900.0 | 3.33× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 450.0 | 3.33× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 13,000.0 | 3,900.0 | 3.33× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 13,000.0 | 3,900.0 | 3.33× faster |
| in-place floor divide | 3 elements | 500.0 | 150.0 | 3.33× faster |
| trace | 32 × 32 | 710.0 | 213.0 | 3.33× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 434.0 | 129.7 | 3.35× faster |
| repeat | 1,024 elements | 1,707.0 | 508.5 | 3.36× faster |
| Arguments: searchsorted right | 8 elements | 640.0 | 190.0 | 3.37× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,870.0 | 555.0 | 3.37× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,050.0 | 1,200.0 | 3.38× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,700.0 | 800.0 | 3.38× faster |
| cumprod | 1,024 elements | 4,283.5 | 1,268.0 | 3.38× faster |
| dot | 1,024 elements | 811.0 | 240.0 | 3.38× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 5,600.0 | 1,650.0 | 3.39× faster |
| random.uniform | 1,024 elements | 4,591.5 | 1,352.5 | 3.39× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 442.3 | 130.1 | 3.40× faster |
| in-place mod | 1,024 elements | 1,700.0 | 500.0 | 3.40× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,400.0 | 700.0 | 3.43× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 900.0 | 3.44× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 900.0 | 3.44× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,100.0 | 900.0 | 3.44× faster |
| Arguments: index tuple | 512 × 3, float64 | 930.0 | 270.0 | 3.44× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,800.0 | 1,100.0 | 3.45× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,700.0 | 1,650.0 | 3.45× faster |
| eye | 2 × 2 | 744.5 | 215.0 | 3.46× faster |
| inner | 1,024 elements | 952.5 | 275.0 | 3.46× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,250.0 | 360.0 | 3.47× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 13,200.0 | 3,800.0 | 3.47× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,220.0 | 1,210.0 | 3.49× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,800.0 | 800.0 | 3.50× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,150.0 | 900.0 | 3.50× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,600.0 | 1,600.0 | 3.50× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 13,300.0 | 3,800.0 | 3.50× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 700.0 | 200.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 700.0 | 200.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 700.0 | 200.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 700.0 | 200.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 700.0 | 200.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 700.0 | 200.0 | 3.50× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,800.0 | 800.0 | 3.50× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 700.0 | 200.0 | 3.50× faster |
| in-place bitwise and | 1,024 elements | 700.0 | 200.0 | 3.50× faster |
| in-place bitwise or | 1,024 elements | 700.0 | 200.0 | 3.50× faster |
| in-place left shift | 1,024 elements | 700.0 | 200.0 | 3.50× faster |
| in-place right shift | 1,024 elements | 700.0 | 200.0 | 3.50× faster |
| Arguments: take clip | 8 × 3, float64 | 700.0 | 200.0 | 3.50× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 850.0 | 3.53× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,000.0 | 850.0 | 3.53× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,000.0 | 850.0 | 3.53× faster |
| positive | 1,024 elements | 639.8 | 181.2 | 3.53× faster |
| sin | 1,024 elements | 4,103.0 | 1,161.2 | 3.53× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 442.7 | 125.2 | 3.54× faster |
| empty like | 1,024 elements | 405.0 | 114.5 | 3.54× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 13,450.0 | 3,800.0 | 3.54× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 13,400.0 | 3,750.0 | 3.57× faster |
| vecdot | 3 elements | 454.0 | 127.0 | 3.57× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 13,600.0 | 3,800.0 | 3.58× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,400.0 | 950.0 | 3.58× faster |
| take | 3 elements | 593.0 | 165.5 | 3.58× faster |
| diff | 1,024 elements | 1,539.0 | 429.5 | 3.58× faster |
| trace | 1 × 3 | 693.0 | 193.0 | 3.59× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 3,950.0 | 1,100.0 | 3.59× faster |
| Arguments: astype dtype | 512 × 3, float64 | 880.0 | 245.0 | 3.59× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 13,300.0 | 3,700.0 | 3.59× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 3,600.0 | 1,000.0 | 3.60× faster |
| all | 1,024 elements | 1,561.1 | 433.5 | 3.60× faster |
| diff | 3 elements | 1,289.0 | 357.5 | 3.61× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,900.0 | 800.0 | 3.62× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,450.0 | 400.0 | 3.62× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,800.0 | 1,600.0 | 3.62× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 2,900.0 | 800.0 | 3.62× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 258.5 | 71.0 | 3.64× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,510.0 | 960.0 | 3.66× faster |
| ravel multi index | 3 elements | 613.0 | 167.5 | 3.66× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,100.0 | 300.0 | 3.67× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,100.0 | 300.0 | 3.67× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 600.0 | 3.67× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 600.0 | 3.67× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 600.0 | 3.67× faster |
| arcsinh | 1,024 elements | 6,714.0 | 1,830.5 | 3.67× faster |
| cross | 1,024 × 3 | 16,613.0 | 4,522.0 | 3.67× faster |
| Array protocol: iter | 1,024 int64 elements | 19,310.0 | 5,235.2 | 3.69× faster |
| Array protocol: reversed | 1,024 int64 elements | 19,593.0 | 5,304.2 | 3.69× faster |
| squared length | 1,024 elements | 852.8 | 230.1 | 3.71× faster |
| rollaxis | 16 × 64 | 498.0 | 134.0 | 3.72× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 1,750.0 | 470.0 | 3.72× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 1,750.0 | 470.0 | 3.72× faster |
| stack | 1,024 elements | 1,933.2 | 516.6 | 3.74× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,348.4 | 359.8 | 3.75× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,000.0 | 800.0 | 3.75× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,000.0 | 800.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| isneginf | 1,024 elements | 1,299.0 | 345.5 | 3.76× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 850.0 | 3.76× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 850.0 | 3.76× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 4,900.0 | 1,300.0 | 3.77× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 4,900.0 | 1,300.0 | 3.77× faster |
| distance | 1,024 elements | 1,794.8 | 474.1 | 3.79× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 3,600.0 | 950.0 | 3.79× faster |
| Arguments: take wrap | 8 × 3, float64 | 720.0 | 190.0 | 3.79× faster |
| rollaxis | 1 × 3 | 509.5 | 134.0 | 3.80× faster |
| Array protocol: iter | 3 int64 elements | 392.8 | 103.3 | 3.80× faster |
| unique with inverse indices | 512 elements, int64, reversed | 10,650.0 | 2,800.0 | 3.80× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 3,050.0 | 800.0 | 3.81× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,200.0 | 1,100.0 | 3.82× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,500.0 | 1,440.0 | 3.82× faster |
| integer operator.true divide | 3 elements, int64 | 539.8 | 141.3 | 3.82× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,300.0 | 600.0 | 3.83× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,300.0 | 600.0 | 3.83× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 10,800.0 | 2,800.0 | 3.86× faster |
| integer operator.matmul | 3 elements, int64 | 469.8 | 121.8 | 3.86× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 850.0 | 220.0 | 3.86× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,550.0 | 400.0 | 3.88× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,550.0 | 400.0 | 3.88× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,550.0 | 400.0 | 3.88× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,550.0 | 400.0 | 3.88× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,550.0 | 400.0 | 3.88× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,550.0 | 400.0 | 3.88× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,550.0 | 400.0 | 3.88× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,280.0 | 330.0 | 3.88× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,705.0 | 1,210.0 | 3.89× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,500.0 | 900.0 | 3.89× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,500.0 | 900.0 | 3.89× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,900.0 | 1,000.0 | 3.90× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 860.0 | 220.0 | 3.91× faster |
| argmax | 1,024 elements | 1,184.0 | 302.5 | 3.91× faster |
| Arguments: take clip | 512 × 3, float64 | 3,690.0 | 940.0 | 3.93× faster |
| broadcast arrays | 3 elements | 831.5 | 211.0 | 3.94× faster |
| Arguments: full like shape | 8 × 3, float64 | 830.0 | 210.0 | 3.95× faster |
| flatnonzero | 3 elements | 761.0 | 192.5 | 3.95× faster |
| ix  | 1,024 elements | 1,453.3 | 366.8 | 3.96× faster |
| identity | 32 × 32 | 1,365.0 | 342.5 | 3.99× faster |
| full like | 3 elements | 620.5 | 155.5 | 3.99× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,400.0 | 350.0 | 4.00× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,400.0 | 600.0 | 4.00× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,600.0 | 400.0 | 4.00× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,000.0 | 250.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 800.0 | 200.0 | 4.00× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 800.0 | 200.0 | 4.00× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 800.0 | 200.0 | 4.00× faster |
| moveaxis | 1 × 3 | 1,703.0 | 424.0 | 4.02× faster |
| unique: return index | 512 elements | 13,175.0 | 3,280.0 | 4.02× faster |
| moveaxis | 16 × 64 | 1,703.0 | 423.0 | 4.03× faster |
| meshgrid | two 32-element vectors | 6,982.5 | 1,733.5 | 4.03× faster |
| Array protocol: repr | 1,024 int64 elements | 15,762.0 | 3,910.0 | 4.03× faster |
| broadcast arrays | 1,024 elements | 837.5 | 207.5 | 4.04× faster |
| rad2deg | 1,024 elements | 1,204.0 | 298.3 | 4.04× faster |
| interp.unordered | 3 elements | 638.5 | 158.0 | 4.04× faster |
| degrees | 1,024 elements | 1,206.3 | 297.8 | 4.05× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,790.0 | 440.0 | 4.07× faster |
| Arguments: ones like shape | 8 × 3, float64 | 820.0 | 200.0 | 4.10× faster |
| where | 3 elements | 487.8 | 118.7 | 4.11× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,700.0 | 900.0 | 4.11× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,400.0 | 1,310.0 | 4.12× faster |
| ix  | 3 elements | 1,454.9 | 352.3 | 4.13× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,455.0 | 1,320.0 | 4.13× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,450.0 | 350.0 | 4.14× faster |
| broadcast shapes | 3 elements | 805.5 | 194.0 | 4.15× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,500.0 | 600.0 | 4.17× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 13,800.0 | 3,300.0 | 4.18× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,100.0 | 500.0 | 4.20× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,100.0 | 500.0 | 4.20× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 500.0 | 4.20× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,950.0 | 700.0 | 4.21× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,750.0 | 415.0 | 4.22× faster |
| broadcast shapes | 1,024 elements | 821.0 | 194.5 | 4.22× faster |
| vecdot | 1,024 elements | 891.5 | 211.0 | 4.23× faster |
| cumsum | 1,024 elements | 4,247.0 | 1,002.0 | 4.24× faster |
| hypot | 1,024 elements | 3,030.3 | 713.8 | 4.25× faster |
| around | 1,024 elements | 883.5 | 208.0 | 4.25× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 400.0 | 4.25× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 850.0 | 200.0 | 4.25× faster |
| ptp | 1,024 elements | 1,568.5 | 369.0 | 4.25× faster |
| interp | 3 elements | 643.5 | 150.5 | 4.28× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,500.0 | 350.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 350.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,500.0 | 350.0 | 4.29× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 350.0 | 4.29× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 350.0 | 4.29× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 350.0 | 4.29× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,590.0 | 370.0 | 4.30× faster |
| full | 3 elements | 490.0 | 114.0 | 4.30× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,110.0 | 490.0 | 4.31× faster |
| stack | 3 elements | 1,353.9 | 313.9 | 4.31× faster |
| Array method: sum | 3 elements | 372.8 | 86.2 | 4.32× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,600.0 | 600.0 | 4.33× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,300.0 | 300.0 | 4.33× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,600.0 | 600.0 | 4.33× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,900.0 | 899.9 | 4.33× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,050.0 | 700.0 | 4.36× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,500.0 | 800.0 | 4.38× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,500.0 | 800.0 | 4.38× faster |
| searchsorted | 3 elements | 607.0 | 138.5 | 4.38× faster |
| log10 | 1,024 elements | 4,708.5 | 1,073.0 | 4.39× faster |
| Array protocol: contains | 1,024 int64 elements | 1,140.0 | 259.2 | 4.40× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,200.0 | 500.0 | 4.40× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,760.0 | 400.0 | 4.40× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,200.0 | 500.0 | 4.40× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,100.0 | 250.0 | 4.40× faster |
| identity | 2 × 2 | 1,061.5 | 241.0 | 4.40× faster |
| integer divide | 1,024 elements, int64 | 1,677.2 | 380.1 | 4.41× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| integer true divide | 1,024 elements, int64 | 1,675.4 | 378.2 | 4.43× faster |
| interp.unordered | 1,024 elements | 47,763.0 | 10,714.0 | 4.46× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,900.0 | 650.0 | 4.46× faster |
| 2D vector cross product | pre-existing rows | 312.8 | 70.1 | 4.46× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,340.0 | 300.0 | 4.47× faster |
| Array method: mean | 1,024 elements | 1,565.0 | 348.5 | 4.49× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 31,025.0 | 6,900.0 | 4.50× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,600.0 | 800.0 | 4.50× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,800.0 | 400.0 | 4.50× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 400.0 | 4.50× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,800.0 | 400.0 | 4.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,800.0 | 400.0 | 4.50× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 13,500.0 | 3,000.0 | 4.50× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 2,700.0 | 600.0 | 4.50× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 2,700.0 | 600.0 | 4.50× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 2,700.0 | 600.0 | 4.50× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 800.0 | 4.50× faster |
| repeat | 3 elements | 576.0 | 128.0 | 4.50× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,600.0 | 799.9 | 4.50× faster |
| operator.matmul | 3 elements | 484.0 | 107.5 | 4.50× faster |
| Array method: all | 3 elements | 637.9 | 140.9 | 4.53× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,130.0 | 470.0 | 4.53× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,600.0 | 350.0 | 4.57× faster |
| round | 1,024 elements | 833.2 | 180.7 | 4.61× faster |
| isposinf | 1,024 elements | 1,600.0 | 345.5 | 4.63× faster |
| nansum | 1,024 elements, finite/NaN | 4,396.5 | 945.5 | 4.65× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 27,940.0 | 6,000.0 | 4.66× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,400.0 | 300.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,400.0 | 300.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,400.0 | 300.0 | 4.67× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 31,945.0 | 6,830.0 | 4.68× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,699.1 | 359.7 | 4.72× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,190.0 | 460.0 | 4.76× faster |
| ravel multi index | 1,024 elements | 3,656.0 | 766.0 | 4.77× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,300.0 | 900.0 | 4.78× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,400.0 | 500.0 | 4.80× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,400.0 | 500.0 | 4.80× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,450.0 | 300.0 | 4.83× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,450.0 | 300.0 | 4.83× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 28,715.0 | 5,930.0 | 4.84× faster |
| inner | 3 elements | 512.0 | 105.5 | 4.85× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,700.0 | 350.0 | 4.86× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,555.0 | 320.0 | 4.86× faster |
| fabs | 1,024 elements | 1,540.5 | 314.5 | 4.90× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,950.0 | 600.0 | 4.92× faster |
| expand dims | 3 elements | 1,025.0 | 207.0 | 4.95× faster |
| expand dims | 1,024 elements | 1,024.0 | 206.0 | 4.97× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 999.9 | 200.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,500.0 | 500.0 | 5.00× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,000.0 | 1,000.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,500.0 | 500.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,500.0 | 300.0 | 5.00× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,000.0 | 200.0 | 5.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,000.0 | 200.0 | 5.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,000.0 | 200.0 | 5.00× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,500.0 | 1,100.0 | 5.00× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,500.0 | 1,100.0 | 5.00× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,500.0 | 700.0 | 5.00× faster |
| in-place bitwise or | 3 elements | 500.0 | 100.0 | 5.00× faster |
| in-place bitwise xor | 3 elements | 500.0 | 100.0 | 5.00× faster |
| in-place left shift | 3 elements | 500.0 | 100.0 | 5.00× faster |
| take | 1,024 elements | 2,440.0 | 486.0 | 5.02× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 25,185.0 | 5,000.0 | 5.04× faster |
| argmin | 3 elements | 662.5 | 131.5 | 5.04× faster |
| zeros like | 1,024 elements | 849.4 | 168.1 | 5.05× faster |
| Arguments: take wrap | 512 × 3, float64 | 4,730.0 | 935.0 | 5.06× faster |
| hstack | 1,024 elements | 1,577.7 | 311.6 | 5.06× faster |
| sum | 1,024 elements | 1,096.8 | 216.2 | 5.07× faster |
| Array method: any | 1,024 elements | 1,206.0 | 237.5 | 5.08× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,050.0 | 600.0 | 5.08× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,100.0 | 1,000.0 | 5.10× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,550.0 | 300.0 | 5.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,550.0 | 300.0 | 5.17× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,550.0 | 300.0 | 5.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,550.0 | 300.0 | 5.17× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,945.0 | 570.0 | 5.17× faster |
| broadcast to | 3 elements | 1,491.5 | 288.5 | 5.17× faster |
| zeros like: dtype=int | 512 elements | 880.0 | 170.0 | 5.18× faster |
| zeros like: dtype=float | 512 elements | 880.0 | 170.0 | 5.18× faster |
| nonzero | 1,024 elements | 2,954.0 | 569.0 | 5.19× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,200.0 | 1,000.0 | 5.20× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,600.0 | 500.0 | 5.20× faster |
| amax | 1,024 elements | 984.9 | 189.1 | 5.21× faster |
| zeros like: dtype=bool | 8 elements | 730.0 | 140.0 | 5.21× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,485.0 | 1,050.0 | 5.22× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 25,875.0 | 4,950.0 | 5.23× faster |
| meshgrid | two 3-element vectors | 6,313.5 | 1,205.5 | 5.24× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,650.0 | 315.0 | 5.24× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,050.0 | 200.0 | 5.25× faster |
| broadcast to | 1,024 elements | 1,510.5 | 287.5 | 5.25× faster |
| around | 3 elements | 665.5 | 126.0 | 5.28× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,480.0 | 280.0 | 5.29× faster |
| argsort | 3 elements, non-monotonic | 772.0 | 146.0 | 5.29× faster |
| argmax | 3 elements | 669.0 | 126.5 | 5.29× faster |
| array | 1,024 elements | 20,993.0 | 3,960.9 | 5.30× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,485.0 | 280.0 | 5.30× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,250.0 | 800.0 | 5.31× faster |
| amin | 1,024 elements | 980.3 | 184.2 | 5.32× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| dot | 3 elements | 382.7 | 71.7 | 5.34× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 26,740.0 | 5,000.0 | 5.35× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,380.0 | 630.0 | 5.37× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,150.0 | 400.0 | 5.38× faster |
| 3D vector dot product | pre-existing rows | 384.9 | 71.6 | 5.38× faster |
| flatnonzero | 1,024 elements | 3,340.0 | 619.0 | 5.40× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,350.0 | 250.0 | 5.40× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,800.0 | 700.0 | 5.43× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,800.0 | 700.0 | 5.43× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 6,000.0 | 1,100.0 | 5.45× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,765.0 | 690.0 | 5.46× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 27,125.0 | 4,970.0 | 5.46× faster |
| interp | 1,024 elements | 4,802.5 | 873.5 | 5.50× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,300.0 | 600.0 | 5.50× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 600.0 | 5.50× faster |
| 2D vector dot product | pre-existing rows | 388.4 | 70.6 | 5.50× faster |
| split | 3 elements | 3,639.5 | 660.0 | 5.51× faster |
| array split | 1,024 elements | 3,866.5 | 700.5 | 5.52× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,380.0 | 430.0 | 5.53× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,420.0 | 615.0 | 5.56× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,840.0 | 330.0 | 5.58× faster |
| split | 1,024 elements | 4,234.5 | 757.0 | 5.59× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,400.0 | 250.0 | 5.60× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,400.0 | 250.0 | 5.60× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,050.0 | 899.9 | 5.61× faster |
| argwhere | 1,024 elements | 3,959.8 | 702.9 | 5.63× faster |
| zeros like: dtype=bool | 512 elements | 790.0 | 140.0 | 5.64× faster |
| array split | 3 elements | 3,254.0 | 576.5 | 5.64× faster |
| radians | 1,024 elements | 1,202.5 | 212.3 | 5.66× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,100.0 | 900.0 | 5.67× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| deg2rad | 1,024 elements | 1,205.0 | 212.3 | 5.68× faster |
| zeros like: dtype=int | 8 elements | 740.0 | 130.0 | 5.69× faster |
| zeros like: dtype=float | 8 elements | 740.0 | 130.0 | 5.69× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 5,700.0 | 1,000.0 | 5.70× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,855.0 | 500.0 | 5.71× faster |
| Array method: mean | 3 elements | 1,340.5 | 232.5 | 5.77× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,570.0 | 440.0 | 5.84× faster |
| in-place right shift | 3 elements | 599.9 | 100.0 | 6.00× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,800.0 | 300.0 | 6.00× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,800.0 | 300.0 | 6.00× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,800.0 | 300.0 | 6.00× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 300.0 | 6.00× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 300.0 | 6.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 250.0 | 6.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,500.0 | 250.0 | 6.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 250.0 | 6.00× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 500.0 | 6.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 600.0 | 100.0 | 6.00× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,230.0 | 370.0 | 6.03× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,260.0 | 540.0 | 6.04× faster |
| searchsorted | 1,024 elements | 9,553.0 | 1,580.5 | 6.04× faster |
| argmin | 1,024 elements | 1,194.5 | 195.5 | 6.11× faster |
| round | 3 elements | 607.7 | 99.2 | 6.13× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,700.0 | 600.0 | 6.17× faster |
| unique: return index, return counts, return inverse | 512 elements | 21,065.0 | 3,410.0 | 6.18× faster |
| ones like | 3 elements | 748.0 | 121.0 | 6.18× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,000.0 | 800.0 | 6.25× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,150.0 | 500.0 | 6.30× faster |
| ones | 3 elements | 526.6 | 83.5 | 6.31× faster |
| Arguments: unique options | 512 elements | 20,435.0 | 3,240.0 | 6.31× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 300.0 | 6.33× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 300.0 | 6.33× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 1,900.0 | 300.0 | 6.33× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,200.0 | 500.0 | 6.40× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 500.0 | 6.40× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,090.0 | 170.0 | 6.41× faster |
| random.randint | 1,024 elements | 8,145.5 | 1,259.5 | 6.47× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,460.0 | 225.0 | 6.49× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,040.0 | 160.0 | 6.50× faster |
| unique: return index | 8 elements | 2,700.0 | 415.0 | 6.51× faster |
| Arguments: interp period | 8 elements | 5,825.0 | 890.0 | 6.54× faster |
| bincount | 1,024 elements | 1,535.0 | 233.5 | 6.57× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,300.0 | 500.0 | 6.60× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,300.0 | 500.0 | 6.60× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,130.0 | 170.0 | 6.65× faster |
| cumsum | 3 elements | 833.5 | 125.0 | 6.67× faster |
| 3D vector squared length | pre-existing rows | 418.7 | 62.4 | 6.71× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,700.0 | 700.0 | 6.71× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 15,585.0 | 2,320.0 | 6.72× faster |
| diagflat | 32 elements | 2,539.5 | 378.0 | 6.72× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,700.0 | 550.0 | 6.73× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,350.0 | 200.0 | 6.75× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,350.0 | 200.0 | 6.75× faster |
| Arguments: argsort descending | 512 × 3, float64 | 8,220.0 | 1,210.0 | 6.79× faster |
| squared length | 3 elements | 423.3 | 61.8 | 6.85× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,800.0 | 700.0 | 6.86× faster |
| Arguments: sort descending | 512 × 3, float64 | 8,370.0 | 1,220.0 | 6.86× faster |
| mean | 1,024 elements | 1,805.0 | 263.0 | 6.86× faster |
| outer | 3 elements | 1,175.0 | 170.5 | 6.89× faster |
| 2D vector squared length | pre-existing rows | 421.3 | 60.9 | 6.92× faster |
| ptp | 3 elements | 1,338.5 | 192.5 | 6.95× faster |
| prod | 3 elements | 879.0 | 126.0 | 6.98× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,400.0 | 200.0 | 7.00× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,200.0 | 600.0 | 7.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,400.0 | 200.0 | 7.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,400.0 | 200.0 | 7.00× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,200.0 | 600.0 | 7.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,400.0 | 200.0 | 7.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,400.0 | 200.0 | 7.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,400.0 | 200.0 | 7.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,400.0 | 200.0 | 7.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,400.0 | 200.0 | 7.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,400.0 | 200.0 | 7.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,400.0 | 200.0 | 7.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,400.0 | 200.0 | 7.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,400.0 | 200.0 | 7.00× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 13,920.5 | 1,977.5 | 7.04× faster |
| tile | 1,024 elements | 2,158.5 | 305.5 | 7.07× faster |
| random.uniform | 3 elements | 1,092.0 | 153.5 | 7.11× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,000.0 | 700.0 | 7.14× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,720.0 | 380.0 | 7.16× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,150.0 | 300.0 | 7.17× faster |
| zeros like | 3 elements | 671.1 | 93.4 | 7.19× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,450.0 | 200.0 | 7.25× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,100.0 | 700.0 | 7.29× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,200.0 | 300.0 | 7.33× faster |
| interp.periodic | 3 elements | 5,580.0 | 759.0 | 7.35× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,030.0 | 140.0 | 7.36× faster |
| var | 1,024 elements | 5,464.0 | 736.0 | 7.42× faster |
| unique with inverse indices | 512 elements, float64, reversed | 11,950.0 | 1,600.0 | 7.47× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 200.0 | 7.50× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| Arguments: index memoryview | 8 × 3, float64 | 975.0 | 130.0 | 7.50× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,570.0 | 340.0 | 7.56× faster |
| isneginf | 3 elements | 843.0 | 111.5 | 7.56× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,215.0 | 160.0 | 7.59× faster |
| hstack | 3 elements | 953.4 | 125.4 | 7.60× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,300.0 | 300.0 | 7.67× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 12,720.0 | 1,650.0 | 7.71× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 12,390.0 | 1,600.0 | 7.74× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,550.0 | 200.0 | 7.75× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,550.0 | 200.0 | 7.75× faster |
| std | 1,024 elements | 5,898.0 | 756.5 | 7.80× faster |
| clip | 3 elements | 1,175.8 | 149.9 | 7.84× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 12,445.0 | 1,580.0 | 7.88× faster |
| diagflat | 3 elements | 2,223.5 | 281.5 | 7.90× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 12,650.0 | 1,600.0 | 7.91× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,950.0 | 370.0 | 7.97× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 200.0 | 8.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 200.0 | 8.00× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,210.0 | 150.0 | 8.07× faster |
| any | 3 elements | 1,240.5 | 153.0 | 8.11× faster |
| linspace: dtype=float64 | 8 samples | 2,770.0 | 340.0 | 8.15× faster |
| linspace: dtype=int64 | 8 samples | 3,180.0 | 390.0 | 8.15× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,310.0 | 160.0 | 8.19× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,500.0 | 300.0 | 8.33× faster |
| indices | 2 × 2 | 1,499.0 | 178.5 | 8.40× faster |
| cumprod | 3 elements | 814.2 | 96.8 | 8.41× faster |
| amax | 3 elements | 846.2 | 99.1 | 8.54× faster |
| amin | 3 elements | 850.3 | 98.9 | 8.60× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,600.0 | 300.0 | 8.67× faster |
| squared distance | 3 elements | 661.8 | 75.4 | 8.78× faster |
| sum | 3 elements | 871.0 | 98.9 | 8.81× faster |
| linspace: dtype=bool | 8 samples | 2,940.0 | 330.0 | 8.91× faster |
| 3D vector squared distance | pre-existing rows | 666.9 | 74.8 | 8.92× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,800.0 | 200.0 | 9.00× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,400.0 | 700.0 | 9.14× faster |
| linspace: retstep=True | 8 samples | 2,560.0 | 280.0 | 9.14× faster |
| linspace: endpoint=False | 8 samples | 2,380.0 | 260.0 | 9.15× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,450.0 | 700.0 | 9.21× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 13,205.0 | 1,430.0 | 9.23× faster |
| roll | 1,024 elements | 3,860.5 | 417.5 | 9.25× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,500.0 | 700.0 | 9.29× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,500.0 | 700.0 | 9.29× faster |
| 2D vector squared distance | pre-existing rows | 665.8 | 71.6 | 9.30× faster |
| linspace | 1,024 elements | 3,164.3 | 338.7 | 9.34× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,170.0 | 230.0 | 9.43× faster |
| isposinf | 3 elements | 1,038.0 | 110.0 | 9.44× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 1,900.0 | 200.0 | 9.50× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 1,900.0 | 200.0 | 9.50× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,200.0 | 230.0 | 9.57× faster |
| distance | 3 elements | 1,071.4 | 110.7 | 9.68× faster |
| 3D vector distance | pre-existing rows | 1,074.8 | 110.8 | 9.70× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,850.0 | 700.0 | 9.79× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,900.0 | 700.0 | 9.86× faster |
| 2D vector distance | pre-existing rows | 1,073.7 | 108.7 | 9.88× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,290.0 | 330.0 | 9.97× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,795.0 | 180.0 | 9.97× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 250.0 | 10.00× faster |
| linalg.norm | 3 elements | 776.2 | 76.7 | 10.12× faster |
| 3D vector length (norm) | pre-existing rows | 772.3 | 76.2 | 10.14× faster |
| all | 3 elements | 1,058.4 | 102.9 | 10.29× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,750.0 | 170.0 | 10.29× faster |
| nansum | 3 elements, finite/NaN | 2,226.5 | 216.0 | 10.31× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,100.0 | 300.0 | 10.33× faster |
| determinant | 3 × 3 | 1,385.8 | 133.6 | 10.37× faster |
| 2D vector length (norm) | pre-existing rows | 778.0 | 74.4 | 10.46× faster |
| mean | 3 elements | 1,540.0 | 146.5 | 10.51× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,900.0 | 650.0 | 10.62× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,200.0 | 300.0 | 10.67× faster |
| any | 1,024 elements | 1,649.5 | 154.0 | 10.71× faster |
| random.randint | 3 elements | 2,269.0 | 211.5 | 10.73× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 26,680.0 | 2,470.0 | 10.80× faster |
| linalg.det | 3 × 3 | 1,441.5 | 133.4 | 10.81× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,300.0 | 300.0 | 11.00× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,300.0 | 300.0 | 11.00× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 7,840.0 | 700.0 | 11.20× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 27,185.0 | 2,420.0 | 11.23× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,400.0 | 300.0 | 11.33× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,400.0 | 300.0 | 11.33× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,900.0 | 600.0 | 11.50× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,500.0 | 300.0 | 11.67× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,540.0 | 130.0 | 11.85× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,600.0 | 300.0 | 12.00× faster |
| unique: return counts | 8 elements | 4,700.0 | 380.0 | 12.37× faster |
| 3D vector normalization | pre-existing rows | 1,242.9 | 100.3 | 12.39× faster |
| 2D vector normalization | pre-existing rows | 1,235.5 | 99.6 | 12.40× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,500.0 | 200.0 | 12.50× faster |
| normalize | 3 elements | 1,199.7 | 95.3 | 12.59× faster |
| tile | 3 elements | 1,669.0 | 131.0 | 12.74× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 25,165.0 | 1,950.0 | 12.91× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,500.0 | 500.0 | 13.00× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,500.0 | 500.0 | 13.00× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,500.0 | 500.0 | 13.00× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,550.0 | 500.0 | 13.10× faster |
| linspace: array endpoints, axis=1 | 512 samples | 11,720.0 | 890.0 | 13.17× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,650.0 | 500.0 | 13.30× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,890.0 | 140.0 | 13.50× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 5,450.0 | 400.0 | 13.62× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 25,890.0 | 1,900.0 | 13.63× faster |
| nanmin | 3 elements, finite/NaN | 1,608.0 | 118.0 | 13.63× faster |
| nanmax | 3 elements, finite/NaN | 1,598.5 | 116.5 | 13.72× faster |
| unique with inverse indices | 8 elements, int64, reversed | 5,500.0 | 400.0 | 13.75× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,900.0 | 500.0 | 13.80× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,900.1 | 500.0 | 13.80× faster |
| argwhere | 3 elements | 1,330.8 | 96.3 | 13.82× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,100.0 | 500.0 | 14.20× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,800.0 | 400.0 | 14.50× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,800.0 | 400.0 | 14.50× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,900.0 | 400.0 | 14.75× faster |
| unique: return index, return counts, return inverse | 8 elements | 8,360.0 | 565.0 | 14.80× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,265.0 | 490.0 | 14.83× faster |
| roll | 3 elements | 3,504.0 | 235.0 | 14.91× faster |
| Array protocol: contains | 3 int64 elements | 883.7 | 59.2 | 14.93× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,000.0 | 400.0 | 15.00× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 29,625.0 | 1,960.0 | 15.11× faster |
| linspace | 3 elements | 2,446.0 | 159.7 | 15.32× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 6,200.0 | 400.0 | 15.50× faster |
| unique with inverse indices | 8 elements, float64, reversed | 6,200.0 | 400.0 | 15.50× faster |
| Arguments: unique equal nan | 8 elements | 4,580.0 | 290.0 | 15.79× faster |
| random.seed | seed value | 1,453.0 | 92.0 | 15.79× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 30,315.0 | 1,910.0 | 15.87× faster |
| linspace: array endpoints, axis=1 | 8 samples | 7,280.0 | 440.0 | 16.55× faster |
| Arguments: unique options | 8 elements | 8,295.0 | 500.0 | 16.59× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,415.0 | 320.0 | 16.92× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 33,195.0 | 1,960.0 | 16.94× faster |
| Arguments: var correction | 8 × 3, float64 | 5,290.0 | 310.0 | 17.06× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 33,530.0 | 1,930.0 | 17.37× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,220.0 | 280.0 | 18.64× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,560.0 | 290.0 | 19.17× faster |
| Arguments: std correction | 8 × 3, float64 | 5,620.0 | 290.0 | 19.38× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,655.0 | 290.0 | 19.50× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 17,255.0 | 630.0 | 27.39× faster |
| unique | 1,024 elements | 12,297.5 | 422.3 | 29.12× faster |
| isclose | 3 elements | 7,984.0 | 247.0 | 32.32× faster |
| std | 3 elements | 4,892.5 | 149.5 | 32.73× faster |
| unique | 3 elements | 6,100.0 | 179.9 | 33.91× faster |
| var | 3 elements | 4,534.5 | 128.5 | 35.29× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 185,605.0 | 5,210.0 | 35.62× faster |
| unique: axis=0, return index | 8 × 2 | 13,970.0 | 390.0 | 35.82× faster |
| unique: axis=0, return counts | 512 × 2 | 136,350.0 | 3,800.0 | 35.88× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 19,350.0 | 525.0 | 36.86× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 152,705.0 | 3,750.0 | 40.72× faster |
| unique: axis=0, return counts | 8 × 2 | 15,910.0 | 390.0 | 40.79× faster |
| unique: axis=0, return index | 512 × 2 | 145,305.0 | 3,460.0 | 42.00× faster |
| allclose | 3 elements | 8,983.5 | 167.5 | 53.63× faster |
| 3D vector cross product | pre-existing rows | 9,723.0 | 93.4 | 104.10× faster |
| cross | 3 elements | 9,801.0 | 93.8 | 104.49× faster |
| Array protocol: repr | 3 int64 elements | 11,135.0 | 82.5 | 134.97× faster |
| coplanar | 4 points | 12,952.5 | 64.0 | 202.38× faster |
| coplanar | 1,024 points | 747,578.0 | 987.0 | 757.42× faster |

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
