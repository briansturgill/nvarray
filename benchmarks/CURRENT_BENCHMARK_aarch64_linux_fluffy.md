# nvarray full benchmark (aarch64, linux)

**Run started** 2026-12-17 20:47 MST on **fluffy**

Transcendental math: **scalar default**

**4585 benchmark measurements** · **2291 NumPy comparisons**

nvarray faster than NumPy: **2281/2291**
Output reuse at or above 2.0× NumPy: **222/272**
Median nvarray vs NumPy: **3.09× faster** · Average nvarray vs NumPy: **4.80× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Column-major output rows time allocation. Output reuse rows supply a preallocated `out` and time the whole public call, including any intermediate allocations.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.
**Below 2.0×** marks an output reuse row below its speed target.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| asarray **NumPy wins** | 1,024 elements | 70.2 | 72.5 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 70.5 | 71.5 | 1.01× slower |
| Output reuse: arctan2 **Below 2.0×** | 512 × 3, float64 | 11,055.2 | 11,175.0 | 1.01× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 70.5 | 71.0 | 1.01× slower |
| asarray **NumPy wins** | 3 elements | 71.5 | 72.0 | 1.01× slower |
| Array method: tolist **NumPy wins** | 3 elements | 132.2 | 133.0 | 1.01× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 53.5 | 53.7 | 1.00× slower |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 1,100.0 | same speed |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 900.0 | 900.0 | same speed |
| Arguments: array copy | 512 × 3, float64 | 140.0 | 140.0 | same speed |
| arctan | 1,024 elements | 3,603.5 | 3,598.5 | 1.00× faster |
| Array method: tolist | 1,024 elements | 16,186.0 | 16,098.0 | 1.01× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 14,100.0 | 13,950.0 | 1.01× faster |
| Output reuse: sinh **Below 2.0×** | 512 × 3, float64 | 9,830.0 | 9,712.8 | 1.01× faster |
| Output reuse: log10 **Below 2.0×** | 512 × 3, float64 | 7,971.5 | 7,850.5 | 1.02× faster |
| Output reuse: log1p **Below 2.0×** | 512 × 3, float64 | 7,427.5 | 7,311.3 | 1.02× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,100.0 | 11,900.0 | 1.02× faster |
| Array protocol: len | 1,024 int64 elements | 54.4 | 53.5 | 1.02× faster |
| log10 | 1,024 elements | 5,290.0 | 5,195.0 | 1.02× faster |
| Output reuse: arcsinh **Below 2.0×** | 512 × 3, float64 | 10,585.2 | 10,383.2 | 1.02× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 10,000.0 | 9,800.0 | 1.02× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 10,850.0 | 1.02× faster |
| arcsinh | 1,024 elements | 7,264.2 | 7,090.3 | 1.02× faster |
| expm1 | 1,024 elements | 3,835.3 | 3,734.0 | 1.03× faster |
| Output reuse: arccos **Below 2.0×** | 512 × 3, float64 | 6,765.5 | 6,584.2 | 1.03× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 14,200.0 | 13,800.0 | 1.03× faster |
| Output reuse: cos **Below 2.0×** | 512 × 3, float64 | 5,503.7 | 5,337.0 | 1.03× faster |
| Output reuse: arcsin **Below 2.0×** | 512 × 3, float64 | 6,230.7 | 6,037.5 | 1.03× faster |
| arctan2 | 1,024 elements | 8,601.2 | 8,334.1 | 1.03× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 12,400.0 | 12,000.0 | 1.03× faster |
| log1p | 1,024 elements | 5,274.5 | 5,086.8 | 1.04× faster |
| Output reuse: arctan **Below 2.0×** | 512 × 3, float64 | 4,988.0 | 4,809.0 | 1.04× faster |
| sinh | 1,024 elements | 6,897.8 | 6,632.7 | 1.04× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 10,200.0 | 9,800.0 | 1.04× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 11,349.5 | 10,900.0 | 1.04× faster |
| Output reuse: expm1 **Below 2.0×** | 512 × 3, float64 | 5,868.7 | 5,635.0 | 1.04× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 79,696.1 | 76,517.1 | 1.04× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 11,799.5 | 11,300.0 | 1.04× faster |
| arcsin | 1,024 elements | 4,321.3 | 4,133.2 | 1.05× faster |
| sin | 1,024 elements | 3,983.1 | 3,802.1 | 1.05× faster |
| Array method: tobytes | 1,024 elements | 219.9 | 209.5 | 1.05× faster |
| Output reuse: sin **Below 2.0×** | 512 × 3, float64 | 5,856.8 | 5,541.2 | 1.06× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 92,497.3 | 87,350.1 | 1.06× faster |
| Output reuse: tan **Below 2.0×** | 512 × 3, float64 | 5,823.5 | 5,491.7 | 1.06× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,100.0 | 11,400.0 | 1.06× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 11,700.0 | 11,000.0 | 1.06× faster |
| Array method: reshape | 1,024 elements | 168.0 | 157.7 | 1.07× faster |
| sin out | 512 elements | 2,240.0 | 2,060.0 | 1.09× faster |
| arccos | 1,024 elements | 4,541.5 | 4,169.6 | 1.09× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 73,867.8 | 67,595.8 | 1.09× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 1,000.0 | 1.10× faster |
| tan | 1,024 elements | 4,544.2 | 4,103.9 | 1.11× faster |
| Array method: tobytes | 3 elements | 96.6 | 87.2 | 1.11× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 58,558.5 | 52,788.3 | 1.11× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 900.0 | 1.11× faster |
| Arguments: array copy | 8 × 3, float64 | 117.0 | 105.0 | 1.11× faster |
| Array method: tolist.rows | 3 × 3 float64 | 228.7 | 203.5 | 1.12× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 12,600.0 | 11,200.0 | 1.12× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 900.0 | 800.0 | 1.12× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 900.0 | 800.0 | 1.12× faster |
| Arguments: asarray copy | 8 × 3, float64 | 120.5 | 107.0 | 1.13× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 800.0 | 700.0 | 1.14× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 800.0 | 700.0 | 1.14× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 800.0 | 700.0 | 1.14× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 800.0 | 700.0 | 1.14× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 800.0 | 700.0 | 1.14× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 800.0 | 700.0 | 1.14× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 800.0 | 700.0 | 1.14× faster |
| cos | 1,024 elements | 4,588.3 | 3,993.3 | 1.15× faster |
| pow | 1,024 elements | 6,823.4 | 5,935.1 | 1.15× faster |
| Arguments: asarray copy | 512 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| Array method: transpose | 1,024 elements | 188.5 | 163.2 | 1.16× faster |
| Array method: transpose | 3 elements | 189.7 | 164.2 | 1.16× faster |
| power | 1,024 elements | 6,833.0 | 5,906.2 | 1.16× faster |
| Output reuse: power **Below 2.0×** | 512 × 3, float64 | 10,739.2 | 9,238.2 | 1.16× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,275.8 | 1,094.5 | 1.17× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 10,500.0 | 9,000.0 | 1.17× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 149.2 | 127.0 | 1.17× faster |
| Array protocol: reversed | 3 int64 elements | 282.9 | 237.5 | 1.19× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 10,500.0 | 8,800.0 | 1.19× faster |
| log2 | 1,024 elements | 3,659.0 | 3,007.7 | 1.22× faster |
| Output reuse: log2 **Below 2.0×** | 512 × 3, float64 | 5,286.5 | 4,335.0 | 1.22× faster |
| Array method: ravel | 3 elements | 113.8 | 92.7 | 1.23× faster |
| Arguments: astype copy | 512 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,300.0 | 1,050.0 | 1.24× faster |
| log | 1,024 elements | 3,628.5 | 2,922.0 | 1.24× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,000.0 | 800.0 | 1.25× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,000.0 | 800.0 | 1.25× faster |
| Output reuse: log **Below 2.0×** | 512 × 3, float64 | 5,557.5 | 4,439.5 | 1.25× faster |
| Output reuse: arcsinh **Below 2.0×** | 8 × 3, float64 | 372.7 | 289.8 | 1.29× faster |
| Array method: reshape | 3 elements | 167.8 | 130.1 | 1.29× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,100.0 | 850.0 | 1.29× faster |
| Array method: ravel | 1,024 elements | 119.6 | 92.3 | 1.30× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,300.0 | 1,000.0 | 1.30× faster |
| Arguments: astype copy | 8 × 3, float64 | 134.0 | 103.0 | 1.30× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,387.3 | 1,063.5 | 1.30× faster |
| Output reuse: sinh **Below 2.0×** | 8 × 3, float64 | 348.0 | 265.5 | 1.31× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,200.0 | 900.0 | 1.33× faster |
| exp | 1,024 elements | 3,407.8 | 2,544.0 | 1.34× faster |
| empty | 1,024 elements | 149.5 | 111.4 | 1.34× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 9,400.0 | 7,000.0 | 1.34× faster |
| empty | 3 elements | 124.0 | 91.7 | 1.35× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 9,500.0 | 7,000.0 | 1.36× faster |
| Output reuse: exp **Below 2.0×** | 512 × 3, float64 | 4,586.8 | 3,378.0 | 1.36× faster |
| zeros | 1,024 elements | 238.8 | 174.6 | 1.37× faster |
| Output reuse: log10 **Below 2.0×** | 8 × 3, float64 | 341.0 | 249.3 | 1.37× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 800.0 | 1.38× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,100.0 | 799.9 | 1.38× faster |
| Output reuse: sqrt **Below 2.0×** | 512 × 3, float64 | 742.3 | 538.2 | 1.38× faster |
| nvarray | 3 elements | 130.1 | 93.4 | 1.39× faster |
| Output reuse: sin **Below 2.0×** | 4 × 4 × 8, stepped int64 input and float64 output | 1,231.3 | 880.0 | 1.40× faster |
| Output reuse: log1p **Below 2.0×** | 8 × 3, float64 | 303.5 | 216.7 | 1.40× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,000.0 | 700.0 | 1.43× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,000.0 | 700.0 | 1.43× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,000.0 | 700.0 | 1.43× faster |
| Output reuse: expm1 **Below 2.0×** | 8 × 3, float64 | 291.7 | 201.5 | 1.45× faster |
| Output reuse: arcsin **Below 2.0×** | 8 × 3, float64 | 290.0 | 198.0 | 1.46× faster |
| zeros | 3 elements | 136.3 | 91.7 | 1.49× faster |
| Output reuse: arctan **Below 2.0×** | 8 × 3, float64 | 272.7 | 182.5 | 1.49× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,200.0 | 800.0 | 1.50× faster |
| in-place power | 3 elements | 600.0 | 400.0 | 1.50× faster |
| float64 | scalar 1,024 | 122.8 | 81.0 | 1.52× faster |
| float64 | scalar 3 | 131.7 | 86.0 | 1.53× faster |
| nvarray | 1,024 elements | 248.2 | 158.3 | 1.57× faster |
| Output reuse: arccos **Below 2.0×** | 8 × 3, float64 | 304.7 | 193.3 | 1.58× faster |
| arctan2 | 3 elements | 256.6 | 162.0 | 1.58× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,905.9 | 5,574.2 | 1.60× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 500.0 | 1.60× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 11,600.0 | 7,200.0 | 1.61× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 11,500.0 | 7,100.0 | 1.62× faster |
| Output reuse: tan **Below 2.0×** | 8 × 3, float64 | 291.2 | 179.3 | 1.62× faster |
| sin out | 8 elements | 310.0 | 190.0 | 1.63× faster |
| iterable | 3 elements | 120.3 | 73.7 | 1.63× faster |
| arcsinh | 3 elements | 266.0 | 162.8 | 1.63× faster |
| iterable | 1,024 elements | 120.0 | 73.2 | 1.64× faster |
| Output reuse: log2 **Below 2.0×** | 8 × 3, float64 | 293.8 | 179.0 | 1.64× faster |
| Output reuse: log **Below 2.0×** | 8 × 3, float64 | 295.2 | 178.3 | 1.66× faster |
| sinh | 3 elements | 266.0 | 160.5 | 1.66× faster |
| sqrt | 1,024 elements | 661.8 | 397.6 | 1.66× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| arctan | 3 elements | 240.5 | 144.2 | 1.67× faster |
| Output reuse: cos **Below 2.0×** | 8 × 3, float64 | 288.5 | 171.2 | 1.69× faster |
| arcsin | 3 elements | 244.0 | 144.5 | 1.69× faster |
| sqrt out | 512 elements | 490.0 | 290.0 | 1.69× faster |
| Output reuse: exp **Below 2.0×** | 8 × 3, float64 | 270.3 | 159.8 | 1.69× faster |
| log1p | 3 elements | 242.5 | 143.2 | 1.69× faster |
| Output reuse: sin **Below 2.0×** | 8 × 3, float64 | 297.5 | 175.5 | 1.70× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 9,064.9 | 5,300.4 | 1.71× faster |
| rad2deg | 3 elements | 215.0 | 125.5 | 1.71× faster |
| expm1 | 3 elements | 244.0 | 142.2 | 1.72× faster |
| Array method: copy | 3 elements | 174.1 | 101.4 | 1.72× faster |
| log10 | 3 elements | 249.0 | 145.0 | 1.72× faster |
| exp | 3 elements | 250.8 | 144.7 | 1.73× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 992.2 | 571.1 | 1.74× faster |
| log2 | 3 elements | 243.7 | 139.8 | 1.74× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 9,293.4 | 5,322.3 | 1.75× faster |
| log | 3 elements | 242.0 | 138.5 | 1.75× faster |
| Output reuse: sqrt **Below 2.0×** | 16 × 8, float64, column-major input and output | 337.0 | 192.8 | 1.75× faster |
| Output reuse: square **Below 2.0×** | 16 × 8, float64, column-major input and output | 329.3 | 188.2 | 1.75× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 1,586.7 | 903.9 | 1.76× faster |
| tan | 3 elements | 220.1 | 125.0 | 1.76× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,398.4 | 5,320.7 | 1.77× faster |
| radians | 3 elements | 223.3 | 125.8 | 1.78× faster |
| where(condition): 1d | 8 elements | 320.0 | 180.0 | 1.78× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,600.0 | 900.0 | 1.78× faster |
| Column-major output: divide | 16 × 8, float64, transposed | 354.8 | 199.3 | 1.78× faster |
| Column-major output: less | 16 × 8, float64, transposed | 356.5 | 199.3 | 1.79× faster |
| Column-major output: sqrt | 16 × 8, float64, transposed | 352.2 | 196.5 | 1.79× faster |
| arccos | 3 elements | 219.7 | 122.4 | 1.79× faster |
| Column-major output: less equal | 16 × 8, float64, transposed | 358.5 | 199.7 | 1.80× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,243.4 | 5,147.3 | 1.80× faster |
| Column-major output: equal | 16 × 8, float64, transposed | 337.8 | 188.0 | 1.80× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,809.0 | 1,562.6 | 1.80× faster |
| deg2rad | 3 elements | 212.9 | 118.4 | 1.80× faster |
| Array method: flatten | 3 elements | 186.7 | 103.8 | 1.80× faster |
| cos | 3 elements | 232.9 | 128.8 | 1.81× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 941.0 | 520.3 | 1.81× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 9,214.8 | 5,094.5 | 1.81× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,569.5 | 867.2 | 1.81× faster |
| Array method: flatten | 1,024 elements | 351.8 | 193.9 | 1.81× faster |
| integer subtract | 1,024 elements, int64 | 493.0 | 271.3 | 1.82× faster |
| Arguments: empty like shape | 8 × 3, float64 | 291.3 | 160.2 | 1.82× faster |
| frombuffer.writable | 3 elements | 190.5 | 104.5 | 1.82× faster |
| Column-major output: greater | 16 × 8, float64, transposed | 358.7 | 196.7 | 1.82× faster |
| Column-major output: not equal | 16 × 8, float64, transposed | 360.7 | 197.3 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 674.6 | 368.8 | 1.83× faster |
| Column-major output: bitwise xor | 16 × 8, int64, transposed | 372.7 | 203.7 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 703.5 | 384.4 | 1.83× faster |
| Column-major output: greater equal | 16 × 8, float64, transposed | 364.2 | 198.5 | 1.83× faster |
| linalg.norm | 32 × 64, float64, ord=2.5 | 18,013.9 | 9,811.7 | 1.84× faster |
| integer multiply | 1,024 elements, int64 | 639.8 | 348.4 | 1.84× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 837.7 | 453.5 | 1.85× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 309.8 | 167.5 | 1.85× faster |
| Output reuse: divide **Below 2.0×** | 16 × 8, float64, column-major input and output | 335.2 | 181.2 | 1.85× faster |
| Column-major output: negative | 16 × 8, float64, transposed | 338.7 | 183.0 | 1.85× faster |
| integer maximum | 1,024 elements, int64 | 458.1 | 247.5 | 1.85× faster |
| Column-major output: add | 16 × 8, int64, transposed | 378.0 | 204.2 | 1.85× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 540.5 | 291.5 | 1.85× faster |
| sin | 3 elements | 234.2 | 126.2 | 1.86× faster |
| Output reuse: absolute **Below 2.0×** | 16 × 8, float64, column-major input and output | 314.0 | 169.2 | 1.86× faster |
| Column-major output: square | 16 × 8, float64, transposed | 323.5 | 174.3 | 1.86× faster |
| Array method: copy | 1,024 elements | 349.8 | 188.3 | 1.86× faster |
| Output reuse: negative **Below 2.0×** | 16 × 8, float64, column-major input and output | 310.3 | 167.0 | 1.86× faster |
| frombuffer.writable | 1,024 elements | 193.3 | 104.0 | 1.86× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 9,594.5 | 5,160.6 | 1.86× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 400.0 | 215.0 | 1.86× faster |
| Column-major output: bitwise and | 16 × 8, int64, transposed | 376.0 | 202.0 | 1.86× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 9,369.9 | 5,025.4 | 1.86× faster |
| Output reuse: invert **Below 2.0×** | 16 × 8, int64, column-major input and output | 327.8 | 175.8 | 1.86× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,583.2 | 848.4 | 1.87× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 349.0 | 187.0 | 1.87× faster |
| Arguments: bincount weights | 8 elements | 345.3 | 185.0 | 1.87× faster |
| sqrt out | 8 elements | 280.0 | 150.0 | 1.87× faster |
| Output reuse: floor **Below 2.0×** | 16 × 8, float64, column-major input and output | 331.0 | 176.8 | 1.87× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,500.0 | 800.0 | 1.88× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,500.0 | 800.0 | 1.88× faster |
| Column-major output: multiply | 16 × 8, float64, transposed | 372.8 | 197.2 | 1.89× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, Boolean indices | 5,211.5 | 2,755.5 | 1.89× faster |
| Output reuse: bitwise xor **Below 2.0×** | 16 × 8, int64, column-major input and output | 363.8 | 192.3 | 1.89× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 1,585.2 | 837.5 | 1.89× faster |
| Arguments: empty like shape | 512 × 3, float64 | 360.0 | 190.0 | 1.89× faster |
| Output reuse: bitwise or **Below 2.0×** | 16 × 8, int64, column-major input and output | 366.8 | 193.5 | 1.90× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 693.4 | 365.6 | 1.90× faster |
| Output reuse: bitwise and **Below 2.0×** | 16 × 8, int64, column-major input and output | 346.3 | 182.2 | 1.90× faster |
| Column-major output: subtract | 16 × 8, float64, transposed | 354.7 | 186.5 | 1.90× faster |
| true divide | 1,024 elements | 486.1 | 255.5 | 1.90× faster |
| Column-major output: add | 16 × 8, float64, transposed | 358.8 | 188.5 | 1.90× faster |
| integer floor divide | 3 elements, int64 | 254.3 | 133.5 | 1.90× faster |
| Column-major output: bitwise or | 16 × 8, int64, transposed | 388.5 | 203.5 | 1.91× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 669.9 | 350.8 | 1.91× faster |
| concatenate | 1,024 elements | 799.7 | 418.7 | 1.91× faster |
| Output reuse: arctan2 **Below 2.0×** | 8 × 3, float64 | 507.5 | 265.7 | 1.91× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 650.0 | 340.0 | 1.91× faster |
| degrees | 3 elements | 224.9 | 117.6 | 1.91× faster |
| divide | 1,024 elements | 490.0 | 255.8 | 1.92× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,150.0 | 600.0 | 1.92× faster |
| integer less equal | 1,024 elements, int64 | 415.3 | 216.5 | 1.92× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,400.0 | 1,250.0 | 1.92× faster |
| Output reuse: subtract **Below 2.0×** | 16 × 8, float64, column-major input and output | 338.7 | 176.3 | 1.92× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,321.1 | 4,844.9 | 1.92× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,396.1 | 4,879.3 | 1.93× faster |
| integer operator.multiply | 1,024 elements, int64 | 677.7 | 351.9 | 1.93× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 860.0 | 445.7 | 1.93× faster |
| bitwise xor | 1,024 elements | 495.8 | 256.1 | 1.94× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 495.0 | 255.5 | 1.94× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 668.0 | 344.5 | 1.94× faster |
| Column-major output: invert | 16 × 8, int64, transposed | 353.5 | 182.0 | 1.94× faster |
| Column-major output: floor | 16 × 8, float64, transposed | 345.8 | 178.0 | 1.94× faster |
| Output reuse: absolute **Below 2.0×** | 128 × 256, float64, column-major input and output | 5,883.5 | 3,026.4 | 1.94× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 455.5 | 234.3 | 1.94× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 10,700.0 | 5,500.0 | 1.95× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 14,700.0 | 7,550.0 | 1.95× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 15,200.0 | 7,800.0 | 1.95× faster |
| Output reuse: multiply **Below 2.0×** | 16 × 8, float64, column-major input and output | 342.2 | 175.5 | 1.95× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 405.8 | 208.0 | 1.95× faster |
| integer less | 1,024 elements, int64 | 414.5 | 211.9 | 1.96× faster |
| Column-major output: logical not | 16 × 8, float64, transposed | 386.0 | 197.3 | 1.96× faster |
| Column-major output: logical and | 16 × 8, float64, transposed | 414.0 | 211.3 | 1.96× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 676.6 | 345.3 | 1.96× faster |
| pow | 3 elements | 258.5 | 131.9 | 1.96× faster |
| clip | 64 × 64, int64, broadcast array bounds | 8,478.5 | 4,320.5 | 1.96× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 657.8 | 335.2 | 1.96× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 782.8 | 397.3 | 1.97× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,479.3 | 750.0 | 1.97× faster |
| Array method: astype | 3 elements | 233.6 | 118.3 | 1.97× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 706.3 | 357.4 | 1.98× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 530.0 | 268.0 | 1.98× faster |
| Output reuse: add **Below 2.0×** | 16 × 8, int64, column-major input and output | 355.0 | 179.3 | 1.98× faster |
| integer mod | 3 elements, int64 | 242.2 | 122.2 | 1.98× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 677.3 | 341.4 | 1.98× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 530.0 | 267.0 | 1.99× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 502.5 | 253.0 | 1.99× faster |
| Column-major output: absolute | 16 × 8, float64, transposed | 361.2 | 181.8 | 1.99× faster |
| integer remainder | 3 elements, int64 | 254.8 | 128.2 | 1.99× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 667.2 | 335.2 | 1.99× faster |
| Output reuse: floor **Below 2.0×** | 128 × 256, float64, column-major input and output | 5,903.7 | 2,962.7 | 1.99× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 751.6 | 376.6 | 2.00× faster |
| Output reuse: add **Below 2.0×** | 16 × 8, float64, column-major input and output | 378.0 | 189.2 | 2.00× faster |
| Output reuse: add **Below 2.0×** | 32,768 elements, packed float64 | 9,089.2 | 4,544.7 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,200.0 | 1,600.0 | 2.00× faster |
| where(condition): 2d | 8 × 2 | 500.0 | 250.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| in-place floor divide | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place mod | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place power | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| in-place bitwise and | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise or | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise xor | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place left shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place right shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 880.0 | 440.0 | 2.00× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 880.0 | 440.0 | 2.00× faster |
| Output reuse: divmod | 8 × 3, float64 | 710.0 | 354.8 | 2.00× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 632.5 | 316.0 | 2.00× faster |
| Output reuse: negative | 128 × 256, float64, column-major input and output | 6,084.1 | 3,038.7 | 2.00× faster |
| integer operator.power | 3 elements, int64 | 270.7 | 135.2 | 2.00× faster |
| Output reuse: trunc | 512 × 3, float64 | 402.5 | 200.8 | 2.00× faster |
| sum | 4 × 32 × 8 × 8, bool, strided axes (0, 2) | 16,535.7 | 8,248.7 | 2.00× faster |
| Output reuse: less | 16 × 8, float64, column-major input and output | 365.5 | 182.2 | 2.01× faster |
| Output reuse: greater | 16 × 8, float64, column-major input and output | 360.7 | 179.8 | 2.01× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 743.7 | 370.7 | 2.01× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 721.9 | 359.4 | 2.01× faster |
| Column-major output: logical or | 16 × 8, float64, transposed | 480.3 | 238.7 | 2.01× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 471.0 | 234.0 | 2.01× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 662.1 | 328.9 | 2.01× faster |
| integer equal | 1,024 elements, int64 | 417.5 | 207.3 | 2.01× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 496.5 | 246.5 | 2.01× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,538.3 | 763.5 | 2.01× faster |
| Output reuse: logical not | 16 × 8, float64, column-major input and output | 376.0 | 186.5 | 2.02× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 690.2 | 342.2 | 2.02× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 669.9 | 332.0 | 2.02× faster |
| hypot | 3 elements | 244.6 | 121.2 | 2.02× faster |
| Output reuse: equal | 16 × 8, float64, column-major input and output | 361.0 | 178.8 | 2.02× faster |
| operator.xor | 1,024 elements | 535.7 | 265.3 | 2.02× faster |
| Output reuse: not equal | 16 × 8, float64, column-major input and output | 349.0 | 172.8 | 2.02× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 754.7 | 373.4 | 2.02× faster |
| Output reuse: less equal | 16 × 8, float64, column-major input and output | 362.7 | 179.3 | 2.02× faster |
| integer operator.subtract | 1,024 elements, int64 | 520.9 | 257.4 | 2.02× faster |
| Output reuse: power | 8 × 3, float64 | 525.3 | 259.5 | 2.02× faster |
| Output reuse: logical or | 16 × 8, float64, column-major input and output | 412.5 | 203.7 | 2.03× faster |
| concatenate | 3 elements | 444.2 | 219.3 | 2.03× faster |
| Output reuse: square | 128 × 256, float64, column-major input and output | 5,976.5 | 2,947.1 | 2.03× faster |
| array | 3 elements | 217.3 | 107.1 | 2.03× faster |
| integer divmod | 3 elements, int64 | 565.2 | 278.5 | 2.03× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 904.7 | 445.7 | 2.03× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 495.5 | 243.7 | 2.03× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 692.6 | 340.6 | 2.03× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 669.9 | 329.3 | 2.03× faster |
| logical and | 3 elements | 250.5 | 123.1 | 2.03× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 464.3 | 228.0 | 2.04× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 344.3 | 169.0 | 2.04× faster |
| Arguments: astype dtype | 8 × 3, float64 | 218.0 | 107.0 | 2.04× faster |
| Output reuse: greater equal | 16 × 8, float64, column-major input and output | 347.3 | 170.3 | 2.04× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 677.3 | 332.0 | 2.04× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 478.5 | 234.3 | 2.04× faster |
| Overlapping slice assignment | 8 × 31, stepped int64 | 445.5 | 218.0 | 2.04× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 729.7 | 357.0 | 2.04× faster |
| equal | 1,024 elements | 425.5 | 207.9 | 2.05× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 694.1 | 339.1 | 2.05× faster |
| Arguments: transpose axes | 512 × 3, float64 | 430.0 | 210.0 | 2.05× faster |
| maximum | 3 elements | 246.1 | 120.1 | 2.05× faster |
| less | 1,024 elements | 425.2 | 207.5 | 2.05× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 522.7 | 255.0 | 2.05× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 801.6 | 390.6 | 2.05× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 683.6 | 332.8 | 2.05× faster |
| power | 3 elements | 257.8 | 125.5 | 2.05× faster |
| Output reuse: square | 512 × 3, float64 | 400.7 | 195.0 | 2.05× faster |
| Output reuse: logical and | 128 × 256, float64, column-major input and output | 15,656.2 | 7,616.6 | 2.06× faster |
| bitwise and | 1,024 elements | 516.7 | 251.3 | 2.06× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 1,761.7 | 855.9 | 2.06× faster |
| Output reuse: logical and | 16 × 8, float64, column-major input and output | 419.5 | 203.5 | 2.06× faster |
| Column-major output: logical xor | 16 × 8, float64, transposed | 424.8 | 206.0 | 2.06× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,300.0 | 1,600.0 | 2.06× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,300.0 | 1,600.0 | 2.06× faster |
| Arguments: tobytes order | 8 × 3, float64 | 245.0 | 118.7 | 2.06× faster |
| sign | 3 elements | 218.6 | 105.8 | 2.07× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 1,500.0 | 2.07× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,220.0 | 590.0 | 2.07× faster |
| signbit | 3 elements | 248.8 | 120.3 | 2.07× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 730.9 | 353.1 | 2.07× faster |
| integer greater | 1,024 elements, int64 | 452.5 | 218.3 | 2.07× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 671.1 | 323.4 | 2.08× faster |
| maximum | 1,024 elements | 461.4 | 222.3 | 2.08× faster |
| isinf | 1,024 elements | 417.0 | 200.8 | 2.08× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,079.7 | 1,001.2 | 2.08× faster |
| integer minimum | 1,024 elements, int64 | 517.3 | 248.7 | 2.08× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 1,974.2 | 948.4 | 2.08× faster |
| Output reuse: floor | 512 × 3, float64 | 406.0 | 195.0 | 2.08× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 1,969.9 | 946.1 | 2.08× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 479.3 | 230.0 | 2.08× faster |
| isinf | 3 elements | 255.7 | 122.7 | 2.08× faster |
| fmax | 1,024 elements | 498.5 | 239.2 | 2.08× faster |
| Strided predicates: signbit | 4 × 32 × 32, int64, reversed batches, stepped last axis | 2,451.1 | 1,175.3 | 2.09× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,210.0 | 580.0 | 2.09× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 696.1 | 333.6 | 2.09× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 678.5 | 325.0 | 2.09× faster |
| less equal | 1,024 elements | 444.7 | 213.0 | 2.09× faster |
| column stack | 1,024 elements | 1,862.7 | 892.0 | 2.09× faster |
| Output reuse: fmax | 512 × 3, float64 | 762.5 | 365.0 | 2.09× faster |
| minimum | 1,024 elements | 466.0 | 222.6 | 2.09× faster |
| Output reuse: abs | 512 × 3, float64 | 406.3 | 194.0 | 2.09× faster |
| Output reuse: logical or | 128 × 256, float64, column-major input and output | 15,372.0 | 7,329.2 | 2.10× faster |
| 2D repeat, axis 0 | 48 × 64, count 2 | 1,619.2 | 772.0 | 2.10× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 1,987.1 | 947.3 | 2.10× faster |
| operator.divmod | 3 elements | 598.5 | 285.1 | 2.10× faster |
| Arguments: fromiter count | 8 Python integers | 526.5 | 250.8 | 2.10× faster |
| in-place bitwise and | 1,024 elements | 1,050.0 | 500.0 | 2.10× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 663.7 | 316.0 | 2.10× faster |
| Output reuse: divide | 512 × 3, float64 | 640.3 | 304.5 | 2.10× faster |
| square | 1,024 elements | 445.8 | 212.0 | 2.10× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 529.3 | 251.7 | 2.10× faster |
| Output reuse: ceil | 512 × 3, float64 | 404.0 | 192.0 | 2.10× faster |
| interp | 128 × 128, strided float64 queries, 2 samples | 50,525.2 | 23,997.6 | 2.11× faster |
| integer minimum | 3 elements, int64 | 239.6 | 113.7 | 2.11× faster |
| square | 3 elements | 252.7 | 119.8 | 2.11× faster |
| Order queries: argmin | 256 × 128 float64, reversed | 20,281.5 | 9,612.0 | 2.11× faster |
| Column-major output: logical or | 128 × 256, float64, transposed | 15,857.2 | 7,503.5 | 2.11× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 662.1 | 313.3 | 2.11× faster |
| Output reuse: negative | 512 × 3, float64 | 404.5 | 191.3 | 2.11× faster |
| add | 1,024 elements | 483.1 | 228.4 | 2.12× faster |
| isnan | 3 elements | 258.8 | 122.3 | 2.12× faster |
| integer operator.greater equal | 1,024 elements, int64 | 435.0 | 205.5 | 2.12× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 371.5 | 175.5 | 2.12× faster |
| isnan | 1,024 elements | 423.3 | 199.8 | 2.12× faster |
| fmin | 1,024 elements | 510.7 | 241.0 | 2.12× faster |
| Output reuse: isfinite | 512 × 3, float64 | 375.5 | 177.0 | 2.12× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 728.1 | 343.0 | 2.12× faster |
| Strided predicates: isnan | 4 × 32 × 32, float64, reversed batches, stepped last axis | 2,338.2 | 1,099.3 | 2.13× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 538.2 | 253.0 | 2.13× faster |
| greater | 1,024 elements | 441.3 | 207.1 | 2.13× faster |
| Column-major output: invert | 128 × 256, int64, transposed | 6,131.5 | 2,872.5 | 2.13× faster |
| Output reuse: rint | 512 × 3, float64 | 397.7 | 186.3 | 2.13× faster |
| squeeze | 1 × 16 × 64 | 263.3 | 123.2 | 2.14× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 722.7 | 337.9 | 2.14× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 691.0 | 323.0 | 2.14× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,026.6 | 947.3 | 2.14× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 10,700.0 | 5,000.0 | 2.14× faster |
| Output reuse: sign | 512 × 3, float64 | 902.8 | 421.8 | 2.14× faster |
| isfinite | 3 elements | 260.7 | 121.8 | 2.14× faster |
| Output reuse: fmin | 512 × 3, float64 | 766.5 | 358.0 | 2.14× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,066.8 | 965.2 | 2.14× faster |
| sign | 1,024 elements | 786.4 | 367.0 | 2.14× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D vector component-wise division | pre-existing rows | 272.4 | 127.1 | 2.14× faster |
| Output reuse: negative | 4 × 4 × 8, reversed float64 input and stepped output | 475.0 | 221.5 | 2.14× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 638.7 | 297.7 | 2.15× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 579.3 | 270.0 | 2.15× faster |
| isscalar | 3 elements | 535.0 | 249.3 | 2.15× faster |
| trunc | 1,024 elements | 449.0 | 209.2 | 2.15× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 1,350.0 | 2.15× faster |
| Output reuse: invert | 128 × 256, int64, column-major input and output | 6,099.5 | 2,838.7 | 2.15× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 705.9 | 328.1 | 2.15× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 1,877.0 | 871.9 | 2.15× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 727.3 | 337.5 | 2.15× faster |
| minimum | 3 elements | 244.2 | 113.3 | 2.16× faster |
| integer not equal | 1,024 elements, int64 | 467.4 | 216.5 | 2.16× faster |
| Arguments: transpose axes | 8 × 3, float64 | 382.5 | 177.0 | 2.16× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 684.4 | 316.4 | 2.16× faster |
| Output reuse: logical xor | 16 × 8, float64, column-major input and output | 426.7 | 197.0 | 2.17× faster |
| integer operator.less | 1,024 elements, int64 | 440.5 | 203.3 | 2.17× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 19,300.0 | 8,900.0 | 2.17× faster |
| isscalar | 1,024 elements | 536.0 | 247.0 | 2.17× faster |
| multiply | 1,024 elements | 480.4 | 221.3 | 2.17× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 691.0 | 318.0 | 2.17× faster |
| rint | 3 elements | 235.2 | 108.2 | 2.17× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,511.7 | 2,075.4 | 2.17× faster |
| empty like | 3 elements | 235.3 | 108.2 | 2.17× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 671.5 | 308.6 | 2.18× faster |
| ravel multi index | 16 × 16, broadcast, per-axis modes | 2,225.8 | 1,022.8 | 2.18× faster |
| bitwise or | 1,024 elements | 548.0 | 251.5 | 2.18× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 693.4 | 318.0 | 2.18× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 378.1 | 173.4 | 2.18× faster |
| Output reuse: add | 128 × 256, int64, column-major input and output | 9,031.5 | 4,139.7 | 2.18× faster |
| sort | 256 × 64, finite float64, strided axis 0 | 461,545.1 | 211,460.2 | 2.18× faster |
| floor | 1,024 elements | 413.8 | 189.5 | 2.18× faster |
| Arguments: astype dtype | 512 × 3, float64 | 590.0 | 270.0 | 2.19× faster |
| right shift | 1,024 elements | 581.1 | 265.8 | 2.19× faster |
| Column-major output: floor | 128 × 256, float64, transposed | 6,046.5 | 2,764.1 | 2.19× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 379.7 | 173.4 | 2.19× faster |
| integer operator.remainder | 3 elements, int64 | 263.9 | 120.5 | 2.19× faster |
| integer operator.greater | 1,024 elements, int64 | 444.2 | 202.8 | 2.19× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 920.0 | 420.0 | 2.19× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 700.8 | 319.9 | 2.19× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 689.8 | 314.8 | 2.19× faster |
| Array method: astype | 1,024 elements | 483.4 | 220.5 | 2.19× faster |
| Output reuse: negative | 4 × 512 × 8, reversed float64 input and stepped output | 12,232.8 | 5,573.3 | 2.19× faster |
| operator.floordiv | 3 elements | 276.6 | 125.9 | 2.20× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,100.0 | 500.0 | 2.20× faster |
| in-place bitwise or | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| in-place bitwise xor | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| in-place left shift | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| in-place right shift | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| subtract | 1,024 elements | 488.1 | 221.8 | 2.20× faster |
| Strided predicates: isnan | 128 × 256, float64, transposed, column-major output | 3,835.7 | 1,742.7 | 2.20× faster |
| integer maximum | 3 elements, int64 | 249.5 | 113.2 | 2.20× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 735.5 | 333.6 | 2.20× faster |
| not equal | 1,024 elements | 453.9 | 205.8 | 2.21× faster |
| integer greater equal | 1,024 elements, int64 | 454.7 | 206.0 | 2.21× faster |
| fmin.different | 1,024 elements | 475.3 | 215.3 | 2.21× faster |
| Output reuse: add | 1,024 elements, packed float64 | 462.5 | 209.0 | 2.21× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 595.5 | 269.0 | 2.21× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 361.7 | 163.3 | 2.21× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 720.0 | 325.0 | 2.22× faster |
| fabs | 3 elements | 249.3 | 112.5 | 2.22× faster |
| vector norm: ord=3, axis=0 | 512 elements | 6,130.7 | 2,765.5 | 2.22× faster |
| Column-major output: logical and | 128 × 256, float64, transposed | 15,984.7 | 7,203.7 | 2.22× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 537.5 | 242.2 | 2.22× faster |
| integer add | 1,024 elements, int64 | 495.7 | 223.3 | 2.22× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 220.3 | 99.2 | 2.22× faster |
| Column-major output: square | 128 × 256, float64, transposed | 6,055.7 | 2,726.2 | 2.22× faster |
| greater equal | 1,024 elements | 461.9 | 207.8 | 2.22× faster |
| fromiter | 3 elements | 449.3 | 201.5 | 2.23× faster |
| Strided predicates: isnan | 16 × 8, float64, transposed, column-major output | 257.3 | 115.3 | 2.23× faster |
| sqrt | 3 elements | 221.4 | 99.2 | 2.23× faster |
| interp | 16 × 16, strided float64 queries, 128 samples | 3,657.8 | 1,638.8 | 2.23× faster |
| sort | 256 × 64, int64, wide range, strided axis 0 | 339,802.9 | 152,090.2 | 2.23× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,400.0 | 4,650.0 | 2.24× faster |
| positive | 3 elements | 216.4 | 96.7 | 2.24× faster |
| isfinite | 1,024 elements | 408.3 | 182.2 | 2.24× faster |
| negative | 1,024 elements | 424.9 | 189.6 | 2.24× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 572.7 | 255.5 | 2.24× faster |
| integer negative | 1,024 elements, int64 | 424.6 | 189.3 | 2.24× faster |
| bitwise invert | 3 elements | 224.1 | 99.9 | 2.24× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 21,100.0 | 9,400.0 | 2.24× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 11,000.0 | 4,900.0 | 2.24× faster |
| operator.right shift | 1,024 elements | 594.2 | 264.5 | 2.25× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 20,700.0 | 9,200.0 | 2.25× faster |
| size | 3 elements | 221.7 | 98.5 | 2.25× faster |
| Output reuse: add | 512 × 3, float64 | 570.2 | 253.3 | 2.25× faster |
| Output reuse: equal | 512 × 3, float64 | 535.0 | 237.5 | 2.25× faster |
| Output reuse: greater | 512 × 3, float64 | 534.2 | 237.0 | 2.25× faster |
| integer operator.less equal | 1,024 elements, int64 | 456.9 | 202.1 | 2.26× faster |
| size | 1,024 elements | 220.0 | 97.3 | 2.26× faster |
| Output reuse: radians | 8 × 3, float64 | 218.3 | 96.5 | 2.26× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,900.0 | 3,050.0 | 2.26× faster |
| Output reuse: greater equal | 512 × 3, float64 | 536.3 | 236.8 | 2.26× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 746.9 | 329.7 | 2.27× faster |
| signbit | 1,024 elements | 391.7 | 172.8 | 2.27× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,100.0 | 485.0 | 2.27× faster |
| Output reuse: degrees | 8 × 3, float64 | 221.2 | 97.5 | 2.27× faster |
| bitwise not | 3 elements | 236.1 | 104.0 | 2.27× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 543.0 | 239.1 | 2.27× faster |
| Output reuse: less | 512 × 3, float64 | 538.3 | 237.0 | 2.27× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 577.3 | 253.9 | 2.27× faster |
| trunc | 3 elements | 255.0 | 112.0 | 2.28× faster |
| argsort | 256 × 64, int64, wide range, strided axis 0 | 390,876.9 | 171,454.2 | 2.28× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 20,100.0 | 8,800.0 | 2.28× faster |
| integer operator.equal | 1,024 elements, int64 | 463.1 | 202.4 | 2.29× faster |
| Array method: max | 1,024 elements | 502.7 | 219.7 | 2.29× faster |
| Output reuse: less equal | 512 × 3, float64 | 542.5 | 237.0 | 2.29× faster |
| Output reuse: subtract | 512 × 3, float64 | 565.5 | 247.0 | 2.29× faster |
| Output reuse: nanmin across strided rows | 512 × 64, float64, step 2 | 15,476.8 | 6,757.5 | 2.29× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, column-major output | 253.3 | 110.5 | 2.29× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 393.7 | 171.7 | 2.29× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,100.0 | 4,400.0 | 2.30× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,100.0 | 4,400.0 | 2.30× faster |
| Strided predicates: signbit | 16 × 8, float64, transposed, column-major output | 233.3 | 101.5 | 2.30× faster |
| integer negative | 3 elements, int64 | 228.8 | 99.5 | 2.30× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 786.3 | 341.8 | 2.30× faster |
| Typed indices: unravel index | 32 indices, strided int64 matrix, C order | 783.3 | 340.0 | 2.30× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 677.3 | 293.8 | 2.31× faster |
| Array protocol: unpickle | 3 int64 elements | 2,677.8 | 1,161.4 | 2.31× faster |
| logical and | 1,024 elements | 769.6 | 333.7 | 2.31× faster |
| Output reuse: vecdot | 8 × 3, float64 | 490.2 | 212.3 | 2.31× faster |
| logical not | 3 elements | 224.0 | 97.0 | 2.31× faster |
| abs | 3 elements | 217.3 | 94.0 | 2.31× faster |
| absolute | 1,024 elements | 408.8 | 176.8 | 2.31× faster |
| integer abs | 3 elements, int64 | 222.0 | 96.0 | 2.31× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, column-major output | 3,831.8 | 1,654.8 | 2.32× faster |
| rint | 1,024 elements | 431.0 | 186.0 | 2.32× faster |
| Output reuse: positive | 4 × 4 × 8, reversed float64 input and stepped output | 529.0 | 228.2 | 2.32× faster |
| Strided predicates: isinf | 16 × 8, float64, transposed, column-major output | 243.5 | 105.0 | 2.32× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 737.5 | 318.0 | 2.32× faster |
| Output reuse: clip | 512 × 3, float64 | 1,834.5 | 791.0 | 2.32× faster |
| Array method: min | 1,024 elements | 525.8 | 226.7 | 2.32× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 707.0 | 304.7 | 2.32× faster |
| 2D repeat, axis 1 | 64 × 48, reversed bool, variable counts | 7,137.7 | 3,076.0 | 2.32× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 531.2 | 228.9 | 2.32× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 733.2 | 315.6 | 2.32× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 531.2 | 228.5 | 2.32× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,325.0 | 1,000.0 | 2.33× faster |
| Output reuse: nanmax across strided rows | 512 × 64, float64, step 2 | 15,119.0 | 6,502.5 | 2.33× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 692.2 | 297.7 | 2.33× faster |
| isclose | 128 × 128, strided int64, broadcast column | 54,094.0 | 23,254.1 | 2.33× faster |
| ndim | 1,024 elements | 181.5 | 78.0 | 2.33× faster |
| absolute | 3 elements | 218.5 | 93.9 | 2.33× faster |
| integer absolute | 3 elements, int64 | 234.1 | 100.6 | 2.33× faster |
| Output reuse: bitwise and | 128 × 256, int64, column-major input and output | 8,843.4 | 3,796.7 | 2.33× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 780.9 | 335.2 | 2.33× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 535.2 | 229.7 | 2.33× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,400.0 | 600.0 | 2.33× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,050.0 | 450.0 | 2.33× faster |
| invert | 3 elements | 234.7 | 100.5 | 2.34× faster |
| Output reuse: isnan | 512 × 3, float64 | 401.7 | 171.8 | 2.34× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 737.1 | 315.2 | 2.34× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,056.6 | 879.3 | 2.34× faster |
| Output reuse: concatenate | 8 × 3, float64 | 492.5 | 210.3 | 2.34× faster |
| 2D repeat, axis 1 | 8 × 12, count 2 | 813.0 | 347.0 | 2.34× faster |
| frombuffer | 1,024 elements | 225.0 | 96.0 | 2.34× faster |
| Output reuse: isinf | 512 × 3, float64 | 391.0 | 166.5 | 2.35× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 688.3 | 293.0 | 2.35× faster |
| abs | 1,024 elements | 416.4 | 177.2 | 2.35× faster |
| Typed indices: unravel index | 1,024 indices, strided int64 matrix, C order | 3,964.5 | 1,686.3 | 2.35× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 636.3 | 270.3 | 2.35× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,295.0 | 550.0 | 2.35× faster |
| Output reuse: invert | 4 × 512 × 8, reversed int64 input and stepped output | 14,517.0 | 6,162.5 | 2.36× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,052.3 | 871.1 | 2.36× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 681.2 | 289.1 | 2.36× faster |
| column stack | 3 elements | 1,220.7 | 518.0 | 2.36× faster |
| ceil | 1,024 elements | 433.3 | 183.7 | 2.36× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 720.3 | 305.1 | 2.36× faster |
| ndim | 3 elements | 185.0 | 78.3 | 2.36× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 1,100.0 | 2.36× faster |
| left shift | 1,024 elements | 554.4 | 234.5 | 2.36× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,700.0 | 4,100.0 | 2.37× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,229.3 | 941.4 | 2.37× faster |
| integer operator.negative | 1,024 elements, int64 | 444.3 | 187.6 | 2.37× faster |
| Column-major output: bitwise or | 128 × 256, int64, transposed | 8,938.5 | 3,771.8 | 2.37× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 712.9 | 300.8 | 2.37× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 746.1 | 314.8 | 2.37× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 548.0 | 231.2 | 2.37× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 587.5 | 247.7 | 2.37× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 597.7 | 252.0 | 2.37× faster |
| copysign | 3 elements | 260.5 | 109.8 | 2.37× faster |
| where(condition): 1d | 512 elements | 1,210.0 | 510.0 | 2.37× faster |
| Column-major output: negative | 128 × 256, float64, transposed | 5,962.2 | 2,512.4 | 2.37× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,279.7 | 1,382.0 | 2.37× faster |
| logical or | 1,024 elements | 769.6 | 323.7 | 2.38× faster |
| nanmax | 1,024 elements, finite/NaN | 1,935.0 | 813.5 | 2.38× faster |
| Output reuse: bitwise xor | 128 × 256, int64, column-major input and output | 8,937.4 | 3,756.5 | 2.38× faster |
| frombuffer | 3 elements | 225.5 | 94.7 | 2.38× faster |
| Arguments: tobytes order | 512 × 3, float64 | 810.0 | 340.0 | 2.38× faster |
| operator.left shift | 1,024 elements | 566.8 | 237.5 | 2.39× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 722.3 | 302.3 | 2.39× faster |
| copysign | 1,024 elements | 754.0 | 315.5 | 2.39× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 578.9 | 242.2 | 2.39× faster |
| empty like | 1,024 elements | 272.5 | 114.0 | 2.39× faster |
| fmax | 3 elements | 268.5 | 112.3 | 2.39× faster |
| integer operator.not equal | 1,024 elements, int64 | 493.7 | 206.4 | 2.39× faster |
| result type | 3 elements | 166.5 | 69.6 | 2.39× faster |
| 2D vector absolute value | pre-existing rows | 220.6 | 92.2 | 2.39× faster |
| add | 3 elements | 241.7 | 101.0 | 2.39× faster |
| integer add | 3 elements, int64 | 242.5 | 101.3 | 2.39× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 572.7 | 239.1 | 2.40× faster |
| 2D tile | 48 × 64, reps (2, 3) | 6,386.0 | 2,661.7 | 2.40× faster |
| integer operator.invert | 3 elements, int64 | 243.1 | 101.3 | 2.40× faster |
| Output reuse: positive | 4 × 512 × 8, reversed float64 input and stepped output | 14,232.7 | 5,930.5 | 2.40× faster |
| 3D vector unary plus | pre-existing rows | 234.0 | 97.5 | 2.40× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 600.8 | 250.0 | 2.40× faster |
| result type | 1,024 elements | 166.1 | 69.1 | 2.40× faster |
| round.decimals | 3 elements | 1,591.3 | 661.0 | 2.41× faster |
| logical or | 3 elements | 260.5 | 108.2 | 2.41× faster |
| Strided predicates: isinf | 128 × 256, float64, transposed, column-major output | 3,865.1 | 1,605.3 | 2.41× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,600.0 | 4,400.0 | 2.41× faster |
| reshape | 1,024 elements | 532.5 | 221.0 | 2.41× faster |
| Output reuse: floor divide | 8 × 3, float64 | 436.0 | 180.5 | 2.42× faster |
| integer positive | 3 elements, int64 | 226.9 | 93.9 | 2.42× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D repeat, axis 1 | 8 × 12, reversed bool, variable counts | 917.0 | 379.2 | 2.42× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 593.4 | 245.3 | 2.42× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,300.0 | 950.0 | 2.42× faster |
| logical xor | 3 elements | 263.8 | 108.9 | 2.42× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 443.0 | 182.8 | 2.42× faster |
| fmin | 3 elements | 270.3 | 111.5 | 2.42× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 2,501.6 | 1,031.6 | 2.42× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 530.5 | 218.7 | 2.43× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 421.1 | 173.4 | 2.43× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 6,134.7 | 2,524.5 | 2.43× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,070.0 | 440.0 | 2.43× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 600.8 | 246.9 | 2.43× faster |
| Column-major output: absolute | 128 × 256, float64, transposed | 6,097.5 | 2,505.6 | 2.43× faster |
| integer operator.add | 1,024 elements, int64 | 547.1 | 224.8 | 2.43× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,485.0 | 610.0 | 2.43× faster |
| negative | 3 elements | 227.9 | 93.6 | 2.43× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 559.4 | 229.7 | 2.44× faster |
| Strided predicates: contains | 4 × 32 × 32, float64, absent value, reversed batches, stepped last axis | 3,422.1 | 1,404.6 | 2.44× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,187.9 | 898.0 | 2.44× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 555.1 | 227.7 | 2.44× faster |
| Strided predicates: isnan | 256 × 128, float64, fully reversed | 5,265.2 | 2,159.1 | 2.44× faster |
| sum | 4 × 4 × 8 × 8, bool, strided axes (0, 2) | 3,487.5 | 1,429.0 | 2.44× faster |
| 3D vector absolute value | pre-existing rows | 228.0 | 93.4 | 2.44× faster |
| Column-major output: bitwise xor | 128 × 256, int64, transposed | 8,977.6 | 3,672.2 | 2.44× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 662.9 | 271.1 | 2.45× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 638.3 | 260.9 | 2.45× faster |
| unravel index | 3 elements | 535.8 | 219.0 | 2.45× faster |
| searchsorted | 1,024 elements | 9,250.5 | 3,780.0 | 2.45× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,200.0 | 898.4 | 2.45× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,800.0 | 4,000.0 | 2.45× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 557.4 | 227.3 | 2.45× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,700.0 | 1,100.0 | 2.45× faster |
| ceil | 3 elements | 230.3 | 93.8 | 2.46× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 585.2 | 238.3 | 2.46× faster |
| integer pow | 3 elements, int64 | 241.8 | 98.4 | 2.46× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 562.5 | 228.9 | 2.46× faster |
| Output reuse: not equal | 512 × 3, float64 | 619.5 | 251.7 | 2.46× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 539.1 | 218.8 | 2.46× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 1,788.3 | 725.4 | 2.47× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,221.9 | 900.8 | 2.47× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 617.2 | 250.0 | 2.47× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,500.0 | 4,250.0 | 2.47× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 601.6 | 243.4 | 2.47× faster |
| atleast 2d | 1,024 elements | 428.5 | 173.3 | 2.47× faster |
| Truth queries: nonzero | 3 × 6 × 4, float64, reversed batches, stepped last axis | 1,015.8 | 410.7 | 2.47× faster |
| true divide | 3 elements | 236.5 | 95.6 | 2.47× faster |
| Output reuse: nanmin along axis 0 | 512 × 64, float64, finite/NaN | 11,083.8 | 4,470.3 | 2.48× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 609.4 | 245.3 | 2.48× faster |
| divide | 3 elements | 237.6 | 95.6 | 2.49× faster |
| sum | 4 × 32 × 8 × 8, int64, strided axes (0, 2) | 15,570.2 | 6,262.5 | 2.49× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 616.0 | 247.7 | 2.49× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,258.2 | 907.4 | 2.49× faster |
| operator.divmod | 1,024 elements | 1,937.6 | 778.4 | 2.49× faster |
| Output reuse: signbit | 512 × 3, float64 | 353.5 | 142.0 | 2.49× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 643.8 | 258.6 | 2.49× faster |
| bool | scalar 1,024 | 183.5 | 73.7 | 2.49× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 916.4 | 368.0 | 2.49× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 716.8 | 287.5 | 2.49× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 603.1 | 241.4 | 2.50× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,000.0 | 4,400.0 | 2.50× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,000.0 | 4,400.0 | 2.50× faster |
| floor divide | 3 elements | 268.1 | 107.2 | 2.50× faster |
| Typed indices: repeat | 1,024 indices, int64 vector, strided int64 counts | 3,784.8 | 1,510.0 | 2.51× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 648.4 | 258.6 | 2.51× faster |
| around.decimals | 3 elements | 1,677.3 | 668.2 | 2.51× faster |
| Output reuse: nanmax along axis 0 | 512 × 64, float64, finite/NaN | 11,271.0 | 4,484.8 | 2.51× faster |
| Output reuse: add | 128 × 256, float64, column-major input and output | 9,071.6 | 3,608.0 | 2.51× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 607.0 | 241.4 | 2.51× faster |
| floor | 3 elements | 228.6 | 90.9 | 2.51× faster |
| not equal | 3 elements | 249.4 | 99.1 | 2.52× faster |
| Strided predicates: signbit | 128 × 256, float64, transposed, column-major output | 3,871.9 | 1,538.2 | 2.52× faster |
| atleast 2d | 3 elements | 439.8 | 174.3 | 2.52× faster |
| bool | scalar 3 | 184.2 | 73.0 | 2.52× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,286.7 | 906.2 | 2.52× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,600.0 | 4,200.0 | 2.52× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 601.6 | 238.3 | 2.52× faster |
| atleast 1d | 3 elements | 237.5 | 94.0 | 2.53× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 561.7 | 222.3 | 2.53× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 611.3 | 241.8 | 2.53× faster |
| integer divmod | 1,024 elements, int64 | 1,936.9 | 766.0 | 2.53× faster |
| 2D vector unary plus | pre-existing rows | 245.1 | 96.9 | 2.53× faster |
| Output reuse: subtract | 128 × 256, float64, column-major input and output | 9,129.3 | 3,609.1 | 2.53× faster |
| arange | 3 elements | 293.2 | 115.9 | 2.53× faster |
| multiply | 3 elements | 254.6 | 100.6 | 2.53× faster |
| integer abs | 1,024 elements, int64 | 480.8 | 189.9 | 2.53× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 7,600.0 | 3,000.0 | 2.53× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,500.0 | 3,750.0 | 2.53× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,500.0 | 3,750.0 | 2.53× faster |
| greater equal | 3 elements | 250.9 | 98.9 | 2.54× faster |
| Output reuse: invert | 4 × 4 × 8, reversed bool input and stepped output | 510.0 | 201.0 | 2.54× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,300.0 | 1,300.0 | 2.54× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,300.0 | 1,300.0 | 2.54× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 549.6 | 216.4 | 2.54× faster |
| copy | 1,024 elements | 511.0 | 201.2 | 2.54× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,435.9 | 1,352.7 | 2.54× faster |
| integer floor divide | 1,024 elements, int64 | 1,290.8 | 508.1 | 2.54× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,405.1 | 946.1 | 2.54× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 610.9 | 240.2 | 2.54× faster |
| less | 3 elements | 250.8 | 98.6 | 2.54× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,418.4 | 950.0 | 2.55× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,419.1 | 950.0 | 2.55× faster |
| sum | 4 × 4 × 8 × 8, int64, strided axes (0, 2) | 3,306.8 | 1,298.0 | 2.55× faster |
| bitwise or | 3 elements | 240.8 | 94.5 | 2.55× faster |
| Array protocol: pickle | 3 int64 elements | 3,815.6 | 1,497.4 | 2.55× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 563.7 | 221.1 | 2.55× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 557.8 | 218.7 | 2.55× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,423.0 | 950.0 | 2.55× faster |
| integer operator.negative | 3 elements, int64 | 257.1 | 100.8 | 2.55× faster |
| subtract | 3 elements | 259.7 | 101.8 | 2.55× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 618.4 | 242.2 | 2.55× faster |
| Column-major output: add | 128 × 256, float64, transposed | 9,010.0 | 3,528.1 | 2.55× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,422.7 | 948.4 | 2.55× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,551.6 | 998.4 | 2.56× faster |
| less equal | 3 elements | 253.8 | 99.3 | 2.56× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 587.1 | 229.7 | 2.56× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 655.1 | 256.3 | 2.56× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 430.5 | 168.4 | 2.56× faster |
| Column-major output: less equal | 128 × 256, float64, transposed | 6,679.7 | 2,611.9 | 2.56× faster |
| Output reuse: bitwise or | 128 × 256, int64, column-major input and output | 8,638.4 | 3,376.7 | 2.56× faster |
| integer power | 3 elements, int64 | 253.8 | 99.2 | 2.56× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 566.8 | 221.5 | 2.56× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 645.7 | 252.3 | 2.56× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 382.0 | 149.2 | 2.56× faster |
| bitwise invert | 1,024 elements | 483.2 | 188.7 | 2.56× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 674.6 | 263.3 | 2.56× faster |
| Column-major output: not equal | 128 × 256, float64, transposed | 6,702.8 | 2,614.3 | 2.56× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 2,975.0 | 1,160.0 | 2.56× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,339.8 | 911.7 | 2.57× faster |
| linalg.norm | 24 × 18, float64, ord='nuc' | 25,288.7 | 9,844.0 | 2.57× faster |
| Output reuse: vecdot | 512 × 3, float64 | 2,771.3 | 1,078.5 | 2.57× faster |
| integer not equal | 3 elements, int64 | 241.9 | 94.1 | 2.57× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 592.6 | 230.5 | 2.57× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 731.3 | 284.4 | 2.57× faster |
| Output reuse: minimum | 512 × 3, float64 | 808.2 | 314.3 | 2.57× faster |
| divmod | 1,024 elements | 5,530.1 | 2,150.0 | 2.57× faster |
| Column-major output: bitwise and | 128 × 256, int64, transposed | 9,038.2 | 3,513.5 | 2.57× faster |
| Typed indices: take | 32 indices, int64 matrix, reversed 3D int64 indices | 937.5 | 364.3 | 2.57× faster |
| integer equal | 3 elements, int64 | 252.2 | 98.0 | 2.57× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 600.4 | 233.2 | 2.57× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 1,844.1 | 715.6 | 2.58× faster |
| integer operator.absolute | 3 elements, int64 | 255.5 | 99.1 | 2.58× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,800.0 | 3,800.0 | 2.58× faster |
| Output reuse: maximum | 512 × 3, float64 | 764.2 | 296.3 | 2.58× faster |
| Column-major output: subtract | 128 × 256, float64, transposed | 8,727.8 | 3,382.0 | 2.58× faster |
| Output reuse: logical not | 8 × 3, float64 | 211.0 | 81.7 | 2.58× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 621.5 | 240.6 | 2.58× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 385.5 | 149.2 | 2.58× faster |
| Column-major output: divide | 128 × 256, float64, transposed | 8,789.7 | 3,400.5 | 2.58× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 669.5 | 258.6 | 2.59× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 641.4 | 247.7 | 2.59× faster |
| Output reuse: absolute | 4 × 4 × 8, reversed int64 input and stepped output | 529.7 | 204.5 | 2.59× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,850.0 | 1,100.0 | 2.59× faster |
| Output reuse: remainder | 8 × 3, float64 | 448.0 | 172.8 | 2.59× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,225.4 | 858.2 | 2.59× faster |
| unravel index | 1,024 elements | 1,885.0 | 726.8 | 2.59× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,448.4 | 943.7 | 2.59× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 302.3 | 116.5 | 2.59× faster |
| integer absolute | 1,024 elements, int64 | 494.6 | 190.6 | 2.59× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 644.1 | 248.0 | 2.60× faster |
| integer greater | 3 elements, int64 | 255.6 | 98.4 | 2.60× faster |
| Column-major output: less | 128 × 256, float64, transposed | 6,669.1 | 2,567.3 | 2.60× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,328.1 | 896.1 | 2.60× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,240.6 | 862.1 | 2.60× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 2,336.3 | 898.8 | 2.60× faster |
| integer operator.positive | 1,024 elements, int64 | 492.4 | 189.4 | 2.60× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,600.0 | 1,000.0 | 2.60× faster |
| Output reuse: divmod | 512 × 3, float64 | 7,741.0 | 2,977.0 | 2.60× faster |
| around.decimals | 1,024 elements | 2,239.0 | 860.8 | 2.60× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 614.8 | 236.3 | 2.60× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 652.7 | 250.8 | 2.60× faster |
| Row scatter | 64 × 48 × 8, int64 to float64, reversed row indices | 6,288.9 | 2,414.8 | 2.60× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,346.1 | 900.8 | 2.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 726.6 | 278.9 | 2.61× faster |
| diag | 32 elements | 1,077.7 | 413.3 | 2.61× faster |
| Column-major output: add | 128 × 256, int64, transposed | 9,021.7 | 3,458.3 | 2.61× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 652.3 | 250.0 | 2.61× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,400.0 | 3,600.0 | 2.61× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,400.0 | 3,600.0 | 2.61× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 550.8 | 210.9 | 2.61× faster |
| argsort | 256 × 64, finite float64, strided axis 0 | 610,540.5 | 233,485.4 | 2.61× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 2,347.7 | 897.7 | 2.62× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,020.0 | 390.0 | 2.62× faster |
| integer positive | 1,024 elements, int64 | 504.4 | 192.7 | 2.62× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 421.5 | 161.0 | 2.62× faster |
| Output reuse: less | 128 × 256, float64, column-major input and output | 6,701.7 | 2,556.3 | 2.62× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 655.5 | 250.0 | 2.62× faster |
| bitwise xor | 3 elements | 247.0 | 94.2 | 2.62× faster |
| Column-major output: greater | 128 × 256, float64, transposed | 6,720.2 | 2,562.2 | 2.62× faster |
| diagonal | 1 × 3 | 525.7 | 200.2 | 2.63× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 615.6 | 234.4 | 2.63× faster |
| where(condition): 2d | 512 × 2 | 4,360.0 | 1,660.0 | 2.63× faster |
| nanmin | 1,024 elements, finite/NaN | 1,993.3 | 758.2 | 2.63× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,384.0 | 906.6 | 2.63× faster |
| integer operator.absolute | 1,024 elements, int64 | 508.7 | 193.3 | 2.63× faster |
| integer operator.positive | 3 elements, int64 | 242.1 | 91.8 | 2.64× faster |
| operator.floordiv | 1,024 elements | 1,318.3 | 499.5 | 2.64× faster |
| reshape | 3 elements | 547.2 | 207.2 | 2.64× faster |
| Output reuse: greater | 128 × 256, float64, column-major input and output | 6,662.8 | 2,522.0 | 2.64× faster |
| remainder | 3 elements | 248.9 | 94.2 | 2.64× faster |
| integer greater equal | 3 elements, int64 | 257.9 | 97.6 | 2.64× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,396.5 | 906.6 | 2.64× faster |
| Output reuse: sqrt | 128 × 256, float64, column-major input and output | 11,293.3 | 4,266.4 | 2.65× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,338.3 | 882.4 | 2.65× faster |
| mod | 3 elements | 249.1 | 94.0 | 2.65× faster |
| bitwise and | 3 elements | 242.0 | 91.3 | 2.65× faster |
| greater | 3 elements | 251.9 | 94.9 | 2.65× faster |
| integer less | 3 elements, int64 | 247.4 | 93.2 | 2.65× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,270.7 | 854.3 | 2.66× faster |
| Output reuse: multiply | 128 × 256, float64, column-major input and output | 9,014.2 | 3,390.7 | 2.66× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 10,900.0 | 4,100.0 | 2.66× faster |
| sum | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 17,167.5 | 6,455.5 | 2.66× faster |
| Output reuse: less equal | 128 × 256, float64, column-major input and output | 6,640.6 | 2,490.3 | 2.67× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,400.0 | 900.0 | 2.67× faster |
| ones | 1,024 elements | 792.3 | 296.9 | 2.67× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 13,130.0 | 4,920.0 | 2.67× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 638.7 | 239.1 | 2.67× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,500.0 | 4,300.0 | 2.67× faster |
| diagonal | 32 × 32 | 537.8 | 201.0 | 2.68× faster |
| Output reuse: greater equal | 128 × 256, float64, column-major input and output | 6,697.6 | 2,501.0 | 2.68× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 13,150.0 | 4,910.0 | 2.68× faster |
| Output reuse: absolute | 4 × 512 × 8, reversed int64 input and stepped output | 15,007.5 | 5,602.7 | 2.68× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 688.8 | 257.0 | 2.68× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,450.8 | 912.9 | 2.68× faster |
| Array method: prod | 3 elements | 456.0 | 169.7 | 2.69× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,345.3 | 872.7 | 2.69× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 13,425.0 | 4,995.0 | 2.69× faster |
| full | 1,024 elements | 805.0 | 299.5 | 2.69× faster |
| Output reuse: square | 8 × 3, float64 | 205.7 | 76.5 | 2.69× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,529.3 | 940.6 | 2.69× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,500.0 | 1,300.0 | 2.69× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,500.0 | 1,300.0 | 2.69× faster |
| integer subtract | 3 elements, int64 | 243.3 | 90.3 | 2.69× faster |
| diag | 3 elements | 822.5 | 305.0 | 2.70× faster |
| atleast 1d | 1,024 elements | 256.8 | 95.2 | 2.70× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,306.8 | 855.0 | 2.70× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 10,800.0 | 4,000.0 | 2.70× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 10,800.0 | 4,000.0 | 2.70× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 691.0 | 255.9 | 2.70× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,409.3 | 521.3 | 2.70× faster |
| Typed indices: take | 1,024 indices, transposed int64 matrix, wrap mode | 117,300.5 | 43,361.9 | 2.71× faster |
| Output reuse: invert | 512 × 3, int64 | 528.5 | 195.3 | 2.71× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,100.0 | 4,100.0 | 2.71× faster |
| equal | 3 elements | 253.7 | 93.7 | 2.71× faster |
| bincount | 3 elements | 286.5 | 105.7 | 2.71× faster |
| transpose | 1 × 3 | 347.0 | 128.0 | 2.71× faster |
| Output reuse: divide | 128 × 256, float64, column-major input and output | 9,093.7 | 3,354.3 | 2.71× faster |
| Output reuse: not equal | 128 × 256, float64, column-major input and output | 6,651.7 | 2,453.3 | 2.71× faster |
| Output reuse: sqrt | 8 × 3, float64 | 202.0 | 74.5 | 2.71× faster |
| right shift | 3 elements | 242.0 | 89.2 | 2.71× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,140.0 | 420.0 | 2.71× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,140.0 | 420.0 | 2.71× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 645.7 | 237.5 | 2.72× faster |
| left shift | 3 elements | 255.6 | 94.0 | 2.72× faster |
| Arguments: unique equal nan | 512 elements | 7,125.0 | 2,620.0 | 2.72× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,250.0 | 4,500.0 | 2.72× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 644.5 | 236.7 | 2.72× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,145.0 | 420.0 | 2.73× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 12,000.0 | 4,400.0 | 2.73× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 13,100.0 | 4,800.0 | 2.73× faster |
| Output reuse: sign | 8 × 3, float64 | 216.0 | 79.0 | 2.73× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 681.6 | 249.2 | 2.74× faster |
| integer less equal | 3 elements, int64 | 255.2 | 93.2 | 2.74× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 650.4 | 237.5 | 2.74× faster |
| transpose | 16 × 64 | 347.3 | 126.5 | 2.75× faster |
| floor divide | 1,024 elements | 4,881.4 | 1,777.2 | 2.75× faster |
| Array method: min | 3 elements | 370.9 | 135.0 | 2.75× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 745.7 | 271.3 | 2.75× faster |
| invert | 1,024 elements | 518.0 | 188.4 | 2.75× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,300.0 | 1,200.0 | 2.75× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,025.3 | 736.0 | 2.75× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 693.0 | 251.6 | 2.75× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 2,535.5 | 920.3 | 2.76× faster |
| Array method: max | 3 elements | 365.2 | 132.5 | 2.76× faster |
| Strided predicates: isnan | 4 × 8 × 4, float64, reversed batches, stepped last axis | 480.0 | 174.0 | 2.76× faster |
| Column-major output: multiply | 128 × 256, float64, transposed | 8,994.7 | 3,260.3 | 2.76× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 681.2 | 246.9 | 2.76× faster |
| bincount | 64 × 64, flattened, stepped float64 weights | 8,859.5 | 3,209.5 | 2.76× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,600.0 | 4,200.0 | 2.76× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 16,300.0 | 5,900.0 | 2.76× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,700.0 | 1,700.0 | 2.76× faster |
| Column-major output: sqrt | 128 × 256, float64, transposed | 11,333.7 | 4,090.9 | 2.77× faster |
| 3D vector negation | pre-existing rows | 249.3 | 89.9 | 2.77× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,650.0 | 4,200.0 | 2.77× faster |
| 2D vector negation | pre-existing rows | 248.8 | 89.6 | 2.78× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,500.0 | 900.0 | 2.78× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,500.0 | 900.0 | 2.78× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,500.0 | 900.0 | 2.78× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,500.0 | 900.0 | 2.78× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,500.0 | 900.0 | 2.78× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,000.0 | 1,800.0 | 2.78× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,400.4 | 863.7 | 2.78× faster |
| Arguments: reshape copy | 8 × 3, float64 | 794.0 | 285.5 | 2.78× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 648.8 | 233.2 | 2.78× faster |
| Column-major output: equal | 128 × 256, float64, transposed | 6,700.1 | 2,407.7 | 2.78× faster |
| shape | 1,024 elements | 195.0 | 70.0 | 2.79× faster |
| Strided predicates: isfinite | 256 × 128, float64, fully reversed | 5,075.5 | 1,821.5 | 2.79× faster |
| Column-major output: greater equal | 128 × 256, float64, transposed | 6,718.4 | 2,407.8 | 2.79× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,223.8 | 438.5 | 2.79× faster |
| Output reuse: equal | 128 × 256, float64, column-major input and output | 6,695.7 | 2,398.4 | 2.79× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 663.3 | 237.5 | 2.79× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 661.3 | 236.7 | 2.79× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 2,404.7 | 860.2 | 2.80× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 653.1 | 233.6 | 2.80× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,414.1 | 863.3 | 2.80× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 399.5 | 142.8 | 2.80× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,400.0 | 500.0 | 2.80× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 999.9 | 2.80× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 753.0 | 268.8 | 2.80× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,200.0 | 4,350.0 | 2.80× faster |
| nonzero | 3 elements | 446.0 | 159.0 | 2.81× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 757.0 | 269.8 | 2.81× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,405.9 | 857.4 | 2.81× faster |
| integer operator.invert | 1,024 elements, int64 | 494.5 | 175.9 | 2.81× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 649.2 | 230.9 | 2.81× faster |
| outer | 1,024 elements | 6,417.0 | 2,280.5 | 2.81× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,100.0 | 4,300.0 | 2.81× faster |
| Output reuse: floor divide | 512 × 3, float64 | 7,498.7 | 2,660.8 | 2.82× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,100.0 | 390.0 | 2.82× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,400.0 | 850.0 | 2.82× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 12,000.0 | 4,250.0 | 2.82× faster |
| integer operator.not equal | 3 elements, int64 | 266.4 | 94.2 | 2.83× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,600.0 | 4,100.0 | 2.83× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 1,773.0 | 626.6 | 2.83× faster |
| integer multiply | 3 elements, int64 | 254.7 | 90.0 | 2.83× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,900.0 | 4,200.0 | 2.83× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,565.6 | 905.5 | 2.83× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,698.8 | 1,304.5 | 2.84× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,459.4 | 866.4 | 2.84× faster |
| 2D vector subtraction | pre-existing rows | 263.8 | 92.9 | 2.84× faster |
| integer operator.less equal | 3 elements, int64 | 270.1 | 95.1 | 2.84× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 977.7 | 344.1 | 2.84× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,800.0 | 4,150.0 | 2.84× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,548.8 | 896.1 | 2.84× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,950.0 | 4,200.0 | 2.85× faster |
| Output reuse: invert | 8 × 3, int64 | 206.3 | 72.5 | 2.85× faster |
| eye | 32 × 32 | 1,121.7 | 394.0 | 2.85× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,552.3 | 895.7 | 2.85× faster |
| shape | 3 elements | 199.5 | 70.0 | 2.85× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,548.4 | 893.7 | 2.85× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,164.5 | 758.6 | 2.85× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 443.8 | 155.5 | 2.85× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,691.4 | 942.2 | 2.86× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,000.0 | 4,200.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 699.9 | 2.86× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 699.9 | 2.86× faster |
| Output reuse: signbit | 8 × 3, float64 | 201.5 | 70.5 | 2.86× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,300.0 | 4,300.0 | 2.86× faster |
| Output reuse: isnan | 8 × 3, float64 | 209.0 | 73.0 | 2.86× faster |
| Output reuse: floor | 8 × 3, float64 | 207.7 | 72.5 | 2.86× faster |
| eye | 2 × 2 | 877.0 | 306.0 | 2.87× faster |
| fmin.different | 3 elements | 246.5 | 86.0 | 2.87× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,279.0 | 446.0 | 2.87× faster |
| bitwise not | 1,024 elements | 543.6 | 189.5 | 2.87× faster |
| arange | 1,024 elements | 617.7 | 215.3 | 2.87× faster |
| Output reuse: nanmin across strided rows | 512 × 64, float64, step -1 | 14,626.3 | 5,091.5 | 2.87× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,300.0 | 800.0 | 2.88× faster |
| Output reuse: sqrt | 4 × 4 × 8, stepped int64 input and float64 output | 706.3 | 245.5 | 2.88× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 16,400.0 | 5,700.0 | 2.88× faster |
| Arguments: bincount weights | 512 elements | 950.0 | 330.0 | 2.88× faster |
| 2D vector addition | pre-existing rows | 265.1 | 91.9 | 2.88× faster |
| mean | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 18,898.0 | 6,549.0 | 2.89× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,600.0 | 900.0 | 2.89× faster |
| Array method: all | 1,024 elements | 837.2 | 289.7 | 2.89× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 11,850.0 | 4,100.0 | 2.89× faster |
| count nonzero | 3 elements | 242.2 | 83.7 | 2.89× faster |
| vstack | 1,024 elements | 1,789.3 | 617.3 | 2.90× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 1,000.0 | 2.90× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 1,000.0 | 2.90× faster |
| Output reuse: copysign | 512 × 3, float64 | 975.0 | 336.0 | 2.90× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,900.0 | 4,100.0 | 2.90× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,178.5 | 750.0 | 2.90× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,800.0 | 1,650.0 | 2.91× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,800.0 | 4,400.0 | 2.91× faster |
| Column-major output: logical xor | 128 × 256, float64, transposed | 19,384.7 | 6,662.1 | 2.91× faster |
| interp.periodic | 1,024 elements | 25,483.5 | 8,752.8 | 2.91× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,744.9 | 942.6 | 2.91× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,700.0 | 2,300.0 | 2.91× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 11,950.0 | 4,100.0 | 2.91× faster |
| integer operator.bitwise and | 3 elements, int64 | 265.5 | 91.0 | 2.92× faster |
| Output reuse: abs | 8 × 3, float64 | 207.2 | 71.0 | 2.92× faster |
| full like | 1,024 elements | 968.8 | 331.7 | 2.92× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 2,501.2 | 856.3 | 2.92× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,286.5 | 439.8 | 2.93× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,050.0 | 700.0 | 2.93× faster |
| Output reuse: negative | 8 × 3, float64 | 208.0 | 71.0 | 2.93× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,620.7 | 894.5 | 2.93× faster |
| Output reuse: isfinite | 8 × 3, float64 | 210.8 | 71.8 | 2.94× faster |
| 3D vector subtraction | pre-existing rows | 275.0 | 93.6 | 2.94× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,940.0 | 660.0 | 2.94× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,235.0 | 420.0 | 2.94× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,000.0 | 1,700.0 | 2.94× faster |
| flip | 1,024 elements | 353.0 | 120.0 | 2.94× faster |
| 3D vector component-wise division | pre-existing rows | 272.7 | 92.7 | 2.94× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,650.0 | 900.0 | 2.94× faster |
| 3D vector addition | pre-existing rows | 273.7 | 92.8 | 2.95× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,950.0 | 1,000.0 | 2.95× faster |
| isclose | 128 × 128, strided float64, broadcast column | 50,510.2 | 17,117.8 | 2.95× faster |
| Array method: any | 3 elements | 748.2 | 253.5 | 2.95× faster |
| Output reuse: rint | 8 × 3, float64 | 202.0 | 68.2 | 2.96× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 681.6 | 230.1 | 2.96× faster |
| flip | 3 elements | 359.5 | 121.2 | 2.97× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,564.1 | 864.1 | 2.97× faster |
| Output reuse: trunc | 8 × 3, float64 | 206.5 | 69.5 | 2.97× faster |
| round.decimals | 1,024 elements | 2,559.0 | 861.0 | 2.97× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,700.0 | 3,600.0 | 2.97× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,200.0 | 4,100.0 | 2.98× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,400.0 | 2,150.0 | 2.98× faster |
| Arguments: interp period | 512 elements | 9,760.0 | 3,270.0 | 2.98× faster |
| Output reuse: ceil | 8 × 3, float64 | 207.5 | 69.5 | 2.99× faster |
| int64 | scalar 3 | 216.5 | 72.5 | 2.99× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,564.5 | 857.8 | 2.99× faster |
| intp | scalar 3 | 216.0 | 72.2 | 2.99× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 4,170.5 | 1,393.7 | 2.99× faster |
| integer operator.greater | 3 elements, int64 | 270.6 | 90.3 | 3.00× faster |
| operator.xor | 3 elements | 274.3 | 91.5 | 3.00× faster |
| Output reuse: logical xor | 128 × 256, float64, column-major input and output | 19,702.5 | 6,570.2 | 3.00× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,800.0 | 3,600.0 | 3.00× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,300.0 | 2,100.0 | 3.00× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,300.0 | 2,100.0 | 3.00× faster |
| int64 | scalar 1,024 | 217.5 | 72.5 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 899.9 | 3.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 2,684.4 | 894.5 | 3.00× faster |
| frombuffer.offset | 1,024 elements | 435.3 | 145.0 | 3.00× faster |
| Output reuse: isinf | 8 × 3, float64 | 220.7 | 73.5 | 3.00× faster |
| Output reuse: nanmax along axis 0 | 8 × 33, float64, finite/NaN | 1,686.0 | 561.0 | 3.01× faster |
| intp | scalar 1,024 | 216.5 | 72.0 | 3.01× faster |
| integer operator.less | 3 elements, int64 | 271.3 | 90.2 | 3.01× faster |
| Strided predicates: isnan | 8 × 16, float64, fully reversed | 411.0 | 136.5 | 3.01× faster |
| variable-count repeat | 512 elements, int64, reversed | 11,150.0 | 3,700.0 | 3.01× faster |
| 3D vector component-wise multiplication | pre-existing rows | 282.0 | 93.5 | 3.02× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,800.0 | 2,250.0 | 3.02× faster |
| Output reuse: nanmax across strided rows | 512 × 64, float64, step -1 | 15,323.3 | 5,055.5 | 3.03× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 1,894.9 | 625.0 | 3.03× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 1,878.5 | 619.5 | 3.03× faster |
| 2D vector component-wise multiplication | pre-existing rows | 281.1 | 92.7 | 3.03× faster |
| operator.left shift | 3 elements | 283.4 | 93.4 | 3.03× faster |
| variable-count repeat | 512 elements, float64, reversed | 11,100.0 | 3,650.0 | 3.04× faster |
| normalize | 1,024 elements | 1,961.1 | 644.8 | 3.04× faster |
| sort | 3 elements, non-monotonic | 589.0 | 193.5 | 3.04× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 637.5 | 209.4 | 3.04× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,700.0 | 2,200.0 | 3.05× faster |
| integer operator.bitwise or | 3 elements, int64 | 277.9 | 91.2 | 3.05× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 676.2 | 221.9 | 3.05× faster |
| copy | 3 elements | 332.5 | 109.0 | 3.05× faster |
| operator.right shift | 3 elements | 266.1 | 87.2 | 3.05× faster |
| Strided predicates: isinf | 256 × 128, float64, fully reversed | 5,128.6 | 1,680.6 | 3.05× faster |
| frombuffer.offset | 3 elements | 419.5 | 137.3 | 3.06× faster |
| Typed indices: take | 1,024 indices, int64 matrix, reversed 3D int64 indices | 2,676.0 | 875.8 | 3.06× faster |
| Truth queries: count nonzero | 8 × 32 × 32, float64, stepped last axis, axis 0 | 8,508.0 | 2,784.3 | 3.06× faster |
| Output reuse: positive | 8 × 3, float64 | 210.5 | 68.8 | 3.06× faster |
| integer operator.equal | 3 elements, int64 | 276.0 | 90.1 | 3.06× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 2,697.3 | 880.5 | 3.06× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,750.0 | 2,200.0 | 3.07× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 650.0 | 3.08× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 650.0 | 3.08× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 650.0 | 3.08× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,149.8 | 698.3 | 3.08× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,850.0 | 600.0 | 3.08× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,850.0 | 600.0 | 3.08× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,850.0 | 600.0 | 3.08× faster |
| integer operator.multiply | 3 elements, int64 | 265.9 | 86.0 | 3.09× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 676.2 | 218.7 | 3.09× faster |
| integer operator.add | 3 elements, int64 | 271.8 | 87.8 | 3.10× faster |
| Strided predicates: isfinite | 8 × 16, float64, fully reversed | 387.0 | 125.0 | 3.10× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 16,100.0 | 5,200.0 | 3.10× faster |
| integer operator.power | 1,024 elements, int64 | 1,541.5 | 497.5 | 3.10× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,200.0 | 2,000.0 | 3.10× faster |
| Output reuse: multiply | 512 × 3, float64 | 765.7 | 246.8 | 3.10× faster |
| Output reuse: fmax | 8 × 3, float64 | 344.0 | 110.7 | 3.11× faster |
| Output reuse: fmin | 8 × 3, float64 | 345.3 | 111.0 | 3.11× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,200.0 | 1,350.0 | 3.11× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| integer operator.greater equal | 3 elements, int64 | 282.8 | 90.7 | 3.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 861.8 | 276.3 | 3.12× faster |
| Strided predicates: signbit | 256 × 128, float64, fully reversed | 5,216.2 | 1,670.6 | 3.12× faster |
| squeeze | 1 × 3 | 261.5 | 83.7 | 3.12× faster |
| Array protocol: iter | 3 int64 elements | 453.5 | 145.0 | 3.13× faster |
| Output reuse: hypot | 8 × 3, float64 | 427.0 | 136.5 | 3.13× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,600.0 | 1,150.0 | 3.13× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,200.0 | 2,300.0 | 3.13× faster |
| Arguments: take clip | 512 × 3, float64 | 1,910.0 | 610.0 | 3.13× faster |
| Strided predicates: isinf | 8 × 16, float64, fully reversed | 411.5 | 131.3 | 3.13× faster |
| matmul | 3 elements | 449.3 | 143.0 | 3.14× faster |
| Arguments: fromiter count | 512 Python integers | 6,960.0 | 2,210.0 | 3.15× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,855.5 | 906.6 | 3.15× faster |
| integer power | 1,024 elements, int64 | 1,525.3 | 484.1 | 3.15× faster |
| random.randint | 1,024 elements | 9,393.8 | 2,971.8 | 3.16× faster |
| trace | 32 × 32 | 814.3 | 257.5 | 3.16× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,800.0 | 1,200.0 | 3.17× faster |
| in-place floor divide | 1,024 elements | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 599.9 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 599.9 | 3.17× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,500.0 | 2,050.0 | 3.17× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,300.0 | 2,300.0 | 3.17× faster |
| interp | 16 × 16, strided float64 queries, 2 samples | 1,634.0 | 514.7 | 3.17× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,350.0 | 2,000.0 | 3.17× faster |
| Strided predicates: signbit | 8 × 16, float64, fully reversed | 404.5 | 127.3 | 3.18× faster |
| count nonzero | 1,024 elements | 543.5 | 170.7 | 3.18× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,050.0 | 1,900.0 | 3.18× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,300.0 | 4,800.0 | 3.19× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,700.0 | 2,100.0 | 3.19× faster |
| Output reuse: fabs | 8 × 3, float64 | 221.2 | 69.2 | 3.20× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 1,905.5 | 596.1 | 3.20× faster |
| fliplr | 1,024 elements | 300.7 | 94.0 | 3.20× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,400.0 | 2,000.0 | 3.20× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,400.0 | 2,000.0 | 3.20× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,003.1 | 625.8 | 3.20× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,094.9 | 964.8 | 3.21× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,100.0 | 1,900.0 | 3.21× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,100.0 | 1,900.0 | 3.21× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,140.2 | 666.4 | 3.21× faster |
| fliplr | 3 elements | 302.2 | 94.0 | 3.21× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 900.0 | 3.22× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 900.0 | 3.22× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,150.0 | 4,700.0 | 3.22× faster |
| sum | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 3,456.7 | 1,072.3 | 3.22× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,100.0 | 2,200.0 | 3.23× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,100.0 | 650.0 | 3.23× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,200.0 | 1,300.0 | 3.23× faster |
| ix  | 1,024 elements | 1,662.6 | 513.9 | 3.24× faster |
| Output reuse: sum | 512 × 3, float64 | 5,500.5 | 1,696.7 | 3.24× faster |
| fromiter | 1,024 elements | 13,502.0 | 4,159.0 | 3.25× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,950.0 | 600.0 | 3.25× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 800.0 | 3.25× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 800.0 | 3.25× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,500.0 | 2,000.0 | 3.25× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 3,900.0 | 1,200.0 | 3.25× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,180.0 | 670.0 | 3.25× faster |
| Array protocol: repr | 1,024 int64 elements | 17,633.0 | 5,418.9 | 3.25× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,300.0 | 4,700.0 | 3.26× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,823.4 | 866.8 | 3.26× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,000.0 | 4,600.0 | 3.26× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,000.0 | 4,600.0 | 3.26× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,250.0 | 690.0 | 3.26× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,140.2 | 655.5 | 3.26× faster |
| logical xor | 1,024 elements | 911.0 | 278.7 | 3.27× faster |
| linspace: dtype=float64 | 512 samples | 3,270.0 | 1,000.0 | 3.27× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,937.1 | 897.7 | 3.27× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,800.0 | 550.0 | 3.27× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,600.0 | 1,100.0 | 3.27× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,800.0 | 550.0 | 3.27× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,200.0 | 2,200.0 | 3.27× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,812.5 | 859.0 | 3.27× faster |
| trace | 1 × 3 | 805.5 | 246.0 | 3.27× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,950.0 | 900.0 | 3.28× faster |
| Truth queries: any | 8 × 32 × 32, float64, stepped last axis, all zeros | 5,184.0 | 1,580.7 | 3.28× faster |
| Order queries: argmax | 256 × 128 float64, axis 1 | 12,362.5 | 3,769.5 | 3.28× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 507.1 | 154.5 | 3.28× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 697.7 | 212.5 | 3.28× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,900.0 | 2,100.0 | 3.29× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,942.2 | 895.3 | 3.29× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 14,800.0 | 4,500.0 | 3.29× faster |
| integer operator.subtract | 3 elements, int64 | 278.0 | 84.5 | 3.29× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 733.2 | 222.7 | 3.29× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,958.2 | 898.4 | 3.29× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 850.0 | 3.29× faster |
| Output reuse: copysign | 8 × 3, float64 | 337.2 | 102.3 | 3.30× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 703.1 | 213.3 | 3.30× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,100.0 | 1,850.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| array equiv | 1,024 elements | 1,373.7 | 416.2 | 3.30× faster |
| integer pow | 1,024 elements, int64 | 1,590.8 | 481.8 | 3.30× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,954.7 | 894.5 | 3.30× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 2,963.3 | 896.9 | 3.30× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,969.1 | 898.4 | 3.30× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,650.0 | 800.0 | 3.31× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,104.7 | 635.2 | 3.31× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,300.0 | 1,900.0 | 3.32× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,160.0 | 650.0 | 3.32× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,974.2 | 894.5 | 3.32× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,264.1 | 680.5 | 3.33× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,027.7 | 609.4 | 3.33× faster |
| broadcast arrays | 3 elements | 998.3 | 300.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 900.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 7,000.0 | 2,100.0 | 3.33× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,157.4 | 944.5 | 3.34× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,350.0 | 1,000.0 | 3.35× faster |
| positive | 1,024 elements | 643.0 | 191.7 | 3.35× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,205.5 | 358.7 | 3.36× faster |
| vstack | 3 elements | 1,352.8 | 402.3 | 3.36× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,820.0 | 540.0 | 3.37× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 800.0 | 3.38× faster |
| Strided predicates: signbit | 4 × 8 × 4, int64, reversed batches, stepped last axis | 535.3 | 158.5 | 3.38× faster |
| logical not | 1,024 elements | 690.8 | 204.3 | 3.38× faster |
| array equal | 1,024 elements | 1,176.7 | 348.0 | 3.38× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,893.0 | 855.1 | 3.38× faster |
| Output reuse: nanmin across rows | 512 × 64, float64 | 12,105.5 | 3,577.5 | 3.38× faster |
| cumprod | 1,024 elements | 4,693.9 | 1,386.9 | 3.38× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,028.5 | 599.2 | 3.39× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 14,900.0 | 4,400.0 | 3.39× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,050.0 | 310.0 | 3.39× faster |
| integer remainder | 1,024 elements, int64 | 1,728.3 | 510.0 | 3.39× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 527.1 | 155.3 | 3.39× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,258.6 | 664.8 | 3.40× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,207.0 | 943.7 | 3.40× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,700.0 | 500.0 | 3.40× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,700.0 | 500.0 | 3.40× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,700.0 | 500.0 | 3.40× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,800.0 | 2,000.0 | 3.40× faster |
| ix  | 3 elements | 1,664.7 | 489.5 | 3.40× faster |
| random.rand | 3 elements | 476.2 | 140.0 | 3.40× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 990.0 | 290.0 | 3.41× faster |
| Output reuse: add | 8 × 3, float64 | 339.2 | 99.3 | 3.42× faster |
| 3D vector addition | indexed row, tuple as right operand | 529.5 | 155.0 | 3.42× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,050.0 | 600.0 | 3.42× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,050.0 | 600.0 | 3.42× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,050.0 | 600.0 | 3.42× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,100.0 | 1,200.0 | 3.42× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,050.0 | 600.0 | 3.42× faster |
| vecdot | 3 elements | 437.5 | 128.0 | 3.42× faster |
| Output reuse: sqrt | 4 × 512 × 8, stepped int64 input and float64 output | 11,672.0 | 3,413.2 | 3.42× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 541.0 | 158.2 | 3.42× faster |
| Output reuse: remainder | 512 × 3, float64 | 7,456.5 | 2,179.0 | 3.42× faster |
| broadcast arrays | 1,024 elements | 1,017.0 | 297.0 | 3.42× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,518.3 | 442.8 | 3.43× faster |
| 3D vector addition | indexed row, tuple as left operand | 530.9 | 154.8 | 3.43× faster |
| Arguments: take clip | 8 × 3, float64 | 750.0 | 218.5 | 3.43× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,750.0 | 800.0 | 3.44× faster |
| integer mod | 1,024 elements, int64 | 1,690.2 | 491.1 | 3.44× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,900.0 | 2,000.0 | 3.45× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 507.8 | 147.0 | 3.45× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 550.0 | 3.45× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 550.0 | 3.45× faster |
| Output reuse: nanmax across rows | 512 × 64, float64 | 11,537.8 | 3,337.5 | 3.46× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 543.0 | 157.0 | 3.46× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 2,534.4 | 732.4 | 3.46× faster |
| argsort | 16 × 64, int64, wide range, strided axis 0 | 5,133.0 | 1,481.2 | 3.47× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,950.0 | 850.0 | 3.47× faster |
| divmod | 3 elements | 555.3 | 160.0 | 3.47× faster |
| Output reuse: invert | 4 × 512 × 8, reversed bool input and stepped output | 11,793.7 | 3,397.0 | 3.47× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,810.0 | 520.0 | 3.48× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 546.5 | 157.0 | 3.48× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,100.0 | 1,750.0 | 3.49× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,124.6 | 895.3 | 3.49× faster |
| 2D vector addition | indexed row, tuple as left operand | 542.7 | 155.5 | 3.49× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 518.9 | 148.6 | 3.49× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 546.9 | 156.3 | 3.50× faster |
| allclose | 128 × 128, strided float64, broadcast column | 62,677.2 | 17,912.6 | 3.50× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,200.0 | 1,200.0 | 3.50× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 800.0 | 3.50× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 800.0 | 3.50× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 550.0 | 157.0 | 3.50× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,254.7 | 358.0 | 3.50× faster |
| array equiv | 3 elements | 1,121.8 | 319.7 | 3.51× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 1,691.0 | 481.3 | 3.51× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 609.4 | 173.4 | 3.51× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 2,820.7 | 802.0 | 3.52× faster |
| Array method: sum | 1,024 elements | 539.7 | 153.4 | 3.52× faster |
| Slice assignment | 64 × 48 × 8, int64 to float64, reversed middle axis | 14,938.5 | 4,244.0 | 3.52× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 549.2 | 155.9 | 3.52× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 499.1 | 141.6 | 3.52× faster |
| Output reuse: invert | 4 × 4 × 8, reversed int64 input and stepped output | 808.8 | 229.2 | 3.53× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 850.0 | 3.53× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 525.9 | 149.0 | 3.53× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 522.5 | 147.9 | 3.53× faster |
| Order queries: searchsorted | 64 float64 values, 4 × 4 queries, strided | 953.2 | 269.8 | 3.53× faster |
| mod | 1,024 elements | 4,932.2 | 1,395.2 | 3.54× faster |
| remainder | 1,024 elements | 5,178.1 | 1,464.7 | 3.54× faster |
| Output reuse: logical not | 512 × 3, float64 | 871.5 | 246.0 | 3.54× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,900.0 | 1,100.0 | 3.55× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,483.5 | 698.8 | 3.55× faster |
| diff | 3 elements | 1,467.8 | 413.0 | 3.55× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 531.4 | 149.3 | 3.56× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 527.0 | 148.0 | 3.56× faster |
| Array protocol: iter | 1,024 int64 elements | 22,016.0 | 6,177.9 | 3.56× faster |
| flatnonzero | 3 elements | 813.3 | 228.2 | 3.56× faster |
| argsort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 5,044.0 | 1,415.0 | 3.56× faster |
| Output reuse: divide | 8 × 3, float64 | 335.3 | 94.0 | 3.57× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 524.7 | 147.0 | 3.57× faster |
| identity | 32 × 32 | 1,477.0 | 412.8 | 3.58× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 605.9 | 169.1 | 3.58× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 624.6 | 174.2 | 3.59× faster |
| Array method: prod | 1,024 elements | 1,745.2 | 486.5 | 3.59× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,100.0 | 1,700.0 | 3.59× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 2,835.9 | 790.2 | 3.59× faster |
| bincount | 16 × 16, flattened, stepped float64 weights | 1,042.8 | 290.5 | 3.59× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 614.5 | 171.1 | 3.59× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,940.0 | 540.0 | 3.59× faster |
| diff | 1,024 elements | 1,814.7 | 504.8 | 3.59× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 623.8 | 173.4 | 3.60× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 627.0 | 174.2 | 3.60× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 500.0 | 3.60× faster |
| clip | 16 × 16, int64, broadcast array bounds | 2,273.0 | 629.8 | 3.61× faster |
| random.uniform | 1,024 elements | 4,926.8 | 1,365.0 | 3.61× faster |
| random.rand | 1,024 elements | 3,969.3 | 1,098.5 | 3.61× faster |
| Output reuse: nanmax | 512 × 3, float64 | 9,083.0 | 2,510.5 | 3.62× faster |
| Arguments: index tuple | 8 × 3, float64 | 990.3 | 273.5 | 3.62× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 800.0 | 3.62× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,250.0 | 2,000.0 | 3.62× faster |
| Order queries: argmax | 8 × 16 float64, axis 1 | 778.8 | 214.8 | 3.63× faster |
| Array method: any | 1,024 elements | 912.0 | 251.5 | 3.63× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 717.6 | 197.7 | 3.63× faster |
| take | 1,024 elements | 1,366.7 | 376.5 | 3.63× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 720.3 | 198.4 | 3.63× faster |
| integer operator.matmul | 3 elements, int64 | 484.7 | 133.5 | 3.63× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 518.6 | 142.8 | 3.63× faster |
| argmax | 1,024 elements | 1,074.0 | 295.7 | 3.63× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 623.1 | 171.5 | 3.63× faster |
| Output reuse: left shift | 512 × 3, int64 | 750.3 | 206.5 | 3.63× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 550.0 | 3.64× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,000.0 | 550.0 | 3.64× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 2,527.4 | 694.1 | 3.64× faster |
| 2D vector addition | indexed row, tuple as right operand | 536.9 | 147.1 | 3.65× faster |
| Output reuse: right shift | 512 × 3, int64 | 754.7 | 206.5 | 3.65× faster |
| integer divide | 3 elements, int64 | 538.5 | 147.3 | 3.66× faster |
| Output reuse: minimum | 8 × 3, float64 | 347.0 | 94.8 | 3.66× faster |
| 2D repeat, axis 0 | 8 × 12, count 2 | 704.2 | 192.3 | 3.66× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,200.0 | 600.0 | 3.67× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,300.0 | 900.0 | 3.67× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,300.0 | 900.0 | 3.67× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,200.0 | 600.0 | 3.67× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,200.0 | 600.0 | 3.67× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,200.0 | 600.0 | 3.67× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,200.0 | 600.0 | 3.67× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,200.0 | 600.0 | 3.67× faster |
| integer true divide | 3 elements, int64 | 540.1 | 147.2 | 3.67× faster |
| Arguments: index range | 512 × 3, float64 | 17,115.0 | 4,660.0 | 3.67× faster |
| Overlapping slice assignment | 128 × 31, stepped int64 | 3,282.5 | 893.5 | 3.67× faster |
| 2D vector subtraction | existing row, tuple as left operand | 430.6 | 117.2 | 3.67× faster |
| linspace: retstep=True | 512 samples | 3,050.0 | 830.0 | 3.67× faster |
| 2D repeat, axis 1 | 48 × 64, count 2 | 4,684.7 | 1,274.0 | 3.68× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 1,705.9 | 463.7 | 3.68× faster |
| linspace: dtype=bool | 512 samples | 3,570.0 | 970.0 | 3.68× faster |
| Output reuse: subtract | 8 × 3, float64 | 340.7 | 92.5 | 3.68× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,207.8 | 599.2 | 3.68× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,250.0 | 610.0 | 3.69× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,760.7 | 477.3 | 3.69× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 631.6 | 171.1 | 3.69× faster |
| Array protocol: reversed | 1,024 int64 elements | 21,869.5 | 5,924.1 | 3.69× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,800.0 | 1,300.0 | 3.69× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,580.5 | 428.0 | 3.69× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,730.0 | 1,550.0 | 3.70× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, stepped int64 indices | 5,459.0 | 1,476.3 | 3.70× faster |
| Strided predicates: isneginf | 256 × 128, float64, fully reversed | 11,868.2 | 3,208.6 | 3.70× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,699.2 | 729.7 | 3.70× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,850.0 | 500.0 | 3.70× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,850.0 | 500.0 | 3.70× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,700.0 | 1,000.0 | 3.70× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,850.0 | 500.0 | 3.70× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,850.0 | 500.0 | 3.70× faster |
| inner | 4,096 values per vector, 8 × 8 Boolean inner products | 972.3 | 262.5 | 3.70× faster |
| Output reuse: multiply | 8 × 3, float64 | 341.0 | 92.0 | 3.71× faster |
| Output reuse: logical not | 128 × 256, float64, column-major input and output | 13,782.2 | 3,713.2 | 3.71× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 555.0 | 149.2 | 3.72× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 948.0 | 254.5 | 3.72× faster |
| where | 3 elements | 488.0 | 131.0 | 3.73× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,100.0 | 1,100.0 | 3.73× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, row-major output | 517.8 | 138.5 | 3.74× faster |
| array equal | 3 elements | 937.8 | 250.7 | 3.74× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,170.0 | 580.0 | 3.74× faster |
| inner | 64 values per vector, 8 × 8 Boolean inner products | 931.5 | 248.5 | 3.75× faster |
| Arguments: full like shape | 8 × 3, float64 | 803.3 | 214.0 | 3.75× faster |
| linspace: dtype=int64 | 512 samples | 3,980.0 | 1,060.0 | 3.75× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 428.9 | 114.1 | 3.76× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,499.2 | 664.8 | 3.76× faster |
| Output reuse: positive | 512 × 3, float64 | 756.5 | 201.2 | 3.76× faster |
| Arguments: clip bounds | 512 × 3, float64 | 1,880.0 | 500.0 | 3.76× faster |
| ravel multi index | 3 elements | 654.3 | 174.0 | 3.76× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 793.7 | 211.0 | 3.76× faster |
| 2D vector subtraction | existing row, tuple as right operand | 436.8 | 116.1 | 3.76× faster |
| 3D vector subtraction | existing row, tuple as right operand | 440.9 | 117.1 | 3.77× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 623.8 | 165.6 | 3.77× faster |
| identity | 2 × 2 | 1,189.5 | 315.7 | 3.77× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,142.2 | 832.8 | 3.77× faster |
| Output reuse: maximum | 8 × 3, float64 | 346.0 | 91.7 | 3.77× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,400.0 | 900.0 | 3.78× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,400.0 | 900.0 | 3.78× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,400.0 | 900.0 | 3.78× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,400.0 | 900.0 | 3.78× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,400.0 | 900.0 | 3.78× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 450.0 | 3.78× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 1,703.9 | 450.8 | 3.78× faster |
| Output reuse: hypot | 512 × 3, float64 | 4,988.7 | 1,316.5 | 3.79× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 438.9 | 115.8 | 3.79× faster |
| 3D vector addition | existing row, tuple as left operand | 444.8 | 117.3 | 3.79× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| Output reuse: mean | 512 × 3, float64 | 6,226.5 | 1,634.7 | 3.81× faster |
| Column-major output: logical not | 128 × 256, float64, transposed | 14,099.9 | 3,701.5 | 3.81× faster |
| where | 1,024 elements | 1,134.3 | 297.5 | 3.81× faster |
| 3D vector subtraction | existing row, tuple as left operand | 446.5 | 117.1 | 3.81× faster |
| dot | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 184,221.2 | 48,302.7 | 3.81× faster |
| Arguments: searchsorted right | 512 elements | 820.0 | 215.0 | 3.81× faster |
| dot | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 22,618.5 | 5,928.2 | 3.82× faster |
| count nonzero | 16,384 values, packed bool | 869.2 | 227.7 | 3.82× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,200.0 | 1,100.0 | 3.82× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 550.0 | 3.82× faster |
| Output reuse: nanmin along axis 0 | 8 × 33, float64, finite/NaN | 1,678.0 | 439.0 | 3.82× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,300.0 | 600.0 | 3.83× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 600.0 | 3.83× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,300.0 | 600.0 | 3.83× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 697.7 | 182.0 | 3.83× faster |
| stack | 1,024 elements | 1,917.3 | 499.3 | 3.84× faster |
| squared length | 16,384 values, packed bool | 868.3 | 225.8 | 3.85× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,000.0 | 1,300.0 | 3.85× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 5,000.0 | 1,300.0 | 3.85× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 700.0 | 182.0 | 3.85× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,178.1 | 825.8 | 3.85× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,700.0 | 700.0 | 3.86× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| matmul | 1,024 elements | 891.6 | 231.1 | 3.86× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,057.4 | 533.2 | 3.86× faster |
| Arguments: ones like shape | 8 × 3, float64 | 817.2 | 211.3 | 3.87× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 1,798.8 | 464.8 | 3.87× faster |
| ravel multi index | 64 × 64, broadcast, per-axis modes | 24,882.1 | 6,426.8 | 3.87× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| inner | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 187,318.9 | 48,331.2 | 3.88× faster |
| Order queries: searchsorted | 64 int64 values, 4 × 4 queries, strided | 846.5 | 218.2 | 3.88× faster |
| Arguments: take wrap | 8 × 3, float64 | 807.3 | 208.0 | 3.88× faster |
| squared distance | 1,024 elements | 1,327.1 | 341.9 | 3.88× faster |
| 2D vector addition | existing row, tuple as left operand | 433.9 | 111.4 | 3.89× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,149.2 | 551.6 | 3.90× faster |
| inner | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 23,892.2 | 6,129.5 | 3.90× faster |
| rollaxis | 16 × 64 | 554.3 | 141.8 | 3.91× faster |
| squared length | 128 values, packed bool | 219.0 | 56.0 | 3.91× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,700.0 | 1,200.0 | 3.92× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,150.0 | 800.0 | 3.94× faster |
| linalg.norm | 1,024 elements | 1,244.7 | 316.0 | 3.94× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,070.0 | 1,790.0 | 3.95× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,750.0 | 1,200.0 | 3.96× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,080.0 | 1,280.0 | 3.97× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 448.3 | 112.7 | 3.98× faster |
| Order queries: searchsorted | 4,096 int64 values, 32 × 32 queries, strided | 10,869.7 | 2,732.0 | 3.98× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 436.6 | 109.4 | 3.99× faster |
| hstack | 1,024 elements | 1,434.4 | 359.3 | 3.99× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,115.0 | 1,280.0 | 4.00× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,600.0 | 900.0 | 4.00× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,600.0 | 900.0 | 4.00× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,800.0 | 1,200.0 | 4.00× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,200.0 | 1,300.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,400.0 | 600.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,400.0 | 600.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,400.0 | 600.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,600.0 | 900.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 440.2 | 109.8 | 4.01× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 733.6 | 182.8 | 4.01× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,632.8 | 654.3 | 4.02× faster |
| integer operator.true divide | 3 elements, int64 | 570.1 | 141.6 | 4.03× faster |
| Truth queries: count nonzero | 512 × 64, float64, packed, axis 0 | 17,967.2 | 4,459.2 | 4.03× faster |
| 3D vector addition | existing row, tuple as right operand | 467.9 | 116.1 | 4.03× faster |
| ones like | 1,024 elements | 1,227.5 | 304.2 | 4.04× faster |
| Strided predicates: isfinite | 4 × 8 × 4, int64, reversed batches, stepped last axis | 468.7 | 116.0 | 4.04× faster |
| Output reuse: sum Boolean rows | 512 × 64, bool | 12,173.5 | 3,001.5 | 4.06× faster |
| integer true divide | 1,024 elements, int64 | 1,311.5 | 321.5 | 4.08× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 726.6 | 178.1 | 4.08× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,450.0 | 600.0 | 4.08× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 747.3 | 182.8 | 4.09× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,410.2 | 1,078.5 | 4.09× faster |
| linalg.norm | 8 × 6, float64, ord='nuc' | 11,607.7 | 2,833.5 | 4.10× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 787.9 | 192.2 | 4.10× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,050.0 | 500.0 | 4.10× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,417.2 | 1,075.8 | 4.11× faster |
| Output reuse: cumsum | 512 × 32, float64, reversed, flattened | 63,532.0 | 15,455.2 | 4.11× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,700.0 | 900.0 | 4.11× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,700.0 | 900.0 | 4.11× faster |
| 2D vector addition | existing row, tuple as right operand | 454.7 | 110.5 | 4.11× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,500.0 | 850.0 | 4.12× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,525.7 | 370.5 | 4.12× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,300.0 | 800.0 | 4.12× faster |
| squared length | 128 values, stepped bool | 245.5 | 59.5 | 4.13× faster |
| rollaxis | 1 × 3 | 589.0 | 142.7 | 4.13× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 735.5 | 178.1 | 4.13× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 752.3 | 182.0 | 4.13× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 469.6 | 113.5 | 4.14× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,800.0 | 435.0 | 4.14× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 727.7 | 175.8 | 4.14× faster |
| sort | 16 × 64, bool, strided axis 0 | 12,530.0 | 3,024.5 | 4.14× faster |
| repeat | 1,024 elements | 1,894.0 | 457.0 | 4.14× faster |
| degrees | 1,024 elements | 1,211.0 | 292.0 | 4.15× faster |
| operator.matmul | 3 elements | 437.7 | 105.5 | 4.15× faster |
| zeros like: dtype=bool | 8 elements | 830.0 | 200.0 | 4.15× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,400.0 | 1,300.0 | 4.15× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 725.0 | 174.2 | 4.16× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,500.0 | 600.0 | 4.17× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,500.0 | 600.0 | 4.17× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,000.0 | 1,200.0 | 4.17× faster |
| dot | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 27,764.7 | 6,662.0 | 4.17× faster |
| count nonzero | 128 values, packed bool | 216.8 | 52.0 | 4.17× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 445.5 | 106.6 | 4.18× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 727.0 | 173.8 | 4.18× faster |
| integer divide | 1,024 elements, int64 | 1,339.4 | 319.1 | 4.20× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,100.0 | 500.0 | 4.20× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,100.0 | 500.0 | 4.20× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,660.0 | 870.0 | 4.21× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 733.2 | 174.2 | 4.21× faster |
| deg2rad | 1,024 elements | 1,275.9 | 302.2 | 4.22× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,800.0 | 900.0 | 4.22× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 868.0 | 205.5 | 4.22× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 198.4 | 46.9 | 4.23× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,247.7 | 766.4 | 4.24× faster |
| Array method: sum | 3 elements | 383.3 | 90.4 | 4.24× faster |
| Broadcast assignment | 4 × 8 × 32 × 2, stepped float64 | 3,511.3 | 827.8 | 4.24× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 477.3 | 112.5 | 4.24× faster |
| interp | 3 elements | 577.8 | 136.0 | 4.25× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,760.0 | 885.0 | 4.25× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,400.0 | 800.0 | 4.25× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,110.0 | 495.0 | 4.26× faster |
| interp.unordered | 3 elements | 582.8 | 136.5 | 4.27× faster |
| full | 3 elements | 525.0 | 122.8 | 4.28× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 742.2 | 173.4 | 4.28× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 733.0 | 171.2 | 4.28× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 783.6 | 182.8 | 4.29× faster |
| meshgrid | two 32-element vectors | 8,389.0 | 1,953.5 | 4.29× faster |
| full like | 3 elements | 678.3 | 157.5 | 4.31× faster |
| broadcast shapes | 3 elements | 965.8 | 224.2 | 4.31× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 195.3 | 45.3 | 4.31× faster |
| broadcast shapes | 1,024 elements | 964.3 | 223.5 | 4.31× faster |
| unique: multidimensional input | 128 × 8 × 4, strided int64, all options | 108,431.2 | 25,119.5 | 4.32× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,424.2 | 560.9 | 4.32× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,120.0 | 490.0 | 4.33× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 196.9 | 45.3 | 4.35× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,203.0 | 276.3 | 4.35× faster |
| mean | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 4,730.2 | 1,086.2 | 4.35× faster |
| sort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 5,024.0 | 1,153.3 | 4.36× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,830.0 | 420.0 | 4.36× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,800.0 | 1,100.0 | 4.36× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,800.0 | 1,100.0 | 4.36× faster |
| array | 1,024 elements | 18,613.0 | 4,262.0 | 4.37× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,101.6 | 709.4 | 4.37× faster |
| vecdot | 4,096 values per vector, stepped bool vectors, first pair true | 399.3 | 91.2 | 4.38× faster |
| Arguments: searchsorted right | 8 elements | 725.2 | 165.5 | 4.38× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 192.2 | 43.8 | 4.39× faster |
| rad2deg | 1,024 elements | 1,298.1 | 295.6 | 4.39× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 862.1 | 196.1 | 4.40× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,200.0 | 500.0 | 4.40× faster |
| zeros like: dtype=bool | 512 elements | 880.0 | 200.0 | 4.40× faster |
| in-place mod | 1,024 elements | 2,200.0 | 500.0 | 4.40× faster |
| Output reuse: amax | 512 × 3, float64 | 8,496.5 | 1,929.5 | 4.40× faster |
| Output reuse: not equal | 8 × 3, float64 | 352.5 | 80.0 | 4.41× faster |
| Output reuse: equal | 8 × 3, float64 | 354.0 | 80.3 | 4.41× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 200.0 | 45.3 | 4.42× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,300.0 | 1,200.0 | 4.42× faster |
| Slice assignment | 4 × 4 × 8, int64 to float64, reversed middle axis | 320.3 | 72.5 | 4.42× faster |
| zeros like: dtype=int | 8 elements | 840.0 | 190.0 | 4.42× faster |
| zeros like: dtype=float | 8 elements | 840.0 | 190.0 | 4.42× faster |
| indices | 32 × 32 | 2,559.5 | 578.0 | 4.43× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,390.0 | 990.0 | 4.43× faster |
| vecdot | 1,024 elements | 904.2 | 203.5 | 4.44× faster |
| radians | 1,024 elements | 1,277.9 | 287.0 | 4.45× faster |
| linspace: endpoint=False | 512 samples | 2,850.0 | 640.0 | 4.45× faster |
| argsort | 16 × 64, bool, strided axis 0 | 13,345.5 | 2,995.2 | 4.46× faster |
| Output reuse: greater equal | 8 × 3, float64 | 352.0 | 79.0 | 4.46× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,050.0 | 460.0 | 4.46× faster |
| stack | 3 elements | 1,370.1 | 307.4 | 4.46× faster |
| Output reuse: less equal | 8 × 3, float64 | 353.0 | 79.0 | 4.47× faster |
| all | 1,024 elements | 1,380.3 | 308.9 | 4.47× faster |
| vecdot | 64 values per vector, stepped bool vectors, first pair true | 403.8 | 90.3 | 4.47× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 26,145.0 | 5,845.0 | 4.47× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 3,790.6 | 842.2 | 4.50× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,760.0 | 390.0 | 4.51× faster |
| argsort | 64 × 64, bool, strided axis 0 | 26,892.5 | 5,956.3 | 4.51× faster |
| Output reuse: greater | 8 × 3, float64 | 357.0 | 79.0 | 4.52× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,059.0 | 455.0 | 4.53× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,735.8 | 825.5 | 4.53× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 749.6 | 165.6 | 4.53× faster |
| Output reuse: less | 8 × 3, float64 | 359.0 | 79.3 | 4.53× faster |
| argsort | 16 × 64, finite float64, strided axis 0 | 7,217.0 | 1,592.3 | 4.53× faster |
| Arguments: index range | 8 × 3, float64 | 1,394.8 | 307.5 | 4.54× faster |
| repeat | 3 elements | 640.0 | 140.7 | 4.55× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 11,414.4 | 2,500.8 | 4.56× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 11,376.6 | 2,489.8 | 4.57× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,490.0 | 326.0 | 4.57× faster |
| argsort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 53,640.7 | 11,713.5 | 4.58× faster |
| 3D vector dot product | pre-existing rows | 366.9 | 80.1 | 4.58× faster |
| sort | 16 × 64, int64, wide range, strided axis 0 | 5,058.7 | 1,103.8 | 4.58× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 5,500.0 | 1,200.0 | 4.58× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 5,500.0 | 1,200.0 | 4.58× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,900.0 | 1,500.0 | 4.60× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,286.3 | 496.1 | 4.61× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,346.9 | 507.8 | 4.62× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,700.0 | 800.0 | 4.62× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 11,603.9 | 2,507.0 | 4.63× faster |
| Output reuse: round | 512 × 3, float64 | 938.8 | 202.7 | 4.63× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,377.4 | 1,160.2 | 4.63× faster |
| operator.matmul | 1,024 elements | 871.0 | 187.5 | 4.65× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,666.0 | 787.5 | 4.66× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 203.9 | 43.8 | 4.66× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,050.0 | 440.0 | 4.66× faster |
| 2D vector cross product | pre-existing rows | 354.3 | 75.9 | 4.67× faster |
| hypot | 1,024 elements | 4,254.7 | 910.8 | 4.67× faster |
| ptp | 1,024 elements | 1,712.2 | 366.2 | 4.68× faster |
| unique with inverse indices | 512 elements, int64, reversed | 11,700.0 | 2,500.0 | 4.68× faster |
| sort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 47,940.2 | 10,242.5 | 4.68× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,810.0 | 600.0 | 4.68× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,688.3 | 787.1 | 4.69× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 3,000.0 | 640.0 | 4.69× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,541.4 | 540.6 | 4.70× faster |
| unique: return index | 512 elements | 8,610.0 | 1,830.0 | 4.70× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 3,796.1 | 805.9 | 4.71× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 11,782.4 | 2,500.0 | 4.71× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,203.5 | 679.7 | 4.71× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| cumsum | 1,024 elements | 4,809.7 | 1,018.3 | 4.72× faster |
| argwhere | 1,024 elements | 3,487.6 | 737.4 | 4.73× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 11,600.0 | 2,450.0 | 4.73× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,275.0 | 480.0 | 4.74× faster |
| inner | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 27,893.2 | 5,880.2 | 4.74× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,800.0 | 800.0 | 4.75× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,800.0 | 800.0 | 4.75× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,800.0 | 800.0 | 4.75× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,395.7 | 293.5 | 4.76× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 788.7 | 165.6 | 4.76× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,028.9 | 635.5 | 4.77× faster |
| dot | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 220,229.1 | 46,182.2 | 4.77× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,350.0 | 700.0 | 4.79× faster |
| distance | 1,024 elements | 1,907.6 | 398.4 | 4.79× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,115.6 | 1,068.0 | 4.79× faster |
| around | 1,024 elements | 951.0 | 198.5 | 4.79× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 3,806.0 | 794.0 | 4.79× faster |
| clip | 1,024 elements | 1,814.7 | 378.5 | 4.79× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,046.1 | 634.0 | 4.80× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 421.8 | 87.5 | 4.82× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 2,948.1 | 610.9 | 4.83× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,812.9 | 789.5 | 4.83× faster |
| Output reuse: prod | 512 × 3, float64 | 4,396.5 | 909.7 | 4.83× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 430.2 | 89.0 | 4.83× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,740.0 | 980.0 | 4.84× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 30,400.0 | 6,270.0 | 4.85× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,624.0 | 334.0 | 4.86× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step -1 | 1,749.0 | 359.2 | 4.87× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,341.4 | 275.4 | 4.87× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,900.0 | 800.0 | 4.88× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,900.0 | 800.0 | 4.88× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,900.0 | 800.0 | 4.88× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,359.8 | 278.9 | 4.88× faster |
| Output reuse: radians | 512 × 3, float64 | 1,621.7 | 332.3 | 4.88× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, row-major output | 25,911.3 | 5,288.2 | 4.90× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,400.0 | 1,100.0 | 4.91× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step 2 | 1,754.8 | 357.3 | 4.91× faster |
| 2D vector dot product | pre-existing rows | 373.1 | 75.9 | 4.92× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,276.2 | 664.8 | 4.93× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step -1 | 1,676.7 | 340.2 | 4.93× faster |
| dot | 1,024 elements | 825.9 | 167.1 | 4.94× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 2,030.0 | 410.0 | 4.95× faster |
| Output reuse: stack | 8 × 3, float64 | 1,700.0 | 342.7 | 4.96× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,314.1 | 264.8 | 4.96× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,308.2 | 1,069.1 | 4.97× faster |
| Row scatter | 4 × 4 × 8, int64 to float64, reversed row indices | 733.8 | 147.7 | 4.97× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,790.0 | 360.0 | 4.97× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,890.0 | 380.0 | 4.97× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 3,937.9 | 791.4 | 4.98× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,045.0 | 210.0 | 4.98× faster |
| unique: multidimensional input | 8 × 8 × 4, strided int64, all options | 13,628.2 | 2,738.5 | 4.98× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,000.0 | 800.0 | 5.00× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,500.0 | 1,100.0 | 5.00× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,500.0 | 700.0 | 5.00× faster |
| zeros like: dtype=float | 512 elements | 1,050.0 | 210.0 | 5.00× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,800.0 | 360.0 | 5.00× faster |
| Output reuse: argmin | 8 × 3, float64 | 734.0 | 146.8 | 5.00× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step 2 | 1,696.8 | 338.5 | 5.01× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 836.3 | 166.8 | 5.01× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,102.7 | 618.8 | 5.01× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,505.5 | 698.8 | 5.02× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 369.2 | 73.5 | 5.02× faster |
| dot | 3 elements | 402.6 | 80.1 | 5.03× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 3,781.0 | 752.2 | 5.03× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 29,740.0 | 5,910.0 | 5.03× faster |
| broadcast to | 1,024 elements | 1,719.0 | 341.2 | 5.04× faster |
| Output reuse: argmax | 8 × 3, float64 | 734.3 | 145.7 | 5.04× faster |
| Truth queries: nonzero | 8 × 32 × 32, float64, reversed batches, stepped last axis | 34,362.7 | 6,817.0 | 5.04× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,815.0 | 360.0 | 5.04× faster |
| broadcast to | 3 elements | 1,743.5 | 345.5 | 5.05× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,309.4 | 259.0 | 5.06× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,484.8 | 689.1 | 5.06× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,484.8 | 490.2 | 5.07× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 2,486.7 | 489.5 | 5.08× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 30,480.0 | 5,970.0 | 5.11× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,400.0 | 1,250.0 | 5.12× faster |
| moveaxis | 16 × 64 | 2,150.8 | 419.8 | 5.12× faster |
| inner | 1,024 elements | 950.7 | 185.5 | 5.13× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 770.3 | 150.0 | 5.14× faster |
| Output reuse: right shift | 8 × 3, int64 | 424.0 | 82.5 | 5.14× faster |
| round | 1,024 elements | 895.7 | 174.2 | 5.14× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,600.0 | 700.0 | 5.14× faster |
| Typed indices: repeat | 32 indices, int64 vector, strided int64 counts | 784.8 | 152.5 | 5.15× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,110.0 | 410.0 | 5.15× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,336.7 | 259.4 | 5.15× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,139.1 | 608.6 | 5.16× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,200.0 | 1,200.0 | 5.17× faster |
| moveaxis | 1 × 3 | 2,186.5 | 423.0 | 5.17× faster |
| Output reuse: left shift | 8 × 3, int64 | 429.2 | 83.0 | 5.17× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,435.5 | 277.3 | 5.18× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 332.8 | 64.1 | 5.19× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 332.8 | 64.1 | 5.19× faster |
| zeros like: dtype=int | 512 elements | 1,040.0 | 200.0 | 5.20× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,445.0 | 470.0 | 5.20× faster |
| prod | 1,024 elements | 2,397.0 | 460.5 | 5.21× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,303.0 | 825.8 | 5.21× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,766.0 | 912.5 | 5.22× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 2,518.0 | 479.7 | 5.25× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,089.1 | 588.3 | 5.25× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 2,643.4 | 503.1 | 5.25× faster |
| linalg.norm | 4 × 8, float64, ord=2.5 | 2,863.7 | 545.0 | 5.25× faster |
| Strided predicates: isneginf | 128 × 256, float64, transposed, column-major output | 9,436.2 | 1,793.2 | 5.26× faster |
| linalg.det | 32 × 32 | 6,375.2 | 1,211.1 | 5.26× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,762.0 | 333.8 | 5.28× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,700.0 | 700.0 | 5.29× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,700.0 | 700.0 | 5.29× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 889.1 | 168.0 | 5.29× faster |
| interp | 1,024 elements | 3,434.3 | 648.5 | 5.30× faster |
| squared length | 1,024 elements | 851.6 | 160.5 | 5.31× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 2,682.8 | 505.5 | 5.31× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,499.2 | 282.4 | 5.31× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,860.0 | 914.2 | 5.32× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,499.2 | 282.0 | 5.32× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 465.5 | 87.5 | 5.32× faster |
| determinant | 32 × 32 | 6,412.2 | 1,205.2 | 5.32× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,771.5 | 332.8 | 5.32× faster |
| bincount | 1,024 elements | 1,291.5 | 242.2 | 5.33× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| Arguments: array split axis | 512 × 3, float64 | 4,015.0 | 750.0 | 5.35× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,750.0 | 700.0 | 5.36× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 925.8 | 172.7 | 5.36× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 893.7 | 166.4 | 5.37× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,300.0 | 800.0 | 5.38× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,300.0 | 800.0 | 5.38× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 2,630.1 | 487.9 | 5.39× faster |
| inner | 3 elements | 518.5 | 96.0 | 5.40× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 895.3 | 165.6 | 5.41× faster |
| Arguments: prod dtype | 512 × 3, float64 | 6,780.0 | 1,250.0 | 5.42× faster |
| Output reuse: nansum | 512 × 3, float64 | 7,262.5 | 1,335.5 | 5.44× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,900.0 | 900.0 | 5.44× faster |
| Array method: mean | 1,024 elements | 1,785.2 | 327.3 | 5.45× faster |
| Output reuse: sum Boolean rows | 8 × 64, bool | 1,568.8 | 286.8 | 5.47× faster |
| nonzero | 1,024 elements | 2,449.5 | 447.8 | 5.47× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,410.0 | 440.0 | 5.48× faster |
| Typed indices: take | 32 indices, transposed int64 matrix, wrap mode | 7,251.0 | 1,321.5 | 5.49× faster |
| sort | 16 × 64, finite float64, strided axis 0 | 7,477.2 | 1,359.5 | 5.50× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,038.2 | 1,643.0 | 5.50× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,568.0 | 648.2 | 5.50× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,320.0 | 420.0 | 5.52× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,280.1 | 412.5 | 5.53× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,920.2 | 526.0 | 5.55× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,516.2 | 453.2 | 5.55× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,000.0 | 900.0 | 5.56× faster |
| Arguments: array split axis | 8 × 3, float64 | 4,004.5 | 719.2 | 5.57× faster |
| hstack | 3 elements | 893.6 | 160.4 | 5.57× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,900.0 | 700.0 | 5.57× faster |
| Truth queries: argwhere | 8 × 32 × 32, float64, reversed batches, stepped last axis | 35,816.7 | 6,390.2 | 5.60× faster |
| 3D vector squared length | pre-existing rows | 397.1 | 70.8 | 5.61× faster |
| inner | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 216,717.6 | 38,618.7 | 5.61× faster |
| flatnonzero | 1,024 elements | 2,874.3 | 511.0 | 5.62× faster |
| Arguments: std ddof | 512 × 3, float64 | 15,270.0 | 2,710.0 | 5.63× faster |
| array split | 1,024 elements | 4,789.7 | 849.8 | 5.64× faster |
| Arguments: unique options | 512 elements | 16,785.0 | 2,975.0 | 5.64× faster |
| random.uniform | 3 elements | 1,277.3 | 226.2 | 5.65× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 9,036.7 | 1,600.0 | 5.65× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,232.5 | 217.0 | 5.68× faster |
| diagflat | 32 elements | 2,741.0 | 482.0 | 5.69× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 351.6 | 61.7 | 5.70× faster |
| split | 1,024 elements | 5,326.0 | 933.0 | 5.71× faster |
| 2D vector squared length | pre-existing rows | 399.5 | 69.9 | 5.72× faster |
| Array method: mean | 3 elements | 1,427.8 | 248.2 | 5.75× faster |
| Output reuse: stack | 512 × 3, float64 | 4,926.5 | 853.8 | 5.77× faster |
| Strided predicates: isposinf | 128 × 256, float64, transposed, column-major output | 10,181.7 | 1,763.2 | 5.77× faster |
| 2D roll | 48 × 64, shifts (1, -1) | 6,682.2 | 1,152.5 | 5.80× faster |
| amin | 1,024 elements | 1,078.7 | 185.4 | 5.82× faster |
| array split | 3 elements | 4,097.0 | 703.7 | 5.82× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 360.2 | 61.7 | 5.84× faster |
| meshgrid | two 3-element vectors | 7,613.0 | 1,303.3 | 5.84× faster |
| isneginf | 1,024 elements | 1,270.2 | 216.3 | 5.87× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,316.8 | 224.2 | 5.87× faster |
| ones | 3 elements | 537.4 | 91.3 | 5.89× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,060.0 | 180.0 | 5.89× faster |
| ravel multi index | 1,024 elements | 3,780.0 | 641.5 | 5.89× faster |
| squared length | 3 elements | 413.4 | 70.1 | 5.90× faster |
| Output reuse: logical and | 512 × 3, float64 | 1,757.5 | 296.2 | 5.93× faster |
| Output reuse: nansum along axis 1 | 512 × 64, float64, finite/NaN | 28,757.5 | 4,832.5 | 5.95× faster |
| unique: return index, return counts, return inverse | 512 elements | 16,835.0 | 2,825.0 | 5.96× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 877.7 | 146.9 | 5.97× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 364.1 | 60.9 | 5.98× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,820.0 | 470.0 | 6.00× faster |
| Array protocol: contains | 1,024 int64 elements | 1,221.2 | 202.8 | 6.02× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,477.7 | 411.3 | 6.02× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 925.0 | 153.1 | 6.04× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,460.0 | 570.0 | 6.07× faster |
| amax | 1,024 elements | 1,071.7 | 176.5 | 6.07× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,669.2 | 932.8 | 6.08× faster |
| expand dims | 3 elements | 1,275.0 | 208.2 | 6.12× faster |
| take | 3 elements | 696.3 | 113.3 | 6.15× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 5,465.7 | 886.8 | 6.16× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,700.0 | 599.9 | 6.17× faster |
| isclose | 1,024 elements | 11,356.3 | 1,835.0 | 6.19× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| Arguments: var ddof | 512 × 3, float64 | 14,735.0 | 2,375.0 | 6.20× faster |
| Arguments: sort descending | 512 × 3, float64 | 6,960.0 | 1,120.0 | 6.21× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 369.5 | 59.4 | 6.22× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 15,585.0 | 2,500.0 | 6.23× faster |
| expand dims | 1,024 elements | 1,208.0 | 193.3 | 6.25× faster |
| Output reuse: std | 512 × 3, float64 | 16,479.5 | 2,620.5 | 6.29× faster |
| split | 3 elements | 4,795.0 | 762.2 | 6.29× faster |
| Arguments: var correction | 512 × 3, float64 | 14,640.0 | 2,315.0 | 6.32× faster |
| Broadcast assignment | 4 × 128 × 32 × 2, stepped float64 | 51,364.2 | 8,111.0 | 6.33× faster |
| around | 3 elements | 753.8 | 118.7 | 6.35× faster |
| Output reuse: var | 512 × 3, float64 | 15,902.0 | 2,503.0 | 6.35× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,335.0 | 210.0 | 6.36× faster |
| Output reuse: amin | 512 × 3, float64 | 8,495.7 | 1,335.2 | 6.36× faster |
| Arguments: std dtype | 512 × 3, float64 | 15,150.0 | 2,380.0 | 6.37× faster |
| Arguments: std correction | 512 × 3, float64 | 15,215.0 | 2,390.0 | 6.37× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,300.0 | 830.0 | 6.39× faster |
| sort | 64 × 64, bool, strided axis 0 | 24,816.0 | 3,883.0 | 6.39× faster |
| Arguments: var dtype | 512 × 3, float64 | 14,690.0 | 2,285.0 | 6.43× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,340.0 | 1,140.0 | 6.44× faster |
| zeros like | 1,024 elements | 1,009.1 | 156.4 | 6.45× faster |
| searchsorted | 3 elements | 669.2 | 103.7 | 6.45× faster |
| outer | 3 elements | 1,113.5 | 172.3 | 6.46× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,900.0 | 600.0 | 6.50× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,900.0 | 600.0 | 6.50× faster |
| linspace: dtype=int64 | 8 samples | 3,260.0 | 500.0 | 6.52× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,975.0 | 455.0 | 6.54× faster |
| dot | 4,096 values per vector, stepped bool vectors, no shared true value | 8,452.8 | 1,292.0 | 6.54× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,218.0 | 488.7 | 6.58× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,269.7 | 192.5 | 6.60× faster |
| diagflat | 3 elements | 2,430.0 | 368.0 | 6.60× faster |
| Arguments: argsort descending | 512 × 3, float64 | 7,405.0 | 1,120.0 | 6.61× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,275.0 | 492.2 | 6.65× faster |
| Strided predicates: isposinf | 256 × 128, float64, fully reversed | 13,286.4 | 1,995.1 | 6.66× faster |
| argsort | 3 elements, non-monotonic | 901.8 | 135.3 | 6.67× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,000.0 | 600.0 | 6.67× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,000.0 | 600.0 | 6.67× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,000.0 | 600.0 | 6.67× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,000.0 | 600.0 | 6.67× faster |
| linspace: dtype=float64 | 8 samples | 2,870.0 | 430.0 | 6.67× faster |
| Output reuse: take | 512 × 3, float64 | 2,408.0 | 360.7 | 6.68× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,700.0 | 999.9 | 6.70× faster |
| ones like | 3 elements | 864.8 | 128.2 | 6.75× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,750.0 | 1,000.0 | 6.75× faster |
| Output reuse: nanmin across rows | 8 × 33, float64 | 1,748.8 | 259.0 | 6.75× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,177.4 | 1,348.4 | 6.81× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,500.0 | 1,100.0 | 6.82× faster |
| unique: return index | 8 elements | 2,800.0 | 410.0 | 6.83× faster |
| Output reuse: nanmax across rows | 8 × 33, float64 | 1,689.5 | 246.8 | 6.85× faster |
| argmin | 1,024 elements | 1,219.2 | 177.3 | 6.88× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,156.2 | 167.5 | 6.90× faster |
| allclose | 1,024 elements | 11,835.2 | 1,713.7 | 6.91× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,770.5 | 256.0 | 6.92× faster |
| round | 3 elements | 668.3 | 95.8 | 6.98× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 7,350.0 | 1,050.0 | 7.00× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,700.0 | 1,100.0 | 7.00× faster |
| linspace: dtype=bool | 8 samples | 3,080.0 | 440.0 | 7.00× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,885.0 | 410.0 | 7.04× faster |
| isneginf | 3 elements | 870.2 | 123.5 | 7.05× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,658.0 | 235.0 | 7.06× faster |
| unique with inverse indices | 512 elements, float64, reversed | 12,700.0 | 1,800.0 | 7.06× faster |
| linspace | 1,024 elements | 3,367.4 | 474.9 | 7.09× faster |
| tile | 1,024 elements | 2,413.0 | 340.3 | 7.09× faster |
| Arguments: interp period | 8 elements | 5,739.5 | 809.3 | 7.09× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 7,100.0 | 1,000.0 | 7.10× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 533.0 | 75.0 | 7.11× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,675.0 | 3,590.0 | 7.15× faster |
| linspace: retstep=True | 8 samples | 2,650.0 | 370.0 | 7.16× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,290.0 | 180.0 | 7.17× faster |
| cumsum | 3 elements | 1,049.0 | 146.3 | 7.17× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,200.0 | 1,000.0 | 7.20× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,287.9 | 317.2 | 7.21× faster |
| argmin | 3 elements | 808.0 | 112.0 | 7.21× faster |
| dot | 64 values per vector, stepped bool vectors, no shared true value | 543.5 | 75.2 | 7.23× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,825.0 | 390.0 | 7.24× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 3,045.0 | 420.0 | 7.25× faster |
| Array method: all | 3 elements | 638.2 | 87.7 | 7.28× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,099.2 | 425.8 | 7.28× faster |
| linspace: endpoint=False | 8 samples | 2,475.0 | 340.0 | 7.28× faster |
| argmax | 3 elements | 810.3 | 109.8 | 7.38× faster |
| sum | 1,024 elements | 1,148.5 | 155.5 | 7.39× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,700.0 | 500.0 | 7.40× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 5,200.0 | 700.0 | 7.43× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 5,200.0 | 700.0 | 7.43× faster |
| isposinf | 1,024 elements | 1,617.3 | 216.2 | 7.48× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 25,640.0 | 3,390.0 | 7.56× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,056.8 | 139.5 | 7.58× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,200.0 | 950.0 | 7.58× faster |
| Truth queries: count nonzero | 3 × 6 × 4, float64, stepped last axis, axis 0 | 1,850.0 | 242.8 | 7.62× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 483.6 | 63.3 | 7.64× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,960.5 | 256.3 | 7.65× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 490.6 | 64.1 | 7.65× faster |
| zeros like | 3 elements | 722.8 | 94.0 | 7.69× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,200.0 | 800.0 | 7.75× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 496.9 | 64.1 | 7.75× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,273.5 | 164.2 | 7.76× faster |
| Output reuse: sum | 8 × 3, float64 | 1,288.5 | 165.2 | 7.80× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 500.0 | 64.1 | 7.80× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 27,700.0 | 3,530.0 | 7.85× faster |
| Strided predicates: isneginf | 16 × 8, float64, transposed, column-major output | 800.5 | 102.0 | 7.85× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,045.0 | 3,430.0 | 7.88× faster |
| interp | 128 × 128, strided float64 queries, 128 samples | 549,064.9 | 69,352.5 | 7.92× faster |
| indices | 2 × 2 | 1,794.0 | 226.2 | 7.93× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,350.0 | 800.0 | 7.94× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 27,180.0 | 3,420.0 | 7.95× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 490.6 | 61.7 | 7.95× faster |
| cumprod | 3 elements | 999.5 | 125.3 | 7.98× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 12,800.0 | 1,600.0 | 8.00× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 6,400.0 | 800.0 | 8.00× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,400.0 | 800.0 | 8.00× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,400.0 | 800.0 | 8.00× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,200.0 | 899.9 | 8.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 491.4 | 60.9 | 8.07× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 28,945.0 | 3,580.0 | 8.09× faster |
| ptp | 3 elements | 1,427.7 | 175.8 | 8.12× faster |
| Output reuse: amax | 8 × 3, float64 | 1,271.5 | 156.5 | 8.12× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,500.0 | 800.0 | 8.12× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 29,110.0 | 3,560.0 | 8.18× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 1,362.5 | 166.4 | 8.19× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,312.9 | 160.2 | 8.20× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 1,582.8 | 193.0 | 8.20× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 14,090.0 | 1,715.0 | 8.22× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,805.0 | 3,370.0 | 8.25× faster |
| interp.unordered | 1,024 elements | 45,449.3 | 5,479.3 | 8.29× faster |
| Output reuse: prod | 8 × 3, float64 | 1,182.7 | 141.5 | 8.36× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,700.0 | 800.0 | 8.38× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 1,615.6 | 192.2 | 8.41× faster |
| Output reuse: cumsum | 8 × 12, float64, transposed, axis 0 | 1,577.5 | 187.5 | 8.41× faster |
| 3D vector squared distance | pre-existing rows | 642.3 | 76.3 | 8.42× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,900.0 | 700.0 | 8.43× faster |
| interp.periodic | 3 elements | 5,679.5 | 671.8 | 8.45× faster |
| Order queries: searchsorted | 4,096 float64 values, 32 × 32 queries, strided | 41,948.0 | 4,958.5 | 8.46× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,800.0 | 800.0 | 8.50× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,800.0 | 800.0 | 8.50× faster |
| Output reuse: logical and | 8 × 3, float64 | 841.5 | 99.0 | 8.50× faster |
| isposinf | 3 elements | 1,081.2 | 127.0 | 8.51× faster |
| 2D vector squared distance | pre-existing rows | 628.2 | 73.2 | 8.58× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,520.0 | 410.0 | 8.59× faster |
| any | 3 elements | 1,401.7 | 160.5 | 8.73× faster |
| squared distance | 3 elements | 642.1 | 72.9 | 8.81× faster |
| prod | 3 elements | 1,029.0 | 116.5 | 8.83× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,731.7 | 196.0 | 8.84× faster |
| Output reuse: cumprod | 8 × 12, float64, packed, axis 0 | 1,591.5 | 178.2 | 8.93× faster |
| Output reuse: amin | 8 × 3, float64 | 1,279.8 | 143.2 | 8.94× faster |
| cross | 1,024 × 3 | 16,314.0 | 1,823.8 | 8.95× faster |
| dot | 64 values per vector, stepped bool vectors, first pair true | 497.0 | 55.5 | 8.95× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,352.5 | 150.5 | 8.99× faster |
| any | 1,024 elements | 1,474.7 | 164.0 | 8.99× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,277.5 | 142.0 | 9.00× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,300.5 | 700.0 | 9.00× faster |
| Truth queries: any | 3 × 6 × 4, float64, stepped last axis, all zeros | 1,270.2 | 140.5 | 9.04× faster |
| mean | 1,024 elements | 1,993.8 | 220.0 | 9.06× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,350.7 | 148.5 | 9.10× faster |
| Output reuse: any | 8 × 3, float64 | 1,278.7 | 140.5 | 9.10× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 10,145.0 | 1,110.0 | 9.14× faster |
| Output reuse: logical or | 8 × 3, float64 | 847.5 | 92.7 | 9.14× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,470.0 | 270.0 | 9.15× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 10,155.0 | 1,110.0 | 9.15× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,475.0 | 270.0 | 9.17× faster |
| var | 1,024 elements | 5,731.3 | 624.5 | 9.18× faster |
| clip | 3 elements | 1,373.5 | 148.6 | 9.24× faster |
| Output reuse: all | 8 × 3, float64 | 1,301.2 | 139.8 | 9.31× faster |
| std | 1,024 elements | 6,126.8 | 656.7 | 9.33× faster |
| Strided predicates: isneginf | 8 × 16, float64, fully reversed | 1,148.3 | 122.5 | 9.37× faster |
| Output reuse: round | 8 × 3, float64 | 715.5 | 76.0 | 9.41× faster |
| squared length | 16,384 values, stepped bool | 5,433.5 | 574.7 | 9.45× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 10,875.0 | 1,150.0 | 9.46× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,750.0 | 185.0 | 9.46× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,625.3 | 170.0 | 9.56× faster |
| roll | 1,024 elements | 4,612.3 | 481.7 | 9.58× faster |
| 3D vector length (norm) | pre-existing rows | 763.4 | 79.5 | 9.60× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,582.2 | 164.2 | 9.64× faster |
| Order queries: argmin | 8 × 16 float64, reversed | 1,134.5 | 116.5 | 9.74× faster |
| dot | 4,096 values per vector, stepped bool vectors, first pair true | 542.8 | 55.7 | 9.75× faster |
| 2D vector length (norm) | pre-existing rows | 810.5 | 83.0 | 9.77× faster |
| Strided predicates: isposinf | 16 × 8, float64, transposed, column-major output | 1,024.0 | 104.3 | 9.82× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,000.0 | 600.0 | 10.00× faster |
| linalg.norm | 3 elements | 790.5 | 78.8 | 10.03× faster |
| amax | 3 elements | 928.9 | 92.5 | 10.04× faster |
| 2D vector distance | pre-existing rows | 1,054.0 | 104.1 | 10.12× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,100.0 | 600.0 | 10.17× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,966.0 | 193.0 | 10.19× faster |
| 3D vector distance | pre-existing rows | 1,054.5 | 102.9 | 10.25× faster |
| sum | 3 elements | 960.7 | 93.3 | 10.30× faster |
| Truth queries: argwhere | 3 × 6 × 4, float64, reversed batches, stepped last axis | 2,552.3 | 246.7 | 10.35× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 8,915.0 | 850.0 | 10.49× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,300.0 | 600.0 | 10.50× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 2,000.0 | 190.0 | 10.53× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,056.6 | 195.3 | 10.53× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,638.7 | 155.5 | 10.54× faster |
| 2D roll | 8 × 12, shifts (1, -1) | 5,986.8 | 567.2 | 10.56× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 20,066.5 | 1,896.2 | 10.58× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,066.8 | 195.3 | 10.58× faster |
| amin | 3 elements | 967.9 | 90.5 | 10.70× faster |
| unique with inverse indices | 8 elements, int64, reversed | 6,500.0 | 600.0 | 10.83× faster |
| sort | 1,024 elements, non-monotonic, repeated | 19,068.8 | 1,746.0 | 10.92× faster |
| Output reuse: cumsum | 8 × 12, float64, reversed, flattened | 1,758.8 | 161.0 | 10.92× faster |
| Output reuse: isneginf | 8 × 3, float64 | 805.0 | 73.3 | 10.98× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 6,600.0 | 600.0 | 11.00× faster |
| Strided predicates: isposinf | 8 × 16, float64, fully reversed | 1,439.7 | 130.0 | 11.07× faster |
| Output reuse: take | 8 × 3, float64 | 1,159.0 | 104.5 | 11.09× faster |
| distance | 3 elements | 1,152.6 | 103.9 | 11.09× faster |
| linspace: array endpoints, axis=1 | 512 samples | 12,200.0 | 1,085.0 | 11.24× faster |
| Output reuse: any | 512 × 3, float64 | 5,174.0 | 457.0 | 11.32× faster |
| all | 3 elements | 1,125.2 | 98.3 | 11.45× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,188.5 | 103.7 | 11.46× faster |
| mean | 3 elements | 1,784.7 | 154.7 | 11.54× faster |
| Truth queries: count nonzero | 8 × 12, float64, packed, axis 0 | 1,786.2 | 153.3 | 11.65× faster |
| random.randint | 3 elements | 2,732.3 | 234.3 | 11.66× faster |
| fabs | 1,024 elements | 2,292.2 | 194.5 | 11.79× faster |
| unique with inverse indices | 8 elements, float64, reversed | 7,100.0 | 600.0 | 11.83× faster |
| linalg.det | 3 × 3 | 1,552.6 | 130.8 | 11.87× faster |
| linspace | 3 elements | 2,478.6 | 207.3 | 11.96× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 7,200.0 | 600.0 | 12.00× faster |
| Strided predicates: contains | 4 × 8 × 4, float64, absent value, reversed batches, stepped last axis | 1,493.5 | 124.3 | 12.02× faster |
| Output reuse: cumsum | 512 × 32, float64, transposed, axis 0 | 97,359.0 | 8,097.7 | 12.02× faster |
| determinant | 3 × 3 | 1,653.4 | 136.4 | 12.12× faster |
| nansum | 1,024 elements, finite/NaN | 4,616.7 | 378.0 | 12.21× faster |
| Output reuse: all | 512 × 3, float64 | 5,247.7 | 419.5 | 12.51× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,071.9 | 162.5 | 12.75× faster |
| 2D tile | 2 × 3, reps (2, 2) | 2,236.8 | 175.3 | 12.76× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,870.5 | 142.2 | 13.15× faster |
| Output reuse: clip | 8 × 3, float64 | 1,408.0 | 106.5 | 13.22× faster |
| normalize | 3 elements | 1,248.9 | 94.4 | 13.23× faster |
| 3D vector normalization | pre-existing rows | 1,194.6 | 89.1 | 13.41× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 28,095.0 | 2,095.0 | 13.41× faster |
| unique: multidimensional rows | 128 × 8 × 4, strided int64, all options | 117,203.9 | 8,726.7 | 13.43× faster |
| Strided predicates: isfinite | 4 × 32 × 32, int64, reversed batches, stepped last axis | 2,072.2 | 153.5 | 13.50× faster |
| unique: return counts | 8 elements | 5,020.0 | 370.0 | 13.57× faster |
| 2D vector normalization | pre-existing rows | 1,208.3 | 88.7 | 13.62× faster |
| argwhere | 3 elements | 1,633.7 | 117.5 | 13.90× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,267.6 | 162.5 | 13.95× faster |
| tile | 3 elements | 2,075.2 | 148.7 | 13.96× faster |
| Output reuse: mean | 8 × 3, float64 | 2,216.2 | 158.8 | 13.96× faster |
| roll | 3 elements | 4,478.5 | 320.2 | 13.99× faster |
| Output reuse: isposinf | 8 × 3, float64 | 976.5 | 69.5 | 14.05× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,262.9 | 160.2 | 14.13× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 30,674.9 | 2,170.0 | 14.14× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 31,169.9 | 2,185.0 | 14.27× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 30,450.0 | 2,100.0 | 14.50× faster |
| linspace: array endpoints, axis=1 | 8 samples | 7,840.0 | 540.0 | 14.52× faster |
| Output reuse: var | 8 × 3, float64 | 5,122.3 | 348.0 | 14.72× faster |
| unique: return index, return counts, return inverse | 8 elements | 8,865.0 | 595.0 | 14.90× faster |
| Output reuse: cumprod | 512 × 32, float64, packed, axis 0 | 57,795.2 | 3,855.0 | 14.99× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,625.5 | 507.0 | 15.04× faster |
| Arguments: unique equal nan | 8 elements | 4,937.5 | 325.5 | 15.17× faster |
| Output reuse: std | 8 × 3, float64 | 5,732.5 | 375.5 | 15.27× faster |
| random.seed | seed value | 1,512.5 | 98.8 | 15.31× faster |
| nanmax | 3 elements, finite/NaN | 1,766.2 | 115.0 | 15.36× faster |
| nanmin | 3 elements, finite/NaN | 1,710.5 | 110.5 | 15.48× faster |
| Array protocol: contains | 3 int64 elements | 1,021.5 | 64.5 | 15.84× faster |
| sum | 128 values, packed bool | 1,437.0 | 89.7 | 16.02× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,052.5 | 190.2 | 16.05× faster |
| Arguments: unique options | 8 elements | 8,600.5 | 534.5 | 16.09× faster |
| Output reuse: logical or | 512 × 3, float64 | 1,781.5 | 109.0 | 16.34× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,345.2 | 326.3 | 16.38× faster |
| mean method: out | 512 × 4 × 3, float64 | 27,380.0 | 1,660.0 | 16.49× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 28,960.0 | 1,750.0 | 16.55× faster |
| Output reuse: nansum along axis 1 | 8 × 33, float64, finite/NaN | 2,859.5 | 168.0 | 17.02× faster |
| mean function: out | 512 × 4 × 3, float64 | 29,310.0 | 1,710.0 | 17.14× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,622.0 | 150.0 | 17.48× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,685.3 | 324.5 | 17.52× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 28,775.0 | 1,630.0 | 17.65× faster |
| Arguments: var correction | 8 × 3, float64 | 5,361.2 | 298.0 | 17.99× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,936.2 | 321.0 | 18.49× faster |
| Output reuse: sin | 4 × 512 × 8, stepped int64 input and float64 output | 254,861.0 | 13,694.6 | 18.61× faster |
| sum method: out | 512 × 4 × 3, float64 | 25,765.0 | 1,380.0 | 18.67× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 26,075.0 | 1,390.0 | 18.76× faster |
| Arguments: std correction | 8 × 3, float64 | 5,583.3 | 293.5 | 19.02× faster |
| unique | 1,024 elements | 8,765.3 | 453.5 | 19.33× faster |
| allclose | 16 × 16, strided float64, broadcast column | 13,187.1 | 681.8 | 19.34× faster |
| sum function: out | 512 × 4 × 3, float64 | 27,840.0 | 1,420.0 | 19.61× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 27,995.0 | 1,425.0 | 19.65× faster |
| Typed indices: take | 32 indices, reversed float64 vector, Boolean indices | 4,418.0 | 224.5 | 19.68× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,585.5 | 278.8 | 20.03× faster |
| nansum | 3 elements, finite/NaN | 2,462.2 | 120.3 | 20.47× faster |
| Output reuse: ptp | 512 × 3, float64 | 17,215.0 | 835.3 | 20.61× faster |
| unique: return counts | 512 elements | 7,210.0 | 340.0 | 21.21× faster |
| isclose | 16 × 16, strided float64, broadcast column | 12,155.3 | 539.5 | 22.53× faster |
| isclose | 16 × 16, strided int64, broadcast column | 13,180.1 | 584.7 | 22.54× faster |
| unique | 3 elements | 4,900.0 | 197.5 | 24.81× faster |
| Typed indices: take | 1,024 indices, 65,536-element reversed float64 vector | 27,923.6 | 1,037.0 | 26.93× faster |
| Typed indices: take | 32 indices, reversed float64 vector, stepped int64 indices | 6,354.5 | 233.8 | 27.18× faster |
| unique: axis=0, return counts | 512 × 2 | 133,260.0 | 4,280.0 | 31.14× faster |
| unique: axis=0, return index | 8 × 2 | 16,030.0 | 505.0 | 31.74× faster |
| std | 3 elements | 5,184.5 | 162.5 | 31.90× faster |
| sum | 16,384 values, packed bool | 8,420.5 | 263.5 | 31.96× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 21,715.0 | 670.0 | 32.41× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 20,423.7 | 628.7 | 32.49× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 147,090.0 | 4,475.0 | 32.87× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 186,865.0 | 5,590.0 | 33.43× faster |
| unique: axis=0, return counts | 8 × 2 | 18,005.0 | 510.0 | 35.30× faster |
| unique: axis=0, return index | 512 × 2 | 139,875.0 | 3,860.0 | 36.24× faster |
| isclose | 3 elements | 9,292.5 | 253.5 | 36.66× faster |
| var | 3 elements | 4,836.3 | 123.8 | 39.07× faster |
| unique: multidimensional rows | 8 × 8 × 4, strided int64, all options | 74,389.5 | 1,824.3 | 40.78× faster |
| allclose | 3 elements | 10,183.5 | 160.0 | 63.65× faster |
| cross | 3 elements | 11,069.0 | 96.1 | 115.18× faster |
| 3D vector cross product | pre-existing rows | 11,059.0 | 91.8 | 120.47× faster |
| Array protocol: repr | 3 int64 elements | 13,015.0 | 105.7 | 123.13× faster |
| Typed indices: take | 32 indices, 65,536-element reversed float64 vector | 48,124.7 | 203.2 | 236.83× faster |
| coplanar | 4 points | 13,724.8 | 53.5 | 256.54× faster |
| coplanar | 1,024 points | 759,087.0 | 1,064.8 | 712.89× faster |
| get vector math | Python setting | — | 55.5 | — |
| set vector math | Python setting | — | 56.4 | — |
| vector math | Python setting | — | 971.8 | — |

**Inputs:** `rows` uses pre-existing vectors. `existing` uses a pre-existing
array row with a tuple; `indexed` includes retrieving that row during the
operation. Tuple left/right identifies its operand position.

Small-array cases use three elements; larger cases use 1,024 elements
(or the listed matrix or point dimensions). The 2D NumPy cross product
uses its scalar formula. NumPy distance, squared distance, squared length,
and normalization use equivalent expressions, not built-in functions.
Supplemental and public output-reuse timings use six alternating 200-call batches per backend.
Shape cases reorder or remove axes; sorts use non-monotonic input.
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
