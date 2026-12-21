# nvarray full benchmark (aarch64, linux)

**Run started** 2026-12-20 18:50 MST on **fluffy**

Transcendental math: **scalar default**

**4585 benchmark measurements** · **2291 NumPy comparisons**

nvarray faster than NumPy: **2285/2291**
Output reuse at or above 2.0× NumPy: **221/272**
Median nvarray vs NumPy: **3.17× faster** · Average nvarray vs NumPy: **4.83× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Column-major output rows time allocation. Output reuse rows supply a preallocated `out` and time the whole public call, including any intermediate allocations.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.
**Below 2.0×** marks an output reuse row below its speed target.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 53.5 | 56.2 | 1.05× slower |
| arctan2 **NumPy wins** | 1,024 elements | 8,415.5 | 8,640.2 | 1.03× slower |
| asarray **NumPy wins** | 1,024 elements | 66.0 | 67.7 | 1.03× slower |
| asarray **NumPy wins** | 3 elements | 66.3 | 68.0 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 66.2 | 67.7 | 1.02× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 67.0 | 67.3 | 1.00× slower |
| Array protocol: len | 3 int64 elements | 54.5 | 53.8 | 1.01× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 13,100.0 | 12,900.0 | 1.02× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,800.0 | 12,600.0 | 1.02× faster |
| Output reuse: log10 **Below 2.0×** | 512 × 3, float64 | 7,586.7 | 7,459.5 | 1.02× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 14,150.5 | 13,900.0 | 1.02× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 10,000.0 | 9,800.0 | 1.02× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 10,850.0 | 1.02× faster |
| Output reuse: log1p **Below 2.0×** | 512 × 3, float64 | 7,332.0 | 7,159.0 | 1.02× faster |
| Output reuse: sinh **Below 2.0×** | 512 × 3, float64 | 10,333.8 | 10,079.3 | 1.03× faster |
| sinh | 1,024 elements | 6,473.2 | 6,296.0 | 1.03× faster |
| Output reuse: arcsinh **Below 2.0×** | 512 × 3, float64 | 11,247.3 | 10,933.3 | 1.03× faster |
| arcsinh | 1,024 elements | 7,276.5 | 7,065.7 | 1.03× faster |
| Array method: tobytes | 1,024 elements | 218.1 | 211.6 | 1.03× faster |
| arctan | 1,024 elements | 3,466.2 | 3,358.5 | 1.03× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 14,250.0 | 13,800.0 | 1.03× faster |
| Output reuse: arcsin **Below 2.0×** | 512 × 3, float64 | 6,253.7 | 6,054.5 | 1.03× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 85,501.9 | 82,743.6 | 1.03× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 11,700.0 | 11,300.0 | 1.04× faster |
| Output reuse: cos **Below 2.0×** | 512 × 3, float64 | 5,806.2 | 5,602.5 | 1.04× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 11,400.0 | 11,000.0 | 1.04× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 11,300.0 | 10,900.0 | 1.04× faster |
| Array method: tolist | 3 elements | 127.5 | 122.9 | 1.04× faster |
| expm1 | 1,024 elements | 4,050.0 | 3,903.7 | 1.04× faster |
| Output reuse: expm1 **Below 2.0×** | 512 × 3, float64 | 5,885.7 | 5,672.0 | 1.04× faster |
| log10 | 1,024 elements | 5,330.7 | 5,122.5 | 1.04× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 10,200.0 | 9,800.0 | 1.04× faster |
| log1p | 1,024 elements | 5,016.2 | 4,817.0 | 1.04× faster |
| Output reuse: arctan **Below 2.0×** | 512 × 3, float64 | 4,988.0 | 4,782.5 | 1.04× faster |
| Output reuse: arccos **Below 2.0×** | 512 × 3, float64 | 6,504.0 | 6,235.3 | 1.04× faster |
| arccos | 1,024 elements | 4,512.1 | 4,322.7 | 1.04× faster |
| arcsin | 1,024 elements | 4,357.0 | 4,134.0 | 1.05× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 11,700.0 | 11,100.0 | 1.05× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,700.0 | 12,000.0 | 1.06× faster |
| Array method: tolist | 1,024 elements | 16,053.0 | 15,152.5 | 1.06× faster |
| cos | 1,024 elements | 4,425.1 | 4,176.8 | 1.06× faster |
| Output reuse: tan **Below 2.0×** | 512 × 3, float64 | 6,149.5 | 5,802.3 | 1.06× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 73,909.2 | 69,704.7 | 1.06× faster |
| Output reuse: sin **Below 2.0×** | 512 × 3, float64 | 6,237.5 | 5,845.0 | 1.07× faster |
| Output reuse: arctan2 **Below 2.0×** | 512 × 3, float64 | 11,635.2 | 10,719.0 | 1.09× faster |
| sin out | 512 elements | 2,360.0 | 2,170.0 | 1.09× faster |
| sin | 1,024 elements | 4,267.8 | 3,902.4 | 1.09× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 1,000.0 | 1.10× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 1,000.0 | 1.10× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 73,262.4 | 66,199.9 | 1.11× faster |
| Array method: tobytes | 3 elements | 101.5 | 91.7 | 1.11× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 59,505.9 | 53,683.4 | 1.11× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 900.0 | 1.11× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 900.0 | 1.11× faster |
| Arguments: array copy | 512 × 3, float64 | 145.0 | 130.0 | 1.12× faster |
| Arguments: asarray copy | 512 × 3, float64 | 145.0 | 130.0 | 1.12× faster |
| Arguments: asarray copy | 8 × 3, float64 | 118.0 | 105.0 | 1.12× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,216.5 | 1,082.1 | 1.12× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 900.0 | 800.0 | 1.12× faster |
| tan | 1,024 elements | 4,635.3 | 4,113.3 | 1.13× faster |
| Array method: tolist.rows | 3 × 3 float64 | 239.0 | 212.0 | 1.13× faster |
| Arguments: array copy | 8 × 3, float64 | 117.0 | 103.5 | 1.13× faster |
| Array method: transpose | 1,024 elements | 183.3 | 162.0 | 1.13× faster |
| Array method: transpose | 3 elements | 183.5 | 161.5 | 1.14× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 800.0 | 700.0 | 1.14× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 800.0 | 700.0 | 1.14× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 800.0 | 700.0 | 1.14× faster |
| power | 1,024 elements | 6,861.8 | 5,898.8 | 1.16× faster |
| Array method: reshape | 1,024 elements | 164.6 | 141.1 | 1.17× faster |
| Output reuse: power **Below 2.0×** | 512 × 3, float64 | 10,196.8 | 8,692.5 | 1.17× faster |
| Array protocol: reversed | 3 int64 elements | 274.2 | 232.5 | 1.18× faster |
| pow | 1,024 elements | 7,243.8 | 6,127.3 | 1.18× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 139.0 | 116.8 | 1.19× faster |
| log2 | 1,024 elements | 3,716.0 | 3,121.5 | 1.19× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 10,500.0 | 8,800.0 | 1.19× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 850.0 | 700.0 | 1.21× faster |
| Output reuse: log2 **Below 2.0×** | 512 × 3, float64 | 5,328.8 | 4,343.8 | 1.23× faster |
| Arguments: astype copy | 512 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 8,950.0 | 1.24× faster |
| Output reuse: log **Below 2.0×** | 512 × 3, float64 | 5,281.0 | 4,238.5 | 1.25× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| Array method: ravel | 3 elements | 110.8 | 87.2 | 1.27× faster |
| Array method: ravel | 1,024 elements | 111.0 | 87.3 | 1.27× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,400.0 | 1,100.0 | 1.27× faster |
| Output reuse: arcsinh **Below 2.0×** | 8 × 3, float64 | 392.3 | 305.2 | 1.29× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| log | 1,024 elements | 3,899.0 | 3,008.7 | 1.30× faster |
| Output reuse: sinh **Below 2.0×** | 8 × 3, float64 | 348.5 | 267.0 | 1.31× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,472.3 | 1,123.3 | 1.31× faster |
| Arguments: astype copy | 8 × 3, float64 | 134.0 | 101.5 | 1.32× faster |
| exp | 1,024 elements | 3,375.7 | 2,555.5 | 1.32× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,400.0 | 1,050.0 | 1.33× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,200.0 | 900.0 | 1.33× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 9,800.0 | 7,300.0 | 1.34× faster |
| Array method: reshape | 3 elements | 164.4 | 122.4 | 1.34× faster |
| Output reuse: exp **Below 2.0×** | 512 × 3, float64 | 4,608.7 | 3,413.2 | 1.35× faster |
| Output reuse: sin **Below 2.0×** | 4 × 4 × 8, stepped int64 input and float64 output | 1,187.2 | 877.8 | 1.35× faster |
| Output reuse: log10 **Below 2.0×** | 8 × 3, float64 | 324.0 | 238.8 | 1.36× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 10,000.0 | 7,300.0 | 1.37× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 800.0 | 1.38× faster |
| Output reuse: sqrt **Below 2.0×** | 512 × 3, float64 | 782.0 | 566.8 | 1.38× faster |
| zeros | 1,024 elements | 217.9 | 155.7 | 1.40× faster |
| Output reuse: log1p **Below 2.0×** | 8 × 3, float64 | 302.0 | 214.0 | 1.41× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 850.0 | 600.0 | 1.42× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,000.0 | 700.0 | 1.43× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,150.0 | 800.0 | 1.44× faster |
| Output reuse: expm1 **Below 2.0×** | 8 × 3, float64 | 291.3 | 201.2 | 1.45× faster |
| sqrt | 1,024 elements | 630.2 | 433.4 | 1.45× faster |
| Output reuse: arcsin **Below 2.0×** | 8 × 3, float64 | 289.3 | 198.5 | 1.46× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,100.0 | 750.0 | 1.47× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,965.8 | 4,001.8 | 1.49× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,200.0 | 800.0 | 1.50× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,200.0 | 800.0 | 1.50× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| in-place power | 3 elements | 600.0 | 400.0 | 1.50× faster |
| Output reuse: arctan **Below 2.0×** | 8 × 3, float64 | 287.0 | 190.2 | 1.51× faster |
| empty | 1,024 elements | 160.4 | 105.8 | 1.52× faster |
| float64 | scalar 1,024 | 123.0 | 80.8 | 1.52× faster |
| float64 | scalar 3 | 123.5 | 80.8 | 1.53× faster |
| nvarray | 3 elements | 134.6 | 87.5 | 1.54× faster |
| zeros | 3 elements | 129.2 | 83.7 | 1.54× faster |
| nvarray | 1,024 elements | 222.3 | 142.4 | 1.56× faster |
| empty | 3 elements | 131.9 | 84.2 | 1.57× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| Output reuse: arccos **Below 2.0×** | 8 × 3, float64 | 320.5 | 201.0 | 1.59× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 9,007.4 | 5,619.1 | 1.60× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,834.4 | 5,506.6 | 1.60× faster |
| sqrt out | 512 elements | 500.0 | 310.0 | 1.61× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 12,100.0 | 7,500.0 | 1.61× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 12,200.0 | 7,550.0 | 1.62× faster |
| Output reuse: tan **Below 2.0×** | 8 × 3, float64 | 308.3 | 187.8 | 1.64× faster |
| Output reuse: log2 **Below 2.0×** | 8 × 3, float64 | 279.8 | 169.5 | 1.65× faster |
| arcsinh | 3 elements | 268.8 | 162.8 | 1.65× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,140.6 | 5,530.9 | 1.65× faster |
| log10 | 3 elements | 256.5 | 154.7 | 1.66× faster |
| Output reuse: log **Below 2.0×** | 8 × 3, float64 | 279.0 | 168.0 | 1.66× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 9,373.1 | 5,608.2 | 1.67× faster |
| sinh | 3 elements | 254.3 | 151.5 | 1.68× faster |
| Output reuse: sin **Below 2.0×** | 8 × 3, float64 | 305.2 | 181.5 | 1.68× faster |
| iterable | 1,024 elements | 117.7 | 69.8 | 1.69× faster |
| iterable | 3 elements | 118.0 | 69.7 | 1.69× faster |
| Output reuse: cos **Below 2.0×** | 8 × 3, float64 | 303.7 | 179.0 | 1.70× faster |
| expm1 | 3 elements | 254.2 | 149.2 | 1.70× faster |
| Array method: flatten | 3 elements | 172.6 | 100.7 | 1.71× faster |
| arcsin | 3 elements | 265.3 | 154.7 | 1.71× faster |
| log1p | 3 elements | 247.7 | 144.3 | 1.72× faster |
| arctan | 3 elements | 255.0 | 147.5 | 1.73× faster |
| exp | 3 elements | 241.3 | 139.0 | 1.74× faster |
| Output reuse: square **Below 2.0×** | 16 × 8, float64, column-major input and output | 304.7 | 175.0 | 1.74× faster |
| log2 | 3 elements | 239.2 | 137.3 | 1.74× faster |
| Output reuse: sqrt **Below 2.0×** | 16 × 8, float64, column-major input and output | 336.0 | 192.5 | 1.75× faster |
| Output reuse: exp **Below 2.0×** | 8 × 3, float64 | 268.5 | 153.5 | 1.75× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,050.0 | 600.0 | 1.75× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,748.4 | 4,959.8 | 1.76× faster |
| log | 3 elements | 255.5 | 144.3 | 1.77× faster |
| Array method: copy | 1,024 elements | 340.7 | 192.0 | 1.77× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,600.0 | 900.0 | 1.78× faster |
| Column-major output: divide | 16 × 8, float64, transposed | 366.0 | 205.0 | 1.79× faster |
| Column-major output: sqrt | 16 × 8, float64, transposed | 332.7 | 186.3 | 1.79× faster |
| Column-major output: not equal | 16 × 8, float64, transposed | 351.8 | 196.8 | 1.79× faster |
| sin out | 8 elements | 340.0 | 190.0 | 1.79× faster |
| Array method: copy | 3 elements | 168.4 | 94.0 | 1.79× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 9,352.7 | 5,203.9 | 1.80× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 500.0 | 1.80× faster |
| Arguments: empty like shape | 512 × 3, float64 | 360.0 | 200.0 | 1.80× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,550.0 | 1.81× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,450.0 | 800.0 | 1.81× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 991.4 | 545.3 | 1.82× faster |
| Column-major output: equal | 16 × 8, float64, transposed | 361.2 | 198.3 | 1.82× faster |
| Output reuse: divide **Below 2.0×** | 16 × 8, float64, column-major input and output | 331.0 | 180.8 | 1.83× faster |
| Column-major output: bitwise and | 16 × 8, int64, transposed | 351.2 | 191.8 | 1.83× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,267.6 | 5,055.5 | 1.83× faster |
| Output reuse: negative **Below 2.0×** | 16 × 8, float64, column-major input and output | 310.8 | 169.5 | 1.83× faster |
| concatenate | 1,024 elements | 751.7 | 409.7 | 1.83× faster |
| Column-major output: greater | 16 × 8, float64, transposed | 367.0 | 199.5 | 1.84× faster |
| integer subtract | 1,024 elements, int64 | 489.6 | 265.9 | 1.84× faster |
| Column-major output: greater equal | 16 × 8, float64, transposed | 345.0 | 187.3 | 1.84× faster |
| frombuffer.writable | 3 elements | 200.5 | 108.8 | 1.84× faster |
| Column-major output: less | 16 × 8, float64, transposed | 363.8 | 197.2 | 1.84× faster |
| Column-major output: bitwise xor | 16 × 8, int64, transposed | 374.3 | 202.8 | 1.85× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 9,490.2 | 5,138.3 | 1.85× faster |
| Output reuse: floor **Below 2.0×** | 16 × 8, float64, column-major input and output | 329.0 | 177.8 | 1.85× faster |
| Arguments: empty like shape | 8 × 3, float64 | 295.2 | 159.5 | 1.85× faster |
| Column-major output: less equal | 16 × 8, float64, transposed | 347.3 | 187.3 | 1.85× faster |
| sin | 3 elements | 218.7 | 117.7 | 1.86× faster |
| Output reuse: invert **Below 2.0×** | 16 × 8, int64, column-major input and output | 325.8 | 175.2 | 1.86× faster |
| Column-major output: add | 16 × 8, float64, transposed | 351.5 | 189.0 | 1.86× faster |
| Output reuse: bitwise or **Below 2.0×** | 16 × 8, int64, column-major input and output | 361.2 | 194.2 | 1.86× faster |
| Column-major output: bitwise or | 16 × 8, int64, transposed | 376.3 | 202.0 | 1.86× faster |
| Output reuse: absolute **Below 2.0×** | 16 × 8, float64, column-major input and output | 310.2 | 166.3 | 1.87× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,500.0 | 1.87× faster |
| Column-major output: negative | 16 × 8, float64, transposed | 339.5 | 181.8 | 1.87× faster |
| Column-major output: subtract | 16 × 8, float64, transposed | 366.5 | 196.0 | 1.87× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,659.8 | 884.4 | 1.88× faster |
| Output reuse: bitwise xor **Below 2.0×** | 16 × 8, int64, column-major input and output | 342.0 | 181.5 | 1.88× faster |
| integer multiply | 1,024 elements, int64 | 622.7 | 330.3 | 1.89× faster |
| frombuffer.writable | 1,024 elements | 201.5 | 106.7 | 1.89× faster |
| Output reuse: add **Below 2.0×** | 16 × 8, float64, column-major input and output | 340.0 | 179.8 | 1.89× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 1,661.7 | 878.1 | 1.89× faster |
| Column-major output: multiply | 16 × 8, float64, transposed | 360.5 | 190.5 | 1.89× faster |
| true divide | 1,024 elements | 486.5 | 256.6 | 1.90× faster |
| bitwise and | 1,024 elements | 465.5 | 245.4 | 1.90× faster |
| Output reuse: bitwise and **Below 2.0×** | 16 × 8, int64, column-major input and output | 342.7 | 180.5 | 1.90× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 526.6 | 1.90× faster |
| Output reuse: arctan2 **Below 2.0×** | 8 × 3, float64 | 502.3 | 264.5 | 1.90× faster |
| Column-major output: square | 16 × 8, float64, transposed | 346.3 | 182.0 | 1.90× faster |
| concatenate | 3 elements | 398.0 | 209.0 | 1.90× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,050.0 | 1,600.0 | 1.91× faster |
| Arguments: tobytes order | 8 × 3, float64 | 246.0 | 129.0 | 1.91× faster |
| Column-major output: invert | 16 × 8, int64, transposed | 347.2 | 181.8 | 1.91× faster |
| Column-major output: logical or | 16 × 8, float64, transposed | 412.8 | 216.0 | 1.91× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 870.0 | 455.0 | 1.91× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,660.2 | 868.0 | 1.91× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 9,400.0 | 4,904.7 | 1.92× faster |
| arctan2 | 3 elements | 258.1 | 134.4 | 1.92× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,500.0 | 1,300.0 | 1.92× faster |
| Column-major output: absolute | 16 × 8, float64, transposed | 330.8 | 172.0 | 1.92× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 635.0 | 330.0 | 1.92× faster |
| Output reuse: multiply **Below 2.0×** | 16 × 8, float64, column-major input and output | 335.5 | 174.2 | 1.93× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, Boolean indices | 4,868.0 | 2,524.0 | 1.93× faster |
| Array method: flatten | 1,024 elements | 358.5 | 185.6 | 1.93× faster |
| Column-major output: add | 16 × 8, int64, transposed | 379.0 | 196.0 | 1.93× faster |
| degrees | 3 elements | 222.0 | 114.8 | 1.93× faster |
| deg2rad | 3 elements | 212.4 | 109.7 | 1.94× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 1,600.0 | 1.94× faster |
| sqrt out | 8 elements | 310.0 | 160.0 | 1.94× faster |
| where(condition): 1d | 8 elements | 310.0 | 160.0 | 1.94× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 1,666.0 | 859.4 | 1.94× faster |
| Output reuse: add **Below 2.0×** | 16 × 8, int64, column-major input and output | 351.0 | 181.0 | 1.94× faster |
| bitwise xor | 1,024 elements | 476.7 | 245.8 | 1.94× faster |
| integer greater equal | 1,024 elements, int64 | 406.9 | 209.5 | 1.94× faster |
| Column-major output: invert | 128 × 256, int64, transposed | 6,214.8 | 3,194.9 | 1.95× faster |
| tan | 3 elements | 219.6 | 112.8 | 1.95× faster |
| Output reuse: square **Below 2.0×** | 128 × 256, float64, column-major input and output | 5,898.2 | 3,028.1 | 1.95× faster |
| bitwise or | 1,024 elements | 477.0 | 244.5 | 1.95× faster |
| Column-major output: floor | 16 × 8, float64, transposed | 347.5 | 178.0 | 1.95× faster |
| divide | 1,024 elements | 495.3 | 253.6 | 1.95× faster |
| integer operator.multiply | 1,024 elements, int64 | 678.7 | 346.8 | 1.96× faster |
| operator.xor | 1,024 elements | 496.5 | 253.6 | 1.96× faster |
| radians | 3 elements | 214.6 | 109.6 | 1.96× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,567.2 | 4,880.1 | 1.96× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 15,100.0 | 7,700.0 | 1.96× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 795.3 | 405.1 | 1.96× faster |
| Output reuse: less **Below 2.0×** | 16 × 8, float64, column-major input and output | 342.5 | 173.5 | 1.97× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 395.0 | 200.0 | 1.97× faster |
| 2D repeat, axis 0 | 48 × 64, count 2 | 1,587.5 | 802.8 | 1.98× faster |
| Output reuse: divmod **Below 2.0×** | 8 × 3, float64 | 704.2 | 355.3 | 1.98× faster |
| Array method: astype | 3 elements | 215.5 | 108.7 | 1.98× faster |
| Output reuse: subtract **Below 2.0×** | 16 × 8, float64, column-major input and output | 363.8 | 183.5 | 1.98× faster |
| subtract | 1,024 elements | 449.2 | 226.3 | 1.98× faster |
| Output reuse: logical not **Below 2.0×** | 16 × 8, float64, column-major input and output | 356.2 | 179.3 | 1.99× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 347.2 | 174.5 | 1.99× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 769.9 | 386.7 | 1.99× faster |
| squeeze | 1 × 16 × 64 | 246.7 | 123.7 | 1.99× faster |
| cos | 3 elements | 218.7 | 109.5 | 2.00× faster |
| Column-major output: logical not | 16 × 8, float64, transposed | 366.5 | 183.5 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 1,550.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,600.0 | 800.0 | 2.00× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,000.0 | 500.0 | 2.00× faster |
| in-place floor divide | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place power | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| in-place bitwise and | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise or | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise xor | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place right shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 880.0 | 440.0 | 2.00× faster |
| rad2deg | 3 elements | 219.0 | 109.1 | 2.01× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 703.1 | 350.0 | 2.01× faster |
| Column-major output: logical and | 16 × 8, float64, transposed | 418.2 | 208.0 | 2.01× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 889.0 | 442.0 | 2.01× faster |
| Output reuse: greater | 16 × 8, float64, column-major input and output | 361.0 | 179.3 | 2.01× faster |
| Arguments: bincount weights | 8 elements | 347.7 | 172.5 | 2.02× faster |
| Output reuse: power | 8 × 3, float64 | 497.3 | 246.7 | 2.02× faster |
| arccos | 3 elements | 219.4 | 108.7 | 2.02× faster |
| integer less equal | 1,024 elements, int64 | 422.8 | 209.3 | 2.02× faster |
| multiply | 1,024 elements | 439.7 | 217.4 | 2.02× faster |
| integer less | 1,024 elements, int64 | 405.1 | 200.2 | 2.02× faster |
| integer operator.subtract | 1,024 elements, int64 | 510.5 | 252.2 | 2.02× faster |
| Output reuse: less equal | 16 × 8, float64, column-major input and output | 348.3 | 172.0 | 2.02× faster |
| Overlapping slice assignment | 8 × 31, stepped int64 | 424.8 | 209.7 | 2.03× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 380.5 | 187.7 | 2.03× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 730.9 | 360.2 | 2.03× faster |
| integer equal | 1,024 elements, int64 | 408.8 | 201.4 | 2.03× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,150.0 | 1,550.0 | 2.03× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 15,750.0 | 7,750.0 | 2.03× faster |
| integer minimum | 1,024 elements, int64 | 452.4 | 222.5 | 2.03× faster |
| sum | 4 × 32 × 8 × 8, bool, strided axes (0, 2) | 15,836.0 | 7,782.5 | 2.03× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,448.0 | 711.5 | 2.04× faster |
| Output reuse: trunc | 512 × 3, float64 | 408.5 | 200.5 | 2.04× faster |
| Output reuse: equal | 16 × 8, float64, column-major input and output | 361.7 | 177.5 | 2.04× faster |
| column stack | 1,024 elements | 1,709.5 | 838.7 | 2.04× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 899.3 | 441.0 | 2.04× faster |
| less equal | 1,024 elements | 413.9 | 202.7 | 2.04× faster |
| Output reuse: logical or | 16 × 8, float64, column-major input and output | 395.3 | 193.3 | 2.05× faster |
| fmax | 1,024 elements | 515.5 | 252.0 | 2.05× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 535.0 | 261.5 | 2.05× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 6,107.0 | 2,983.3 | 2.05× faster |
| Arguments: transpose axes | 512 × 3, float64 | 430.0 | 210.0 | 2.05× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 629.0 | 307.0 | 2.05× faster |
| greater | 1,024 elements | 412.1 | 200.6 | 2.05× faster |
| Output reuse: abs | 512 × 3, float64 | 426.5 | 207.5 | 2.06× faster |
| Column-major output: logical xor | 16 × 8, float64, transposed | 401.5 | 195.2 | 2.06× faster |
| less | 1,024 elements | 411.7 | 200.1 | 2.06× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 796.1 | 386.7 | 2.06× faster |
| Output reuse: logical and | 128 × 256, float64, column-major input and output | 15,793.9 | 7,671.1 | 2.06× faster |
| Output reuse: logical and | 16 × 8, float64, column-major input and output | 397.5 | 192.8 | 2.06× faster |
| equal | 1,024 elements | 413.2 | 200.3 | 2.06× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 658.2 | 318.8 | 2.06× faster |
| greater equal | 1,024 elements | 415.5 | 201.2 | 2.07× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 1,500.0 | 2.07× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 1,500.0 | 2.07× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 721.9 | 349.2 | 2.07× faster |
| minimum | 1,024 elements | 449.9 | 217.6 | 2.07× faster |
| empty like | 3 elements | 214.0 | 103.5 | 2.07× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 1,957.0 | 946.1 | 2.07× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 690.2 | 333.6 | 2.07× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 1,450.0 | 2.07× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 501.6 | 242.4 | 2.07× faster |
| Strided predicates: signbit | 4 × 32 × 32, int64, reversed batches, stepped last axis | 2,316.0 | 1,118.2 | 2.07× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,065.6 | 996.9 | 2.07× faster |
| integer floor divide | 3 elements, int64 | 255.3 | 123.2 | 2.07× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,068.8 | 997.7 | 2.07× faster |
| isinf | 3 elements | 241.2 | 116.3 | 2.07× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,350.0 | 2.07× faster |
| Output reuse: not equal | 16 × 8, float64, column-major input and output | 368.5 | 177.5 | 2.08× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 661.7 | 318.7 | 2.08× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, column-major output | 3,831.3 | 1,843.8 | 2.08× faster |
| Output reuse: absolute | 128 × 256, float64, column-major input and output | 5,714.3 | 2,749.3 | 2.08× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 1,975.4 | 949.2 | 2.08× faster |
| integer greater | 1,024 elements, int64 | 437.4 | 210.1 | 2.08× faster |
| Output reuse: square | 512 × 3, float64 | 404.5 | 194.2 | 2.08× faster |
| isinf | 1,024 elements | 414.0 | 198.7 | 2.08× faster |
| signbit | 3 elements | 237.7 | 114.0 | 2.09× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 499.1 | 239.2 | 2.09× faster |
| Column-major output: logical or | 128 × 256, float64, transposed | 15,553.0 | 7,433.8 | 2.09× faster |
| add | 1,024 elements | 473.8 | 226.0 | 2.10× faster |
| isnan | 3 elements | 258.3 | 123.2 | 2.10× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 1,821.1 | 868.4 | 2.10× faster |
| Output reuse: divide | 512 × 3, float64 | 639.3 | 304.7 | 2.10× faster |
| isnan | 1,024 elements | 417.8 | 199.0 | 2.10× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 843.4 | 400.8 | 2.10× faster |
| Column-major output: subtract | 128 × 256, float64, transposed | 9,030.9 | 4,285.3 | 2.11× faster |
| fmin | 1,024 elements | 529.7 | 251.0 | 2.11× faster |
| Output reuse: floor | 512 × 3, float64 | 407.0 | 192.7 | 2.11× faster |
| Output reuse: isfinite | 512 × 3, float64 | 377.0 | 178.2 | 2.12× faster |
| interp | 128 × 128, strided float64 queries, 2 samples | 47,337.9 | 22,368.2 | 2.12× faster |
| Strided predicates: signbit | 128 × 256, float64, transposed, column-major output | 3,679.9 | 1,737.8 | 2.12× faster |
| integer operator.less | 1,024 elements, int64 | 446.2 | 210.6 | 2.12× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 10,700.0 | 5,050.0 | 2.12× faster |
| Output reuse: greater equal | 16 × 8, float64, column-major input and output | 385.0 | 181.7 | 2.12× faster |
| Output reuse: logical or | 128 × 256, float64, column-major input and output | 15,614.4 | 7,359.7 | 2.12× faster |
| isfinite | 3 elements | 248.5 | 117.0 | 2.12× faster |
| Output reuse: ceil | 512 × 3, float64 | 407.3 | 191.7 | 2.12× faster |
| in-place mod | 3 elements | 850.0 | 400.0 | 2.12× faster |
| Arguments: astype dtype | 512 × 3, float64 | 595.0 | 280.0 | 2.12× faster |
| maximum | 1,024 elements | 454.4 | 213.7 | 2.13× faster |
| fromiter | 3 elements | 439.2 | 206.0 | 2.13× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 11,300.0 | 5,300.0 | 2.13× faster |
| isscalar | 3 elements | 562.7 | 263.8 | 2.13× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 703.5 | 329.7 | 2.13× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 470.8 | 220.5 | 2.14× faster |
| Output reuse: sign | 512 × 3, float64 | 902.0 | 422.3 | 2.14× faster |
| where(condition): 2d | 8 × 2 | 470.0 | 220.0 | 2.14× faster |
| size | 1,024 elements | 197.7 | 92.5 | 2.14× faster |
| logical and | 3 elements | 245.3 | 114.7 | 2.14× faster |
| Output reuse: fmin | 512 × 3, float64 | 762.7 | 356.5 | 2.14× faster |
| integer operator.power | 3 elements, int64 | 259.3 | 121.2 | 2.14× faster |
| Output reuse: rint | 512 × 3, float64 | 399.7 | 186.7 | 2.14× faster |
| Output reuse: fmax | 512 × 3, float64 | 765.0 | 357.2 | 2.14× faster |
| square | 3 elements | 243.2 | 113.5 | 2.14× faster |
| Order queries: argmin | 256 × 128 float64, reversed | 20,283.2 | 9,465.7 | 2.14× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 660.9 | 308.2 | 2.14× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 707.4 | 329.7 | 2.15× faster |
| rint | 3 elements | 245.7 | 114.5 | 2.15× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 705.9 | 328.9 | 2.15× faster |
| integer maximum | 1,024 elements, int64 | 471.6 | 219.7 | 2.15× faster |
| Strided predicates: isnan | 128 × 256, float64, transposed, column-major output | 3,855.0 | 1,793.8 | 2.15× faster |
| isscalar | 1,024 elements | 564.8 | 262.8 | 2.15× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 20,100.0 | 9,350.0 | 2.15× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,032.8 | 945.3 | 2.15× faster |
| Output reuse: floor | 128 × 256, float64, column-major input and output | 5,967.3 | 2,771.7 | 2.15× faster |
| Array protocol: unpickle | 1,024 int64 elements | 3,386.5 | 1,572.3 | 2.15× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 693.4 | 321.9 | 2.15× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 524.7 | 243.5 | 2.15× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 667.2 | 309.4 | 2.16× faster |
| operator.divmod | 3 elements | 587.3 | 272.2 | 2.16× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 20,300.0 | 9,400.0 | 2.16× faster |
| hypot | 3 elements | 248.7 | 115.1 | 2.16× faster |
| Output reuse: negative | 128 × 256, float64, column-major input and output | 5,873.2 | 2,714.2 | 2.16× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 505.8 | 233.5 | 2.17× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 666.8 | 307.8 | 2.17× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,300.0 | 600.0 | 2.17× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,300.0 | 600.0 | 2.17× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 488.0 | 225.0 | 2.17× faster |
| Strided predicates: isnan | 4 × 32 × 32, float64, reversed batches, stepped last axis | 2,357.2 | 1,086.6 | 2.17× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 710.5 | 327.3 | 2.17× faster |
| integer operator.less equal | 1,024 elements, int64 | 428.4 | 197.3 | 2.17× faster |
| ndim | 3 elements | 160.7 | 74.0 | 2.17× faster |
| integer operator.greater equal | 1,024 elements, int64 | 445.8 | 205.2 | 2.17× faster |
| sort | 256 × 64, finite float64, strided axis 0 | 451,479.7 | 207,756.8 | 2.17× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 725.0 | 333.6 | 2.17× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,063.3 | 949.2 | 2.17× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 327.2 | 150.5 | 2.17× faster |
| Output reuse: nanmin across strided rows | 512 × 64, float64, step 2 | 15,024.2 | 6,906.7 | 2.18× faster |
| fmin.different | 1,024 elements | 493.0 | 226.5 | 2.18× faster |
| ndim | 1,024 elements | 160.0 | 73.5 | 2.18× faster |
| Output reuse: logical xor | 16 × 8, float64, column-major input and output | 426.2 | 195.5 | 2.18× faster |
| square | 1,024 elements | 440.2 | 201.8 | 2.18× faster |
| integer mod | 3 elements, int64 | 249.4 | 114.2 | 2.18× faster |
| Output reuse: bitwise and | 128 × 256, int64, column-major input and output | 8,630.7 | 3,947.8 | 2.19× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 716.4 | 327.3 | 2.19× faster |
| sort | 256 × 64, int64, wide range, strided axis 0 | 329,792.4 | 150,495.6 | 2.19× faster |
| where(condition): 1d | 512 elements | 1,140.0 | 520.0 | 2.19× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 511.0 | 233.0 | 2.19× faster |
| trunc | 1,024 elements | 433.2 | 197.5 | 2.19× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 496.0 | 226.0 | 2.19× faster |
| power | 3 elements | 270.0 | 123.0 | 2.20× faster |
| integer divmod | 3 elements, int64 | 553.4 | 252.1 | 2.20× faster |
| integer operator.greater | 1,024 elements, int64 | 428.1 | 194.9 | 2.20× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,100.0 | 500.0 | 2.20× faster |
| in-place bitwise and | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| in-place bitwise or | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| in-place bitwise xor | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| in-place right shift | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 732.4 | 332.8 | 2.20× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 535.0 | 243.0 | 2.20× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,280.0 | 1,035.0 | 2.20× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 970.0 | 440.0 | 2.20× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 489.5 | 222.0 | 2.20× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 735.9 | 333.6 | 2.21× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 714.4 | 323.4 | 2.21× faster |
| size | 3 elements | 203.3 | 92.0 | 2.21× faster |
| Output reuse: negative | 512 × 3, float64 | 444.2 | 201.0 | 2.21× faster |
| integer remainder | 3 elements, int64 | 252.8 | 114.3 | 2.21× faster |
| integer negative | 1,024 elements, int64 | 415.2 | 187.7 | 2.21× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 490.5 | 221.5 | 2.21× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,236.4 | 1,912.8 | 2.21× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 347.8 | 157.0 | 2.22× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 707.8 | 319.5 | 2.22× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 1,859.0 | 837.9 | 2.22× faster |
| array | 3 elements | 215.0 | 96.9 | 2.22× faster |
| Output reuse: equal | 512 × 3, float64 | 528.8 | 238.0 | 2.22× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 523.8 | 235.5 | 2.22× faster |
| Column-major output: logical and | 128 × 256, float64, transposed | 15,539.1 | 6,984.7 | 2.22× faster |
| ravel multi index | 16 × 16, broadcast, per-axis modes | 2,215.3 | 995.7 | 2.22× faster |
| empty like | 1,024 elements | 239.5 | 107.5 | 2.23× faster |
| operator.right shift | 1,024 elements | 573.7 | 257.5 | 2.23× faster |
| minimum | 3 elements | 245.1 | 110.0 | 2.23× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 526.0 | 235.7 | 2.23× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 709.8 | 318.0 | 2.23× faster |
| fabs | 3 elements | 234.5 | 105.0 | 2.23× faster |
| Output reuse: add | 1,024 elements, packed float64 | 425.5 | 190.5 | 2.23× faster |
| integer maximum | 3 elements, int64 | 238.8 | 106.9 | 2.23× faster |
| pow | 3 elements | 258.5 | 115.7 | 2.23× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 680.1 | 304.3 | 2.23× faster |
| Column-major output: absolute | 128 × 256, float64, transposed | 5,886.3 | 2,633.4 | 2.24× faster |
| Column-major output: square | 128 × 256, float64, transposed | 6,028.6 | 2,694.4 | 2.24× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 705.5 | 315.2 | 2.24× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,300.0 | 4,600.0 | 2.24× faster |
| Output reuse: less equal | 512 × 3, float64 | 535.8 | 239.0 | 2.24× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 22,200.0 | 9,900.0 | 2.24× faster |
| Output reuse: greater equal | 512 × 3, float64 | 530.0 | 236.2 | 2.24× faster |
| ceil | 1,024 elements | 386.7 | 172.3 | 2.24× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 498.3 | 222.0 | 2.24× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 676.2 | 301.2 | 2.25× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 698.4 | 310.9 | 2.25× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 21,800.0 | 9,700.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 718.7 | 319.5 | 2.25× faster |
| Output reuse: less | 512 × 3, float64 | 532.0 | 236.5 | 2.25× faster |
| Array method: min | 1,024 elements | 477.9 | 212.4 | 2.25× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 400.0 | 2.25× faster |
| in-place left shift | 3 elements | 900.0 | 400.0 | 2.25× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 876.3 | 389.0 | 2.25× faster |
| invert | 3 elements | 211.9 | 94.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 700.0 | 310.5 | 2.25× faster |
| integer operator.equal | 1,024 elements, int64 | 461.2 | 204.4 | 2.26× faster |
| Output reuse: greater | 512 × 3, float64 | 534.0 | 236.5 | 2.26× faster |
| right shift | 1,024 elements | 601.6 | 266.3 | 2.26× faster |
| Column-major output: floor | 128 × 256, float64, transposed | 6,071.9 | 2,687.6 | 2.26× faster |
| negative | 1,024 elements | 393.6 | 174.1 | 2.26× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,400.0 | 4,600.0 | 2.26× faster |
| Array method: astype | 1,024 elements | 486.4 | 215.1 | 2.26× faster |
| Arguments: fromiter count | 8 Python integers | 527.0 | 233.0 | 2.26× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 693.0 | 306.2 | 2.26× faster |
| integer operator.negative | 1,024 elements, int64 | 408.4 | 180.4 | 2.26× faster |
| copysign | 3 elements | 279.0 | 123.0 | 2.27× faster |
| bitwise invert | 3 elements | 213.1 | 93.9 | 2.27× faster |
| bitwise not | 3 elements | 213.6 | 94.1 | 2.27× faster |
| Output reuse: vecdot | 8 × 3, float64 | 462.7 | 203.8 | 2.27× faster |
| abs | 1,024 elements | 391.9 | 172.5 | 2.27× faster |
| Output reuse: radians | 8 × 3, float64 | 219.5 | 96.5 | 2.27× faster |
| Output reuse: degrees | 8 × 3, float64 | 221.0 | 97.0 | 2.28× faster |
| integer positive | 3 elements, int64 | 215.8 | 94.7 | 2.28× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 526.5 | 231.0 | 2.28× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,300.0 | 570.0 | 2.28× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,300.0 | 570.0 | 2.28× faster |
| Output reuse: clip | 512 × 3, float64 | 1,712.7 | 750.3 | 2.28× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 658.2 | 287.5 | 2.29× faster |
| trunc | 3 elements | 241.3 | 105.3 | 2.29× faster |
| Output reuse: add | 512 × 3, float64 | 578.7 | 252.5 | 2.29× faster |
| Arguments: astype dtype | 8 × 3, float64 | 227.0 | 99.0 | 2.29× faster |
| Column-major output: add | 128 × 256, float64, transposed | 8,623.1 | 3,759.7 | 2.29× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 780.0 | 340.0 | 2.29× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 706.3 | 307.8 | 2.29× faster |
| 2D repeat, axis 1 | 8 × 12, count 2 | 774.7 | 337.5 | 2.30× faster |
| isfinite | 1,024 elements | 396.7 | 172.8 | 2.30× faster |
| Output reuse: invert | 128 × 256, int64, column-major input and output | 6,017.1 | 2,620.9 | 2.30× faster |
| 2D vector component-wise division | pre-existing rows | 270.3 | 117.7 | 2.30× faster |
| not equal | 1,024 elements | 458.7 | 199.6 | 2.30× faster |
| Output reuse: nanmax across strided rows | 512 × 64, float64, step 2 | 14,881.0 | 6,475.2 | 2.30× faster |
| integer negative | 3 elements, int64 | 216.5 | 94.2 | 2.30× faster |
| signbit | 1,024 elements | 371.2 | 161.5 | 2.30× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 775.0 | 337.1 | 2.30× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 220.1 | 95.7 | 2.30× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 575.4 | 250.0 | 2.30× faster |
| operator.floordiv | 3 elements | 270.9 | 117.7 | 2.30× faster |
| Strided predicates: signbit | 16 × 8, float64, transposed, column-major output | 236.0 | 102.5 | 2.30× faster |
| Output reuse: multiply | 512 × 3, float64 | 566.5 | 246.0 | 2.30× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 545.7 | 236.7 | 2.31× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 712.5 | 308.6 | 2.31× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 700.8 | 303.5 | 2.31× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, column-major output | 254.5 | 110.2 | 2.31× faster |
| Output reuse: isinf | 512 × 3, float64 | 389.5 | 168.5 | 2.31× faster |
| Output reuse: multiply | 128 × 256, float64, column-major input and output | 8,906.5 | 3,852.7 | 2.31× faster |
| linalg.norm | 32 × 64, float64, ord=2.5 | 17,866.0 | 7,728.0 | 2.31× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 708.2 | 306.2 | 2.31× faster |
| floor | 1,024 elements | 402.5 | 174.0 | 2.31× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 601.2 | 259.8 | 2.31× faster |
| integer absolute | 3 elements, int64 | 227.5 | 98.2 | 2.32× faster |
| integer not equal | 1,024 elements, int64 | 462.0 | 199.4 | 2.32× faster |
| Output reuse: subtract | 512 × 3, float64 | 569.5 | 245.5 | 2.32× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 568.0 | 244.5 | 2.32× faster |
| left shift | 1,024 elements | 534.8 | 230.2 | 2.32× faster |
| interp | 16 × 16, strided float64 queries, 128 samples | 3,473.2 | 1,494.2 | 2.32× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,462.5 | 629.0 | 2.33× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,050.0 | 881.6 | 2.33× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,000.0 | 4,300.0 | 2.33× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,000.0 | 4,300.0 | 2.33× faster |
| Strided predicates: isinf | 16 × 8, float64, transposed, column-major output | 244.3 | 105.0 | 2.33× faster |
| sign | 3 elements | 229.8 | 98.7 | 2.33× faster |
| rint | 1,024 elements | 460.5 | 197.7 | 2.33× faster |
| argsort | 256 × 64, finite float64, strided axis 0 | 499,772.9 | 214,507.7 | 2.33× faster |
| atleast 1d | 3 elements | 205.5 | 88.0 | 2.34× faster |
| Strided predicates: isfinite | 256 × 128, float64, fully reversed | 4,977.9 | 2,130.7 | 2.34× faster |
| argsort | 256 × 64, int64, wide range, strided axis 0 | 379,649.1 | 162,495.1 | 2.34× faster |
| clip | 64 × 64, int64, broadcast array bounds | 7,610.7 | 3,256.5 | 2.34× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 370.5 | 158.5 | 2.34× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 730.5 | 312.5 | 2.34× faster |
| 3D vector absolute value | pre-existing rows | 218.4 | 93.4 | 2.34× faster |
| Strided predicates: isnan | 16 × 8, float64, transposed, column-major output | 267.8 | 114.5 | 2.34× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 544.9 | 232.8 | 2.34× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 742.6 | 317.2 | 2.34× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 548.8 | 234.4 | 2.34× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 543.4 | 232.0 | 2.34× faster |
| logical and | 1,024 elements | 760.5 | 324.5 | 2.34× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 741.8 | 316.4 | 2.34× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 544.1 | 232.0 | 2.35× faster |
| Column-major output: negative | 128 × 256, float64, transposed | 6,110.0 | 2,605.0 | 2.35× faster |
| Output reuse: isnan | 512 × 3, float64 | 391.2 | 166.5 | 2.35× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 716.0 | 304.7 | 2.35× faster |
| atleast 1d | 1,024 elements | 207.3 | 88.2 | 2.35× faster |
| column stack | 3 elements | 1,150.0 | 489.0 | 2.35× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 564.1 | 239.8 | 2.35× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 753.9 | 320.3 | 2.35× faster |
| nanmin | 1,024 elements, finite/NaN | 1,929.7 | 818.2 | 2.36× faster |
| Typed indices: unravel index | 32 indices, strided int64 matrix, C order | 721.0 | 305.5 | 2.36× faster |
| Typed indices: unravel index | 1,024 indices, strided int64 matrix, C order | 3,763.5 | 1,593.5 | 2.36× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,164.5 | 916.4 | 2.36× faster |
| copysign | 1,024 elements | 784.8 | 332.2 | 2.36× faster |
| integer abs | 3 elements, int64 | 229.4 | 97.1 | 2.36× faster |
| reshape | 1,024 elements | 524.7 | 222.0 | 2.36× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 545.7 | 230.5 | 2.37× faster |
| logical or | 3 elements | 244.9 | 103.3 | 2.37× faster |
| 2D tile | 48 × 64, reps (2, 3) | 6,070.7 | 2,559.0 | 2.37× faster |
| Strided predicates: contains | 4 × 32 × 32, float64, absent value, reversed batches, stepped last axis | 3,244.9 | 1,367.1 | 2.37× faster |
| atleast 2d | 1,024 elements | 383.5 | 161.5 | 2.37× faster |
| integer add | 1,024 elements, int64 | 511.1 | 215.2 | 2.38× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 545.3 | 228.9 | 2.38× faster |
| maximum | 3 elements | 269.2 | 113.0 | 2.38× faster |
| Output reuse: vecdot | 512 × 3, float64 | 2,603.3 | 1,092.5 | 2.38× faster |
| Array method: max | 1,024 elements | 522.1 | 218.9 | 2.39× faster |
| integer operator.not equal | 1,024 elements, int64 | 489.9 | 205.2 | 2.39× faster |
| Output reuse: concatenate | 8 × 3, float64 | 473.5 | 198.2 | 2.39× faster |
| atleast 2d | 3 elements | 383.8 | 160.5 | 2.39× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,100.0 | 460.0 | 2.39× faster |
| absolute | 1,024 elements | 414.0 | 173.1 | 2.39× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 352.0 | 146.9 | 2.40× faster |
| Arguments: tobytes order | 512 × 3, float64 | 815.0 | 340.0 | 2.40× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,200.0 | 500.0 | 2.40× faster |
| in-place left shift | 1,024 elements | 1,200.0 | 500.0 | 2.40× faster |
| Output reuse: floor divide | 8 × 3, float64 | 428.5 | 178.2 | 2.40× faster |
| sqrt | 3 elements | 228.3 | 94.9 | 2.41× faster |
| nanmax | 1,024 elements, finite/NaN | 1,918.5 | 797.0 | 2.41× faster |
| result type | 1,024 elements | 164.7 | 68.4 | 2.41× faster |
| Strided predicates: isinf | 128 × 256, float64, transposed, column-major output | 3,816.8 | 1,582.8 | 2.41× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 356.2 | 147.7 | 2.41× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 775.4 | 321.1 | 2.41× faster |
| frombuffer | 1,024 elements | 236.3 | 97.8 | 2.42× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 675.8 | 279.7 | 2.42× faster |
| Array protocol: unpickle | 3 int64 elements | 2,604.7 | 1,077.9 | 2.42× faster |
| positive | 3 elements | 218.1 | 90.2 | 2.42× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 551.6 | 228.1 | 2.42× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 773.8 | 319.5 | 2.42× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 725.8 | 299.6 | 2.42× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 717.6 | 296.1 | 2.42× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 613.7 | 253.1 | 2.42× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,360.0 | 560.0 | 2.43× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 670.3 | 275.8 | 2.43× faster |
| integer operator.add | 1,024 elements, int64 | 503.2 | 207.0 | 2.43× faster |
| add | 3 elements | 243.4 | 100.1 | 2.43× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 612.9 | 251.6 | 2.44× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,060.0 | 435.0 | 2.44× faster |
| sum | 4 × 4 × 8 × 8, bool, strided axes (0, 2) | 3,515.5 | 1,442.5 | 2.44× faster |
| result type | 3 elements | 168.2 | 69.0 | 2.44× faster |
| Output reuse: add | 128 × 256, float64, column-major input and output | 9,017.1 | 3,692.9 | 2.44× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 775.8 | 317.6 | 2.44× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,312.1 | 946.5 | 2.44× faster |
| Truth queries: nonzero | 3 × 6 × 4, float64, reversed batches, stepped last axis | 1,011.7 | 414.0 | 2.44× faster |
| bitwise invert | 1,024 elements | 450.4 | 184.3 | 2.44× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 780.9 | 319.5 | 2.44× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 552.0 | 225.8 | 2.44× faster |
| Output reuse: sqrt | 4 × 4 × 8, stepped int64 input and float64 output | 554.0 | 226.5 | 2.45× faster |
| frombuffer | 3 elements | 238.5 | 97.5 | 2.45× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 361.3 | 147.7 | 2.45× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 617.2 | 252.3 | 2.45× faster |
| Column-major output: divide | 128 × 256, float64, transposed | 9,017.1 | 3,685.7 | 2.45× faster |
| bool | scalar 3 | 181.2 | 74.0 | 2.45× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,319.1 | 946.9 | 2.45× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 603.5 | 246.1 | 2.45× faster |
| bincount | 3 elements | 261.7 | 106.7 | 2.45× faster |
| unravel index | 3 elements | 562.5 | 229.3 | 2.45× faster |
| invert | 1,024 elements | 452.2 | 184.3 | 2.45× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 1,100.0 | 2.45× faster |
| Strided predicates: isnan | 256 × 128, float64, fully reversed | 5,077.8 | 2,067.9 | 2.46× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,105.0 | 450.0 | 2.46× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 2,473.8 | 1,007.0 | 2.46× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,304.7 | 1,344.9 | 2.46× faster |
| abs | 3 elements | 220.6 | 89.7 | 2.46× faster |
| linalg.norm | 24 × 18, float64, ord='nuc' | 25,157.5 | 10,224.7 | 2.46× faster |
| integer abs | 1,024 elements, int64 | 476.9 | 193.8 | 2.46× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 2,955.0 | 1,200.0 | 2.46× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 587.1 | 238.3 | 2.46× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,223.4 | 901.6 | 2.47× faster |
| Output reuse: subtract | 128 × 256, float64, column-major input and output | 8,787.5 | 3,562.7 | 2.47× faster |
| Output reuse: not equal | 512 × 3, float64 | 584.7 | 237.0 | 2.47× faster |
| Arguments: transpose axes | 8 × 3, float64 | 410.5 | 166.3 | 2.47× faster |
| fmax | 3 elements | 280.3 | 113.5 | 2.47× faster |
| fmin | 3 elements | 286.0 | 115.8 | 2.47× faster |
| logical or | 1,024 elements | 788.8 | 319.3 | 2.47× faster |
| absolute | 3 elements | 229.8 | 93.0 | 2.47× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,203.9 | 891.8 | 2.47× faster |
| Typed indices: repeat | 1,024 indices, int64 vector, strided int64 counts | 3,529.2 | 1,427.5 | 2.47× faster |
| Column-major output: less | 128 × 256, float64, transposed | 6,531.4 | 2,641.5 | 2.47× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 596.9 | 241.4 | 2.47× faster |
| floor | 3 elements | 216.4 | 87.5 | 2.47× faster |
| logical xor | 3 elements | 256.8 | 103.8 | 2.47× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 537.5 | 217.2 | 2.47× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,217.2 | 895.7 | 2.48× faster |
| searchsorted | 1,024 elements | 9,225.5 | 3,723.2 | 2.48× faster |
| Output reuse: sqrt | 128 × 256, float64, column-major input and output | 10,996.3 | 4,435.5 | 2.48× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 610.5 | 246.1 | 2.48× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 626.2 | 252.3 | 2.48× faster |
| negative | 3 elements | 220.7 | 88.9 | 2.48× faster |
| Output reuse: nanmin along axis 0 | 512 × 64, float64, finite/NaN | 11,075.0 | 4,454.0 | 2.49× faster |
| divmod | 1,024 elements | 5,497.5 | 2,210.9 | 2.49× faster |
| 2D repeat, axis 1 | 8 × 12, reversed bool, variable counts | 973.7 | 391.5 | 2.49× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 598.8 | 240.6 | 2.49× faster |
| Output reuse: signbit | 512 × 3, float64 | 354.8 | 142.5 | 2.49× faster |
| integer minimum | 3 elements, int64 | 253.8 | 101.9 | 2.49× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 7,100.0 | 2,850.0 | 2.49× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 621.9 | 249.6 | 2.49× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 648.4 | 260.2 | 2.49× faster |
| Output reuse: add | 128 × 256, int64, column-major input and output | 8,935.8 | 3,585.2 | 2.49× faster |
| Row scatter | 64 × 48 × 8, int64 to float64, reversed row indices | 6,167.3 | 2,471.4 | 2.50× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,500.0 | 1,400.0 | 2.50× faster |
| integer absolute | 1,024 elements, int64 | 454.0 | 181.6 | 2.50× faster |
| around.decimals | 3 elements | 1,641.5 | 656.5 | 2.50× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 655.5 | 261.7 | 2.50× faster |
| Output reuse: nanmax along axis 0 | 512 × 64, float64, finite/NaN | 11,126.7 | 4,441.0 | 2.51× faster |
| 2D repeat, axis 1 | 64 × 48, reversed bool, variable counts | 7,911.5 | 3,156.2 | 2.51× faster |
| Column-major output: bitwise and | 128 × 256, int64, transposed | 8,974.8 | 3,578.6 | 2.51× faster |
| sum | 4 × 32 × 8 × 8, int64, strided axes (0, 2) | 14,713.7 | 5,864.0 | 2.51× faster |
| bool | scalar 1,024 | 182.0 | 72.5 | 2.51× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,396.9 | 954.7 | 2.51× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,800.0 | 3,900.0 | 2.51× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,800.0 | 3,900.0 | 2.51× faster |
| Column-major output: bitwise or | 128 × 256, int64, transposed | 8,991.8 | 3,573.0 | 2.52× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 576.6 | 228.9 | 2.52× faster |
| reshape | 3 elements | 527.8 | 209.5 | 2.52× faster |
| Output reuse: bitwise or | 128 × 256, int64, column-major input and output | 8,585.9 | 3,407.9 | 2.52× faster |
| round.decimals | 3 elements | 1,694.7 | 672.5 | 2.52× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,414.8 | 958.2 | 2.52× faster |
| logical not | 3 elements | 228.2 | 90.5 | 2.52× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,110.0 | 440.0 | 2.52× faster |
| around.decimals | 1,024 elements | 2,235.5 | 886.0 | 2.52× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 694.1 | 275.0 | 2.52× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,403.1 | 952.0 | 2.52× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,394.9 | 948.4 | 2.53× faster |
| arange | 3 elements | 280.3 | 110.9 | 2.53× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 1,828.1 | 722.7 | 2.53× faster |
| integer operator.remainder | 3 elements, int64 | 272.4 | 107.6 | 2.53× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,537.1 | 1,001.6 | 2.53× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 618.4 | 244.1 | 2.53× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 600.8 | 237.1 | 2.53× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,900.0 | 4,300.0 | 2.53× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,900.0 | 4,300.0 | 2.53× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,185.2 | 861.3 | 2.54× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,310.0 | 910.0 | 2.54× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 636.7 | 250.8 | 2.54× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,400.0 | 3,700.0 | 2.54× faster |
| operator.divmod | 1,024 elements | 1,933.0 | 760.4 | 2.54× faster |
| Output reuse: logical not | 8 × 3, float64 | 211.0 | 83.0 | 2.54× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,409.4 | 947.7 | 2.54× faster |
| Column-major output: add | 128 × 256, int64, transposed | 9,075.9 | 3,569.2 | 2.54× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 577.3 | 227.0 | 2.54× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 725.4 | 285.2 | 2.54× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,100.0 | 2.55× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,120.0 | 440.0 | 2.55× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,800.0 | 1,100.0 | 2.55× faster |
| unravel index | 1,024 elements | 1,956.0 | 767.8 | 2.55× faster |
| full | 1,024 elements | 764.2 | 299.8 | 2.55× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 655.9 | 257.0 | 2.55× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,700.0 | 3,800.0 | 2.55× faster |
| Output reuse: negative | 4 × 4 × 8, reversed float64 input and stepped output | 579.0 | 226.7 | 2.55× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 739.5 | 289.5 | 2.55× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 712.5 | 278.9 | 2.55× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 614.8 | 240.6 | 2.56× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 625.0 | 244.5 | 2.56× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 561.3 | 219.5 | 2.56× faster |
| operator.floordiv | 1,024 elements | 1,225.5 | 479.0 | 2.56× faster |
| operator.left shift | 1,024 elements | 583.9 | 228.2 | 2.56× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 648.0 | 253.1 | 2.56× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,500.0 | 4,100.0 | 2.56× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,254.7 | 880.1 | 2.56× faster |
| Output reuse: less equal | 128 × 256, float64, column-major input and output | 6,633.7 | 2,589.0 | 2.56× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 310.3 | 121.0 | 2.56× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 751.6 | 293.0 | 2.57× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,300.8 | 1,284.4 | 2.57× faster |
| integer operator.invert | 3 elements, int64 | 232.4 | 90.4 | 2.57× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,600.0 | 1,400.0 | 2.57× faster |
| copy | 1,024 elements | 492.0 | 191.3 | 2.57× faster |
| integer divmod | 1,024 elements, int64 | 1,905.2 | 739.9 | 2.57× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,323.0 | 902.0 | 2.58× faster |
| Output reuse: maximum | 512 × 3, float64 | 765.0 | 297.0 | 2.58× faster |
| Output reuse: minimum | 512 × 3, float64 | 764.0 | 296.5 | 2.58× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 596.1 | 231.3 | 2.58× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,800.0 | 3,800.0 | 2.58× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 594.5 | 230.5 | 2.58× faster |
| 2D vector absolute value | pre-existing rows | 227.8 | 88.3 | 2.58× faster |
| ceil | 3 elements | 217.6 | 84.3 | 2.58× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 10,850.0 | 4,200.0 | 2.58× faster |
| Output reuse: greater equal | 128 × 256, float64, column-major input and output | 6,644.0 | 2,570.5 | 2.58× faster |
| 3D vector unary plus | pre-existing rows | 235.6 | 91.0 | 2.59× faster |
| integer floor divide | 1,024 elements, int64 | 1,247.0 | 481.5 | 2.59× faster |
| Output reuse: remainder | 8 × 3, float64 | 423.5 | 163.5 | 2.59× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 619.5 | 239.1 | 2.59× faster |
| integer positive | 1,024 elements, int64 | 467.6 | 180.4 | 2.59× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 685.7 | 264.5 | 2.59× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,150.0 | 4,300.0 | 2.59× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 620.3 | 239.1 | 2.59× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 569.5 | 219.5 | 2.59× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,600.0 | 3,700.0 | 2.59× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 671.1 | 258.6 | 2.60× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 10,900.0 | 4,200.0 | 2.60× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 707.8 | 272.7 | 2.60× faster |
| diag | 32 elements | 992.5 | 382.2 | 2.60× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,259.0 | 869.9 | 2.60× faster |
| bitwise not | 1,024 elements | 458.7 | 176.5 | 2.60× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,600.0 | 1,000.0 | 2.60× faster |
| Typed indices: take | 32 indices, int64 matrix, reversed 3D int64 indices | 940.7 | 361.7 | 2.60× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 585.2 | 225.0 | 2.60× faster |
| integer operator.absolute | 1,024 elements, int64 | 484.4 | 186.1 | 2.60× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,326.6 | 893.0 | 2.61× faster |
| Column-major output: greater equal | 128 × 256, float64, transposed | 6,597.2 | 2,531.7 | 2.61× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,467.2 | 946.1 | 2.61× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,228.1 | 853.5 | 2.61× faster |
| sum | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 16,938.2 | 6,484.5 | 2.61× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 625.0 | 239.1 | 2.61× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,400.0 | 1,300.0 | 2.62× faster |
| Output reuse: bitwise xor | 128 × 256, int64, column-major input and output | 8,792.3 | 3,361.7 | 2.62× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 721.5 | 275.8 | 2.62× faster |
| Typed indices: take | 1,024 indices, transposed int64 matrix, wrap mode | 103,584.9 | 39,596.0 | 2.62× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 2,475.8 | 946.1 | 2.62× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 632.0 | 241.4 | 2.62× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 2,469.5 | 943.0 | 2.62× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 393.0 | 150.0 | 2.62× faster |
| diagonal | 32 × 32 | 522.7 | 199.5 | 2.62× faster |
| integer operator.invert | 1,024 elements, int64 | 468.8 | 178.9 | 2.62× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 548.8 | 209.4 | 2.62× faster |
| integer greater | 3 elements, int64 | 244.3 | 93.2 | 2.62× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 394.5 | 150.5 | 2.62× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,435.2 | 928.9 | 2.62× faster |
| shape | 3 elements | 182.3 | 69.5 | 2.62× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,500.0 | 4,000.0 | 2.62× faster |
| multiply | 3 elements | 241.6 | 92.0 | 2.63× faster |
| transpose | 16 × 64 | 317.5 | 120.7 | 2.63× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 10,800.0 | 4,100.0 | 2.63× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 10,800.0 | 4,100.0 | 2.63× faster |
| round.decimals | 1,024 elements | 2,388.2 | 906.5 | 2.63× faster |
| integer operator.positive | 1,024 elements, int64 | 482.4 | 183.1 | 2.63× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 948.4 | 359.8 | 2.64× faster |
| Output reuse: divmod | 512 × 3, float64 | 7,467.8 | 2,833.0 | 2.64× faster |
| diag | 3 elements | 756.5 | 286.8 | 2.64× faster |
| integer operator.negative | 3 elements, int64 | 249.3 | 94.5 | 2.64× faster |
| where(condition): 2d | 512 × 2 | 4,090.0 | 1,550.0 | 2.64× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 655.5 | 248.4 | 2.64× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 2,357.4 | 892.6 | 2.64× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,377.0 | 900.0 | 2.64× faster |
| Column-major output: greater | 128 × 256, float64, transposed | 6,693.7 | 2,534.2 | 2.64× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,100.0 | 4,200.0 | 2.64× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,100.0 | 4,200.0 | 2.64× faster |
| Output reuse: divide | 128 × 256, float64, column-major input and output | 8,834.9 | 3,342.1 | 2.64× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,256.6 | 853.5 | 2.64× faster |
| subtract | 3 elements | 255.0 | 96.4 | 2.65× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,650.0 | 1,000.0 | 2.65× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,590.0 | 600.0 | 2.65× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 635.5 | 239.8 | 2.65× faster |
| shape | 1,024 elements | 183.0 | 69.0 | 2.65× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,900.0 | 2,600.0 | 2.65× faster |
| true divide | 3 elements | 249.3 | 93.9 | 2.65× faster |
| integer power | 3 elements, int64 | 239.1 | 90.0 | 2.66× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 1,746.9 | 657.4 | 2.66× faster |
| integer operator.absolute | 3 elements, int64 | 233.4 | 87.8 | 2.66× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 12,100.0 | 4,550.0 | 2.66× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,385.6 | 896.9 | 2.66× faster |
| Output reuse: less | 128 × 256, float64, column-major input and output | 6,639.8 | 2,494.0 | 2.66× faster |
| Output reuse: greater | 128 × 256, float64, column-major input and output | 6,705.1 | 2,517.6 | 2.66× faster |
| transpose | 1 × 3 | 323.7 | 121.5 | 2.66× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 600.0 | 225.0 | 2.67× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 562.5 | 210.9 | 2.67× faster |
| Column-major output: less equal | 128 × 256, float64, transposed | 6,429.2 | 2,410.5 | 2.67× faster |
| divide | 3 elements | 242.3 | 90.8 | 2.67× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,288.5 | 857.5 | 2.67× faster |
| greater equal | 3 elements | 247.4 | 92.6 | 2.67× faster |
| Column-major output: multiply | 128 × 256, float64, transposed | 9,032.4 | 3,379.4 | 2.67× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,900.0 | 4,450.0 | 2.67× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 648.0 | 242.2 | 2.68× faster |
| integer add | 3 elements, int64 | 239.2 | 89.4 | 2.68× faster |
| integer not equal | 3 elements, int64 | 242.7 | 90.6 | 2.68× faster |
| integer pow | 3 elements, int64 | 241.1 | 90.0 | 2.68× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 13,075.0 | 4,880.0 | 2.68× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 13,130.0 | 4,900.0 | 2.68× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,301.6 | 858.6 | 2.68× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 641.4 | 239.1 | 2.68× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 690.6 | 257.4 | 2.68× faster |
| Array protocol: pickle | 3 int64 elements | 3,864.6 | 1,439.6 | 2.68× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,400.0 | 3,500.0 | 2.69× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,550.0 | 948.4 | 2.69× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,206.5 | 448.5 | 2.69× faster |
| integer operator.positive | 3 elements, int64 | 235.5 | 87.5 | 2.69× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 650.0 | 241.4 | 2.69× faster |
| integer less | 3 elements, int64 | 241.6 | 89.6 | 2.70× faster |
| nonzero | 3 elements | 434.2 | 161.0 | 2.70× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,600.0 | 4,300.0 | 2.70× faster |
| integer equal | 3 elements, int64 | 242.6 | 89.9 | 2.70× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,450.0 | 3,500.0 | 2.70× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,650.0 | 1,350.0 | 2.70× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,300.0 | 850.0 | 2.71× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 656.6 | 242.6 | 2.71× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 444.5 | 164.1 | 2.71× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 647.7 | 239.1 | 2.71× faster |
| floor divide | 3 elements | 249.5 | 92.1 | 2.71× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 683.6 | 252.3 | 2.71× faster |
| Output reuse: positive | 4 × 4 × 8, reversed float64 input and stepped output | 623.0 | 229.8 | 2.71× faster |
| Output reuse: square | 8 × 3, float64 | 207.5 | 76.5 | 2.71× faster |
| Output reuse: sqrt | 8 × 3, float64 | 212.5 | 78.3 | 2.71× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,060.0 | 390.0 | 2.72× faster |
| Output reuse: sign | 8 × 3, float64 | 215.0 | 79.0 | 2.72× faster |
| Column-major output: sqrt | 128 × 256, float64, transposed | 11,298.4 | 4,148.0 | 2.72× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 655.5 | 240.6 | 2.72× faster |
| Output reuse: floor divide | 512 × 3, float64 | 7,318.2 | 2,685.3 | 2.73× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 423.8 | 155.5 | 2.73× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,000.0 | 4,400.0 | 2.73× faster |
| diagonal | 1 × 3 | 543.5 | 199.0 | 2.73× faster |
| Column-major output: bitwise xor | 128 × 256, int64, transposed | 8,894.7 | 3,256.5 | 2.73× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,120.0 | 410.0 | 2.73× faster |
| integer greater equal | 3 elements, int64 | 252.8 | 92.4 | 2.74× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,150.0 | 1,150.0 | 2.74× faster |
| Array method: max | 3 elements | 357.3 | 130.4 | 2.74× faster |
| Output reuse: invert | 512 × 3, int64 | 507.8 | 185.3 | 2.74× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 2,358.6 | 859.4 | 2.74× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 429.7 | 156.3 | 2.75× faster |
| Output reuse: not equal | 128 × 256, float64, column-major input and output | 6,704.1 | 2,437.7 | 2.75× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 686.7 | 249.6 | 2.75× faster |
| bitwise or | 3 elements | 239.1 | 86.9 | 2.75× faster |
| Column-major output: not equal | 128 × 256, float64, transposed | 6,484.8 | 2,353.0 | 2.76× faster |
| Output reuse: invert | 4 × 4 × 8, reversed int64 input and stepped output | 597.5 | 216.8 | 2.76× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 657.4 | 238.3 | 2.76× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 655.5 | 237.5 | 2.76× faster |
| full like | 1,024 elements | 886.3 | 321.0 | 2.76× faster |
| Arguments: unique equal nan | 512 elements | 7,110.0 | 2,575.0 | 2.76× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 729.3 | 264.1 | 2.76× faster |
| remainder | 3 elements | 258.8 | 93.7 | 2.76× faster |
| equal | 3 elements | 246.2 | 89.1 | 2.76× faster |
| integer less equal | 3 elements, int64 | 246.0 | 89.0 | 2.76× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 743.0 | 268.8 | 2.76× faster |
| mean | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 17,917.2 | 6,481.2 | 2.76× faster |
| bincount | 64 × 64, flattened, stepped float64 weights | 8,159.5 | 2,951.5 | 2.76× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,620.3 | 947.7 | 2.76× faster |
| greater | 3 elements | 250.1 | 90.4 | 2.77× faster |
| vector norm: ord=0, axis=0 | 512 elements | 1,935.7 | 699.5 | 2.77× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,900.0 | 4,300.0 | 2.77× faster |
| Output reuse: equal | 128 × 256, float64, column-major input and output | 6,689.5 | 2,417.0 | 2.77× faster |
| bitwise xor | 3 elements | 240.3 | 86.7 | 2.77× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,200.0 | 4,400.0 | 2.77× faster |
| floor divide | 1,024 elements | 5,100.8 | 1,836.6 | 2.78× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,950.0 | 4,300.0 | 2.78× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 685.2 | 246.1 | 2.78× faster |
| not equal | 3 elements | 259.6 | 93.2 | 2.79× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,437.9 | 874.2 | 2.79× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,300.0 | 1,900.0 | 2.79× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,300.0 | 1,900.0 | 2.79× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 2,499.2 | 895.3 | 2.79× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 645.7 | 231.3 | 2.79× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,391.8 | 856.6 | 2.79× faster |
| 2D vector subtraction | pre-existing rows | 263.9 | 94.5 | 2.79× faster |
| eye | 2 × 2 | 749.8 | 268.3 | 2.79× faster |
| Array method: all | 1,024 elements | 842.8 | 301.5 | 2.80× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,300.0 | 4,400.0 | 2.80× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 709.8 | 253.8 | 2.80× faster |
| Strided predicates: isnan | 4 × 8 × 4, float64, reversed batches, stepped last axis | 509.0 | 182.0 | 2.80× faster |
| 2D vector unary plus | pre-existing rows | 246.5 | 88.1 | 2.80× faster |
| less | 3 elements | 249.3 | 89.1 | 2.80× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,393.0 | 854.7 | 2.80× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,000.0 | 2.80× faster |
| Array method: min | 3 elements | 359.0 | 128.2 | 2.80× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,674.6 | 954.7 | 2.80× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,521.9 | 899.2 | 2.80× faster |
| 3D vector subtraction | pre-existing rows | 268.6 | 95.7 | 2.81× faster |
| Column-major output: equal | 128 × 256, float64, transposed | 6,542.3 | 2,324.5 | 2.81× faster |
| eye | 32 × 32 | 1,044.3 | 371.0 | 2.81× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,550.0 | 4,100.0 | 2.82× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,669.1 | 946.1 | 2.82× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,400.0 | 850.0 | 2.82× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,412.5 | 853.9 | 2.83× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,338.0 | 473.4 | 2.83× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,600.0 | 4,100.0 | 2.83× faster |
| integer subtract | 3 elements, int64 | 238.3 | 84.2 | 2.83× faster |
| Output reuse: invert | 8 × 3, int64 | 204.5 | 72.2 | 2.83× faster |
| vstack | 1,024 elements | 1,665.0 | 587.8 | 2.83× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 11,900.0 | 4,200.0 | 2.83× faster |
| right shift | 3 elements | 258.5 | 91.2 | 2.83× faster |
| Array method: prod | 3 elements | 456.0 | 160.7 | 2.84× faster |
| Output reuse: add | 32,768 elements, packed float64 | 8,837.1 | 3,113.5 | 2.84× faster |
| 3D vector negation | pre-existing rows | 251.2 | 88.5 | 2.84× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,550.0 | 1,250.0 | 2.84× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 379.7 | 133.6 | 2.84× faster |
| Output reuse: isinf | 8 × 3, float64 | 209.7 | 73.7 | 2.85× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,700.0 | 1,300.0 | 2.85× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 712.7 | 250.3 | 2.85× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 380.9 | 133.6 | 2.85× faster |
| mod | 3 elements | 265.4 | 93.0 | 2.85× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,560.2 | 896.1 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,423.8 | 848.0 | 2.86× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,541.0 | 1,238.7 | 2.86× faster |
| left shift | 3 elements | 244.2 | 85.4 | 2.86× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,300.0 | 4,300.0 | 2.86× faster |
| ones | 1,024 elements | 790.0 | 276.1 | 2.86× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 666.8 | 232.8 | 2.86× faster |
| Arguments: reshape copy | 8 × 3, float64 | 772.2 | 269.5 | 2.87× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 688.3 | 240.2 | 2.87× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 11,900.0 | 4,150.0 | 2.87× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,200.0 | 4,250.0 | 2.87× faster |
| Strided predicates: isinf | 256 × 128, float64, fully reversed | 5,172.4 | 1,801.8 | 2.87× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,600.0 | 1,600.0 | 2.88× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,300.0 | 800.0 | 2.88× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,300.0 | 800.0 | 2.88× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 16,100.0 | 5,600.0 | 2.88× faster |
| less equal | 3 elements | 260.2 | 90.5 | 2.88× faster |
| 2D vector negation | pre-existing rows | 247.9 | 86.2 | 2.88× faster |
| Typed indices: take | 1,024 indices, int64 matrix, reversed 3D int64 indices | 2,443.5 | 849.5 | 2.88× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 16,400.0 | 5,700.0 | 2.88× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,900.0 | 2,050.0 | 2.88× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,585.2 | 898.0 | 2.88× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 703.9 | 244.5 | 2.88× faster |
| Output reuse: isnan | 8 × 3, float64 | 208.8 | 72.5 | 2.88× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 747.3 | 259.4 | 2.88× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 900.0 | 2.89× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,600.0 | 900.0 | 2.89× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,600.0 | 900.0 | 2.89× faster |
| Output reuse: signbit | 8 × 3, float64 | 202.8 | 70.2 | 2.89× faster |
| Output reuse: sum | 512 × 3, float64 | 4,721.0 | 1,634.0 | 2.89× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,700.4 | 934.4 | 2.89× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 656.2 | 227.0 | 2.89× faster |
| flip | 1,024 elements | 346.2 | 119.7 | 2.89× faster |
| int64 | scalar 1,024 | 209.7 | 72.5 | 2.89× faster |
| int64 | scalar 3 | 210.0 | 72.5 | 2.90× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 14,325.0 | 4,940.0 | 2.90× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 1,000.0 | 2.90× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 652.7 | 225.0 | 2.90× faster |
| flip | 3 elements | 347.3 | 119.7 | 2.90× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,500.0 | 1,550.0 | 2.90× faster |
| fmin.different | 3 elements | 261.5 | 90.0 | 2.91× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 730.8 | 251.5 | 2.91× faster |
| isclose | 128 × 128, strided int64, broadcast column | 46,810.4 | 16,088.5 | 2.91× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,581.6 | 886.7 | 2.91× faster |
| interp.periodic | 1,024 elements | 25,476.0 | 8,745.5 | 2.91× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 1,871.1 | 642.2 | 2.91× faster |
| Output reuse: floor | 8 × 3, float64 | 208.5 | 71.5 | 2.92× faster |
| outer | 1,024 elements | 6,677.7 | 2,285.7 | 2.92× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,800.0 | 1,300.0 | 2.92× faster |
| copy | 3 elements | 305.7 | 104.5 | 2.93× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 701.6 | 239.8 | 2.93× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,482.4 | 848.4 | 2.93× faster |
| Output reuse: rint | 8 × 3, float64 | 207.3 | 70.8 | 2.93× faster |
| bitwise and | 3 elements | 255.2 | 87.1 | 2.93× faster |
| Output reuse: isfinite | 8 × 3, float64 | 209.2 | 71.2 | 2.94× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 699.2 | 237.9 | 2.94× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 701.0 | 238.5 | 2.94× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 687.9 | 234.0 | 2.94× faster |
| intp | scalar 3 | 210.5 | 71.5 | 2.94× faster |
| intp | scalar 1,024 | 211.3 | 71.7 | 2.95× faster |
| Output reuse: negative | 8 × 3, float64 | 219.7 | 74.5 | 2.95× faster |
| count nonzero | 3 elements | 248.5 | 84.2 | 2.95× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 916.4 | 310.5 | 2.95× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 693.4 | 234.4 | 2.96× faster |
| 3D vector component-wise multiplication | pre-existing rows | 278.1 | 94.0 | 2.96× faster |
| integer multiply | 3 elements, int64 | 251.0 | 84.7 | 2.96× faster |
| Array method: any | 3 elements | 735.0 | 248.0 | 2.96× faster |
| integer operator.power | 1,024 elements, int64 | 1,517.1 | 511.8 | 2.96× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,450.0 | 4,200.0 | 2.96× faster |
| Column-major output: logical xor | 128 × 256, float64, transposed | 19,649.5 | 6,623.0 | 2.97× faster |
| squeeze | 1 × 3 | 241.5 | 81.3 | 2.97× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 11,900.0 | 4,000.0 | 2.97× faster |
| Output reuse: logical xor | 128 × 256, float64, column-major input and output | 19,750.2 | 6,624.8 | 2.98× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,182.8 | 732.0 | 2.98× faster |
| sort | 3 elements, non-monotonic | 591.2 | 198.2 | 2.98× faster |
| Output reuse: nanmax across strided rows | 512 × 64, float64, step -1 | 15,016.2 | 5,033.2 | 2.98× faster |
| Output reuse: absolute | 4 × 4 × 8, reversed int64 input and stepped output | 604.8 | 202.0 | 2.99× faster |
| Output reuse: ceil | 8 × 3, float64 | 207.5 | 69.3 | 2.99× faster |
| 2D vector addition | pre-existing rows | 272.9 | 91.1 | 3.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,900.0 | 1,300.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,400.0 | 800.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,170.0 | 390.0 | 3.00× faster |
| Arguments: take clip | 512 × 3, float64 | 1,890.0 | 630.0 | 3.00× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,119.5 | 705.5 | 3.00× faster |
| Output reuse: abs | 8 × 3, float64 | 226.0 | 75.2 | 3.01× faster |
| Output reuse: trunc | 8 × 3, float64 | 208.0 | 69.0 | 3.01× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 11,800.0 | 3,900.0 | 3.03× faster |
| Strided predicates: signbit | 256 × 128, float64, fully reversed | 5,198.2 | 1,717.3 | 3.03× faster |
| Output reuse: nanmin across strided rows | 512 × 64, float64, step -1 | 14,727.0 | 4,864.0 | 3.03× faster |
| Truth queries: count nonzero | 8 × 32 × 32, float64, stepped last axis, axis 0 | 8,363.5 | 2,759.7 | 3.03× faster |
| 3D vector addition | pre-existing rows | 265.2 | 87.5 | 3.03× faster |
| Arguments: bincount weights | 512 elements | 940.0 | 310.0 | 3.03× faster |
| Arguments: interp period | 512 elements | 9,615.0 | 3,170.0 | 3.03× faster |
| integer operator.less equal | 3 elements, int64 | 275.5 | 90.7 | 3.04× faster |
| Strided predicates: isnan | 8 × 16, float64, fully reversed | 393.2 | 128.7 | 3.06× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,750.0 | 900.0 | 3.06× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,750.0 | 900.0 | 3.06× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,750.5 | 900.0 | 3.06× faster |
| Output reuse: positive | 8 × 3, float64 | 221.0 | 72.0 | 3.07× faster |
| integer operator.greater equal | 3 elements, int64 | 277.8 | 90.4 | 3.07× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 1,787.9 | 581.3 | 3.08× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,000.0 | 1,950.0 | 3.08× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 416.4 | 135.2 | 3.08× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,850.0 | 600.0 | 3.08× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,850.0 | 600.0 | 3.08× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,850.0 | 600.0 | 3.08× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,394.7 | 451.8 | 3.09× faster |
| frombuffer.offset | 1,024 elements | 445.5 | 144.3 | 3.09× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 1,939.8 | 627.3 | 3.09× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,300.0 | 420.0 | 3.10× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,802.0 | 904.7 | 3.10× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 4,088.5 | 1,320.0 | 3.10× faster |
| fliplr | 3 elements | 284.5 | 91.7 | 3.10× faster |
| fliplr | 1,024 elements | 285.5 | 91.8 | 3.11× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| integer operator.equal | 3 elements, int64 | 282.0 | 90.5 | 3.12× faster |
| arange | 1,024 elements | 615.5 | 197.1 | 3.12× faster |
| Slice assignment | 64 × 48 × 8, int64 to float64, reversed middle axis | 12,394.9 | 3,967.8 | 3.12× faster |
| frombuffer.offset | 3 elements | 450.0 | 144.0 | 3.12× faster |
| Output reuse: invert | 4 × 4 × 8, reversed bool input and stepped output | 592.3 | 189.5 | 3.13× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,391.7 | 445.0 | 3.13× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 408.7 | 130.6 | 3.13× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 2,809.8 | 897.3 | 3.13× faster |
| Strided predicates: signbit | 8 × 16, float64, fully reversed | 377.5 | 120.5 | 3.13× faster |
| interp | 16 × 16, strided float64 queries, 2 samples | 1,478.7 | 471.5 | 3.14× faster |
| array equiv | 1,024 elements | 1,318.0 | 419.0 | 3.15× faster |
| Output reuse: fabs | 8 × 3, float64 | 218.8 | 69.5 | 3.15× faster |
| Strided predicates: isfinite | 8 × 16, float64, fully reversed | 409.3 | 130.0 | 3.15× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,300.0 | 2,000.0 | 3.15× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,100.0 | 1,300.0 | 3.15× faster |
| Arguments: fromiter count | 512 Python integers | 6,960.0 | 2,200.0 | 3.16× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,930.0 | 610.0 | 3.16× faster |
| Strided predicates: isinf | 8 × 16, float64, fully reversed | 394.0 | 124.5 | 3.16× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,800.0 | 1,200.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,800.0 | 1,200.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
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
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,200.0 | 4,800.0 | 3.17× faster |
| in-place floor divide | 1,024 elements | 1,900.0 | 600.0 | 3.17× faster |
| Output reuse: sqrt | 4 × 512 × 8, stepped int64 input and float64 output | 11,484.5 | 3,623.0 | 3.17× faster |
| Output reuse: fmax | 8 × 3, float64 | 346.5 | 109.3 | 3.17× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,273.0 | 716.8 | 3.17× faster |
| count nonzero | 1,024 elements | 539.7 | 170.0 | 3.17× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 622.7 | 196.1 | 3.18× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 850.0 | 3.18× faster |
| integer mod | 1,024 elements, int64 | 1,629.6 | 513.0 | 3.18× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,069.0 | 336.5 | 3.18× faster |
| Output reuse: fmin | 8 × 3, float64 | 345.5 | 108.7 | 3.18× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,118.0 | 666.0 | 3.18× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,700.0 | 2,100.0 | 3.19× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,700.0 | 2,100.0 | 3.19× faster |
| array equal | 1,024 elements | 1,118.8 | 350.3 | 3.19× faster |
| 2D vector component-wise multiplication | pre-existing rows | 279.9 | 87.5 | 3.20× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,400.0 | 2,000.0 | 3.20× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,400.0 | 2,000.0 | 3.20× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,200.0 | 4,750.0 | 3.20× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,047.7 | 639.5 | 3.20× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,996.1 | 935.5 | 3.20× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 683.6 | 213.3 | 3.20× faster |
| operator.left shift | 3 elements | 282.5 | 88.1 | 3.21× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,100.0 | 4,700.0 | 3.21× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 687.9 | 214.1 | 3.21× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,141.8 | 666.4 | 3.21× faster |
| Output reuse: hypot | 8 × 3, float64 | 414.0 | 128.5 | 3.22× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 900.0 | 3.22× faster |
| fromiter | 1,024 elements | 13,522.7 | 4,195.7 | 3.22× faster |
| integer operator.greater | 3 elements, int64 | 277.2 | 86.0 | 3.22× faster |
| trace | 32 × 32 | 826.2 | 256.3 | 3.22× faster |
| Array protocol: repr | 1,024 int64 elements | 18,531.0 | 5,735.0 | 3.23× faster |
| logical xor | 1,024 elements | 902.1 | 279.1 | 3.23× faster |
| operator.xor | 3 elements | 263.0 | 81.3 | 3.23× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,800.0 | 2,100.0 | 3.24× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,800.0 | 2,100.0 | 3.24× faster |
| sum | 4 × 4 × 8 × 8, int64, strided axes (0, 2) | 3,229.7 | 997.0 | 3.24× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 2,657.0 | 818.8 | 3.24× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,950.0 | 600.0 | 3.25× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,900.0 | 1,200.0 | 3.25× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,600.0 | 800.0 | 3.25× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 800.0 | 3.25× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 709.8 | 218.0 | 3.26× faster |
| integer operator.bitwise and | 3 elements, int64 | 267.2 | 82.0 | 3.26× faster |
| integer operator.not equal | 3 elements, int64 | 279.3 | 85.7 | 3.26× faster |
| Truth queries: any | 8 × 32 × 32, float64, stepped last axis, all zeros | 5,001.5 | 1,534.5 | 3.26× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 677.3 | 207.8 | 3.26× faster |
| matmul | 3 elements | 455.8 | 139.7 | 3.26× faster |
| cumprod | 1,024 elements | 4,465.9 | 1,368.7 | 3.26× faster |
| random.rand | 3 elements | 447.8 | 137.2 | 3.26× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,091.8 | 946.1 | 3.27× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,800.0 | 550.0 | 3.27× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,200.0 | 2,200.0 | 3.27× faster |
| 3D vector component-wise division | pre-existing rows | 270.7 | 82.7 | 3.27× faster |
| integer operator.bitwise or | 3 elements, int64 | 264.9 | 80.8 | 3.28× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,400.0 | 1,950.0 | 3.28× faster |
| broadcast arrays | 3 elements | 937.7 | 285.7 | 3.28× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,948.0 | 896.9 | 3.29× faster |
| integer operator.multiply | 3 elements, int64 | 280.5 | 85.3 | 3.29× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,200.0 | 3,100.0 | 3.29× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,150.0 | 4,600.0 | 3.29× faster |
| integer operator.add | 3 elements, int64 | 270.1 | 82.0 | 3.29× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,988.3 | 906.2 | 3.30× faster |
| Order queries: searchsorted | 4,096 int64 values, 32 × 32 queries, strided | 10,415.7 | 3,158.0 | 3.30× faster |
| integer operator.less | 3 elements, int64 | 282.1 | 85.5 | 3.30× faster |
| broadcast arrays | 1,024 elements | 936.5 | 283.8 | 3.30× faster |
| integer power | 1,024 elements, int64 | 1,505.3 | 455.5 | 3.30× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,116.8 | 943.0 | 3.31× faster |
| random.randint | 1,024 elements | 9,398.2 | 2,843.0 | 3.31× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,808.6 | 849.2 | 3.31× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,979.7 | 900.8 | 3.31× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 14,900.0 | 4,500.0 | 3.31× faster |
| variable-count repeat | 512 elements, float64, reversed | 10,600.0 | 3,200.0 | 3.31× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,650.0 | 800.0 | 3.31× faster |
| Output reuse: copysign | 8 × 3, float64 | 337.0 | 101.7 | 3.31× faster |
| trace | 1 × 3 | 812.3 | 245.0 | 3.32× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,300.0 | 1,900.0 | 3.32× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 546.5 | 164.8 | 3.32× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,117.2 | 939.8 | 3.32× faster |
| integer pow | 1,024 elements, int64 | 1,503.6 | 452.8 | 3.32× faster |
| argsort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 4,640.2 | 1,394.5 | 3.33× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,845.7 | 855.1 | 3.33× faster |
| Order queries: argmax | 256 × 128 float64, axis 1 | 11,877.7 | 3,569.0 | 3.33× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,849.6 | 856.2 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,000.0 | 4,500.0 | 3.33× faster |
| integer operator.subtract | 3 elements, int64 | 267.0 | 80.1 | 3.33× faster |
| vstack | 3 elements | 1,267.2 | 379.7 | 3.34× faster |
| sum | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 3,561.5 | 1,066.5 | 3.34× faster |
| linspace: dtype=float64 | 512 samples | 3,240.0 | 970.0 | 3.34× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,350.0 | 1,900.0 | 3.34× faster |
| random.rand | 1,024 elements | 3,928.0 | 1,173.3 | 3.35× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 14,750.0 | 4,400.0 | 3.35× faster |
| flatnonzero | 3 elements | 795.8 | 236.7 | 3.36× faster |
| integer remainder | 1,024 elements, int64 | 1,639.1 | 487.4 | 3.36× faster |
| variable-count repeat | 512 elements, int64, reversed | 11,100.0 | 3,300.0 | 3.36× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,170.0 | 645.0 | 3.36× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,149.7 | 341.5 | 3.37× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,200.0 | 950.0 | 3.37× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,400.0 | 1,900.0 | 3.37× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,400.0 | 1,900.0 | 3.37× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 800.0 | 3.38× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,100.0 | 2,100.0 | 3.38× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,082.0 | 614.8 | 3.39× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,246.5 | 958.6 | 3.39× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,100.0 | 1,800.0 | 3.39× faster |
| array equiv | 3 elements | 1,033.0 | 304.7 | 3.39× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,381.2 | 701.6 | 3.39× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,234.4 | 657.8 | 3.40× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 14,950.0 | 4,400.0 | 3.40× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 500.0 | 3.40× faster |
| operator.right shift | 3 elements | 278.5 | 81.9 | 3.40× faster |
| Output reuse: nanmax along axis 0 | 8 × 33, float64, finite/NaN | 1,885.5 | 554.2 | 3.40× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,150.0 | 2,100.0 | 3.40× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,250.0 | 660.0 | 3.41× faster |
| argsort | 16 × 64, int64, wide range, strided axis 0 | 4,809.5 | 1,409.8 | 3.41× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,050.0 | 600.0 | 3.42× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,050.0 | 600.0 | 3.42× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 917.8 | 268.5 | 3.42× faster |
| Output reuse: add | 8 × 3, float64 | 343.7 | 100.5 | 3.42× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,500.0 | 1,900.0 | 3.42× faster |
| diff | 1,024 elements | 1,646.2 | 481.0 | 3.42× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 550.8 | 160.9 | 3.42× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,085.2 | 609.0 | 3.42× faster |
| logical not | 1,024 elements | 677.6 | 197.7 | 3.43× faster |
| Strided predicates: signbit | 4 × 8 × 4, int64, reversed batches, stepped last axis | 538.0 | 156.8 | 3.43× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,046.9 | 887.5 | 3.43× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 574.6 | 167.2 | 3.44× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,750.0 | 800.0 | 3.44× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,020.3 | 587.5 | 3.44× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 900.0 | 3.44× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,100.0 | 900.0 | 3.44× faster |
| vecdot | 3 elements | 421.0 | 122.2 | 3.45× faster |
| Array protocol: iter | 3 int64 elements | 481.7 | 139.8 | 3.45× faster |
| Order queries: searchsorted | 64 float64 values, 4 × 4 queries, strided | 926.2 | 268.5 | 3.45× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,700.0 | 3,100.0 | 3.45× faster |
| positive | 1,024 elements | 644.4 | 186.3 | 3.46× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,027.3 | 874.2 | 3.46× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 487.9 | 140.6 | 3.47× faster |
| random.uniform | 1,024 elements | 5,099.5 | 1,469.2 | 3.47× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 694.5 | 200.0 | 3.47× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,538.7 | 730.9 | 3.47× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,953.9 | 850.0 | 3.48× faster |
| Output reuse: nanmin across rows | 512 × 64, float64 | 11,734.7 | 3,373.7 | 3.48× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 1,984.8 | 569.9 | 3.48× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,277.7 | 366.0 | 3.49× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 702.0 | 200.8 | 3.50× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 800.0 | 3.50× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,150.0 | 900.0 | 3.50× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 800.0 | 3.50× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 800.0 | 3.50× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 800.0 | 3.50× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 800.0 | 3.50× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,170.0 | 620.0 | 3.50× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 980.0 | 280.0 | 3.50× faster |
| allclose | 128 × 128, strided float64, broadcast column | 47,676.4 | 13,571.7 | 3.51× faster |
| array equal | 3 elements | 885.7 | 252.0 | 3.51× faster |
| Output reuse: nanmax across rows | 512 × 64, float64 | 11,782.5 | 3,348.8 | 3.52× faster |
| diff | 3 elements | 1,377.0 | 391.2 | 3.52× faster |
| isclose | 128 × 128, strided float64, broadcast column | 47,251.2 | 13,421.5 | 3.52× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,000.0 | 1,700.0 | 3.53× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 574.6 | 162.5 | 3.54× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 585.9 | 165.6 | 3.54× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,900.0 | 1,100.0 | 3.55× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,352.5 | 663.5 | 3.55× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 512.9 | 144.6 | 3.55× faster |
| Output reuse: remainder | 512 × 3, float64 | 7,201.2 | 2,027.7 | 3.55× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,687.3 | 474.6 | 3.56× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,400.0 | 1,800.0 | 3.56× faster |
| 2D repeat, axis 0 | 8 × 12, count 2 | 682.2 | 191.8 | 3.56× faster |
| inner | 4,096 values per vector, 8 × 8 Boolean inner products | 850.2 | 239.0 | 3.56× faster |
| Output reuse: logical not | 512 × 3, float64 | 874.2 | 245.7 | 3.56× faster |
| Output reuse: subtract | 8 × 3, float64 | 341.2 | 95.8 | 3.56× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 504.5 | 141.6 | 3.56× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,670.0 | 1,590.0 | 3.57× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,800.0 | 1,900.0 | 3.58× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,800.0 | 1,900.0 | 3.58× faster |
| Output reuse: divide | 8 × 3, float64 | 333.3 | 93.0 | 3.58× faster |
| bincount | 16 × 16, flattened, stepped float64 weights | 989.3 | 276.0 | 3.58× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 511.2 | 142.6 | 3.58× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,900.0 | 530.0 | 3.58× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,100.0 | 1,700.0 | 3.59× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,100.0 | 1,700.0 | 3.59× faster |
| Array method: prod | 1,024 elements | 1,750.0 | 487.7 | 3.59× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,550.0 | 2,100.0 | 3.60× faster |
| sort | 16 × 64, bool, strided axis 0 | 12,616.2 | 3,508.0 | 3.60× faster |
| identity | 32 × 32 | 1,416.3 | 393.7 | 3.60× faster |
| sign | 1,024 elements | 1,200.8 | 333.7 | 3.60× faster |
| remainder | 1,024 elements | 5,184.4 | 1,440.3 | 3.60× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 500.0 | 3.60× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,800.0 | 500.0 | 3.60× faster |
| 2D repeat, axis 1 | 48 × 64, count 2 | 4,639.0 | 1,282.3 | 3.62× faster |
| argmax | 1,024 elements | 1,071.0 | 296.0 | 3.62× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, stepped int64 indices | 5,195.0 | 1,432.7 | 3.63× faster |
| clip | 16 × 16, int64, broadcast array bounds | 2,122.0 | 584.5 | 3.63× faster |
| Array method: sum | 1,024 elements | 557.8 | 153.4 | 3.64× faster |
| Output reuse: mean | 512 × 3, float64 | 6,278.0 | 1,724.5 | 3.64× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,930.0 | 530.0 | 3.64× faster |
| 3D vector addition | indexed row, tuple as right operand | 526.2 | 144.5 | 3.64× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 850.0 | 3.65× faster |
| rollaxis | 16 × 64 | 511.7 | 140.3 | 3.65× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 530.6 | 145.3 | 3.65× faster |
| Array method: any | 1,024 elements | 916.7 | 251.0 | 3.65× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,400.0 | 1,750.0 | 3.66× faster |
| normalize | 1,024 elements | 2,347.6 | 641.9 | 3.66× faster |
| Overlapping slice assignment | 128 × 31, stepped int64 | 3,167.5 | 866.0 | 3.66× faster |
| Order queries: argmax | 8 × 16 float64, axis 1 | 892.0 | 243.7 | 3.66× faster |
| squared length | 128 values, packed bool | 194.8 | 53.2 | 3.66× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,200.0 | 600.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,300.0 | 900.0 | 3.67× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,300.0 | 900.0 | 3.67× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,200.0 | 600.0 | 3.67× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,200.0 | 600.0 | 3.67× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,200.0 | 600.0 | 3.67× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,200.0 | 600.0 | 3.67× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 600.0 | 3.67× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,200.0 | 600.0 | 3.67× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,200.0 | 600.0 | 3.67× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,200.0 | 600.0 | 3.67× faster |
| take | 1,024 elements | 1,518.7 | 413.5 | 3.67× faster |
| Output reuse: hypot | 512 × 3, float64 | 4,981.8 | 1,354.5 | 3.68× faster |
| ones like | 1,024 elements | 1,049.5 | 285.0 | 3.68× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,500.0 | 950.0 | 3.68× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,140.0 | 580.0 | 3.69× faster |
| mod | 1,024 elements | 5,008.1 | 1,357.3 | 3.69× faster |
| Output reuse: left shift | 512 × 3, int64 | 706.2 | 191.3 | 3.69× faster |
| Arguments: clip bounds | 512 × 3, float64 | 1,810.0 | 490.0 | 3.69× faster |
| Output reuse: right shift | 512 × 3, int64 | 708.8 | 191.8 | 3.70× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 2,829.3 | 765.2 | 3.70× faster |
| rollaxis | 1 × 3 | 508.5 | 137.5 | 3.70× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,700.0 | 1,000.0 | 3.70× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,850.0 | 500.0 | 3.70× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,850.0 | 500.0 | 3.70× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,700.0 | 1,000.0 | 3.70× faster |
| Arguments: take clip | 8 × 3, float64 | 735.0 | 198.5 | 3.70× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,471.1 | 666.4 | 3.71× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 508.0 | 136.9 | 3.71× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,215.2 | 866.4 | 3.71× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,900.0 | 1,050.0 | 3.71× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 700.0 | 3.71× faster |
| ravel multi index | 3 elements | 686.5 | 184.5 | 3.72× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,350.0 | 900.0 | 3.72× faster |
| Output reuse: multiply | 8 × 3, float64 | 340.7 | 91.5 | 3.72× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 2,050.0 | 550.0 | 3.73× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 1,792.6 | 480.9 | 3.73× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 2,830.9 | 759.4 | 3.73× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 585.9 | 157.0 | 3.73× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, row-major output | 485.3 | 130.0 | 3.73× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 521.1 | 139.4 | 3.74× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 509.9 | 136.2 | 3.74× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 2,667.6 | 711.7 | 3.75× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,500.0 | 2,000.0 | 3.75× faster |
| 2D vector addition | indexed row, tuple as left operand | 532.5 | 141.7 | 3.76× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 413.2 | 109.9 | 3.76× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,162.5 | 575.0 | 3.76× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 2,673.4 | 710.2 | 3.76× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 600.4 | 159.4 | 3.77× faster |
| 2D vector addition | indexed row, tuple as right operand | 510.9 | 135.6 | 3.77× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,400.0 | 900.0 | 3.78× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,400.0 | 900.0 | 3.78× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,230.0 | 590.0 | 3.78× faster |
| Truth queries: count nonzero | 512 × 64, float64, packed, axis 0 | 17,582.2 | 4,649.5 | 3.78× faster |
| count nonzero | 16,384 values, packed bool | 815.7 | 215.5 | 3.79× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,060.0 | 280.0 | 3.79× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 606.6 | 160.2 | 3.79× faster |
| Output reuse: positive | 512 × 3, float64 | 801.2 | 211.5 | 3.79× faster |
| inner | 64 values per vector, 8 × 8 Boolean inner products | 880.0 | 232.3 | 3.79× faster |
| divmod | 3 elements | 574.7 | 151.6 | 3.79× faster |
| dot | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 22,509.5 | 5,935.3 | 3.79× faster |
| squared length | 16,384 values, packed bool | 816.7 | 215.3 | 3.79× faster |
| 2D vector subtraction | existing row, tuple as left operand | 427.9 | 112.8 | 3.79× faster |
| ix  | 3 elements | 1,679.8 | 442.7 | 3.79× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 555.2 | 146.3 | 3.79× faster |
| Output reuse: maximum | 8 × 3, float64 | 349.3 | 92.0 | 3.80× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 520.6 | 137.1 | 3.80× faster |
| Output reuse: nanmax | 512 × 3, float64 | 9,690.3 | 2,551.2 | 3.80× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| Output reuse: logical not | 128 × 256, float64, column-major input and output | 14,090.6 | 3,703.1 | 3.81× faster |
| ix  | 1,024 elements | 1,761.7 | 462.7 | 3.81× faster |
| Output reuse: nanmin along axis 0 | 8 × 33, float64, finite/NaN | 1,649.5 | 433.2 | 3.81× faster |
| Arguments: searchsorted right | 512 elements | 800.0 | 210.0 | 3.81× faster |
| dot | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 182,189.5 | 47,810.3 | 3.81× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,100.0 | 1,600.0 | 3.81× faster |
| linspace: retstep=True | 512 samples | 3,020.0 | 790.0 | 3.82× faster |
| inner | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 178,867.0 | 46,779.1 | 3.82× faster |
| Arguments: full like shape | 8 × 3, float64 | 805.0 | 210.5 | 3.82× faster |
| 2D vector addition | existing row, tuple as left operand | 428.8 | 112.1 | 3.83× faster |
| linspace: dtype=int64 | 512 samples | 3,940.0 | 1,030.0 | 3.83× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,300.0 | 600.0 | 3.83× faster |
| in-place mod | 1,024 elements | 2,300.0 | 600.0 | 3.83× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 619.9 | 161.7 | 3.83× faster |
| Output reuse: minimum | 8 × 3, float64 | 355.0 | 92.5 | 3.84× faster |
| linalg.norm | 1,024 elements | 1,214.1 | 316.3 | 3.84× faster |
| identity | 2 × 2 | 1,128.8 | 293.7 | 3.84× faster |
| linspace: dtype=bool | 512 samples | 3,740.0 | 970.0 | 3.86× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,710.0 | 1,220.0 | 3.86× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 615.6 | 159.4 | 3.86× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 618.8 | 160.2 | 3.86× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 526.3 | 136.1 | 3.87× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,350.0 | 1,900.0 | 3.87× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 444.5 | 114.7 | 3.88× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 431.5 | 111.3 | 3.88× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 429.8 | 110.8 | 3.88× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 618.4 | 159.4 | 3.88× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,500.0 | 900.0 | 3.89× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,500.0 | 900.0 | 3.89× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,500.0 | 900.0 | 3.89× faster |
| ravel multi index | 64 × 64, broadcast, per-axis modes | 23,620.2 | 6,073.2 | 3.89× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 712.9 | 183.2 | 3.89× faster |
| Arguments: ones like shape | 8 × 3, float64 | 806.0 | 207.0 | 3.89× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 733.6 | 188.3 | 3.90× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 706.6 | 181.3 | 3.90× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,900.0 | 1,000.0 | 3.90× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,950.0 | 500.0 | 3.90× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,900.0 | 1,000.0 | 3.90× faster |
| Order queries: searchsorted | 64 int64 values, 4 × 4 queries, strided | 858.0 | 220.0 | 3.90× faster |
| inner | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 22,612.0 | 5,796.3 | 3.90× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,100.0 | 1,050.0 | 3.90× faster |
| integer operator.matmul | 3 elements, int64 | 477.9 | 122.3 | 3.91× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 799.7 | 204.5 | 3.91× faster |
| 3D vector subtraction | existing row, tuple as right operand | 443.1 | 113.3 | 3.91× faster |
| Column-major output: logical not | 128 × 256, float64, transposed | 13,806.4 | 3,528.7 | 3.91× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,700.0 | 1,200.0 | 3.92× faster |
| 3D vector addition | existing row, tuple as left operand | 447.9 | 114.1 | 3.93× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 613.3 | 156.2 | 3.93× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 1,820.3 | 463.3 | 3.93× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,009.0 | 256.3 | 3.94× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 609.4 | 154.7 | 3.94× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,209.4 | 814.5 | 3.94× faster |
| squared distance | 1,024 elements | 1,374.2 | 348.7 | 3.94× faster |
| 2D vector subtraction | existing row, tuple as right operand | 447.7 | 113.5 | 3.94× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 721.5 | 182.8 | 3.95× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 612.1 | 154.7 | 3.96× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 522.4 | 132.0 | 3.96× faster |
| Arguments: take wrap | 8 × 3, float64 | 768.0 | 194.0 | 3.96× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 1,696.9 | 428.1 | 3.96× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,588.5 | 400.2 | 3.97× faster |
| squared length | 128 values, stepped bool | 223.2 | 56.2 | 3.97× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 422.6 | 106.3 | 3.98× faster |
| count nonzero | 128 values, packed bool | 196.3 | 49.3 | 3.98× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,550.0 | 389.2 | 3.98× faster |
| where | 1,024 elements | 1,073.5 | 269.2 | 3.99× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,030.0 | 1,760.0 | 3.99× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,400.0 | 1,100.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,400.0 | 600.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,600.0 | 900.0 | 4.00× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,043.0 | 510.5 | 4.00× faster |
| 3D vector subtraction | existing row, tuple as left operand | 454.1 | 113.4 | 4.00× faster |
| integer divide | 3 elements, int64 | 516.4 | 128.9 | 4.01× faster |
| integer true divide | 3 elements, int64 | 517.0 | 129.0 | 4.01× faster |
| rad2deg | 1,024 elements | 1,198.2 | 298.4 | 4.02× faster |
| dot | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 26,349.2 | 6,560.0 | 4.02× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 680.9 | 169.5 | 4.02× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,025.0 | 1,250.0 | 4.02× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,644.5 | 657.8 | 4.02× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,022.7 | 501.6 | 4.03× faster |
| matmul | 1,024 elements | 884.3 | 219.2 | 4.03× faster |
| stack | 1,024 elements | 1,866.8 | 461.8 | 4.04× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 452.1 | 111.8 | 4.04× faster |
| 3D vector addition | indexed row, tuple as left operand | 548.8 | 135.7 | 4.04× faster |
| Strided predicates: isfinite | 4 × 8 × 4, int64, reversed batches, stepped last axis | 471.3 | 116.3 | 4.05× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 1,803.5 | 444.9 | 4.05× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 450.0 | 111.0 | 4.05× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,650.0 | 900.0 | 4.06× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 741.8 | 182.8 | 4.06× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,250.0 | 800.0 | 4.06× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 190.6 | 46.9 | 4.06× faster |
| Broadcast assignment | 4 × 8 × 32 × 2, stepped float64 | 3,277.3 | 804.5 | 4.07× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,060.0 | 1,240.0 | 4.08× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,900.0 | 1,200.0 | 4.08× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,500.0 | 1,100.0 | 4.09× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 774.2 | 189.1 | 4.09× faster |
| 2D vector addition | existing row, tuple as right operand | 451.2 | 110.2 | 4.09× faster |
| argsort | 16 × 64, bool, strided axis 0 | 13,740.7 | 3,353.0 | 4.10× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 692.2 | 168.8 | 4.10× faster |
| full like | 3 elements | 621.0 | 151.3 | 4.10× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 731.6 | 178.1 | 4.11× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 747.7 | 182.0 | 4.11× faster |
| Output reuse: sum Boolean rows | 512 × 64, bool | 12,116.0 | 2,949.0 | 4.11× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 732.4 | 178.1 | 4.11× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,300.0 | 800.0 | 4.12× faster |
| zeros like: dtype=bool | 8 elements | 785.0 | 190.0 | 4.13× faster |
| operator.matmul | 3 elements | 440.3 | 106.5 | 4.13× faster |
| interp.unordered | 3 elements | 604.0 | 145.5 | 4.15× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,500.0 | 600.0 | 4.17× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,500.0 | 600.0 | 4.17× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,000.0 | 1,200.0 | 4.17× faster |
| repeat | 1,024 elements | 1,906.5 | 456.8 | 4.17× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 550.0 | 4.18× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 751.6 | 179.7 | 4.18× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,467.2 | 589.1 | 4.19× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,100.0 | 500.0 | 4.20× faster |
| 3D vector addition | existing row, tuple as right operand | 466.8 | 111.0 | 4.21× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 190.6 | 45.3 | 4.21× faster |
| Output reuse: cumsum | 512 × 32, float64, reversed, flattened | 63,131.5 | 15,001.5 | 4.21× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,620.0 | 860.0 | 4.21× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 730.1 | 173.4 | 4.21× faster |
| Array method: sum | 3 elements | 378.4 | 89.7 | 4.22× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,800.0 | 900.0 | 4.22× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,800.0 | 900.0 | 4.22× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 737.3 | 174.0 | 4.24× faster |
| interp | 3 elements | 603.2 | 142.3 | 4.24× faster |
| integer true divide | 1,024 elements, int64 | 1,281.8 | 302.3 | 4.24× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 746.1 | 175.8 | 4.24× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,077.7 | 725.0 | 4.25× faster |
| hstack | 1,024 elements | 1,443.0 | 339.8 | 4.25× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,400.0 | 800.0 | 4.25× faster |
| where | 3 elements | 515.8 | 121.3 | 4.25× faster |
| linspace: endpoint=False | 512 samples | 2,815.0 | 660.0 | 4.27× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,200.0 | 750.0 | 4.27× faster |
| mean | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 4,427.5 | 1,035.7 | 4.27× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 458.3 | 107.2 | 4.28× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,502.0 | 1,052.7 | 4.28× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,850.0 | 900.0 | 4.28× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,124.0 | 262.3 | 4.29× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,516.8 | 353.5 | 4.29× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,507.4 | 1,050.0 | 4.29× faster |
| full | 3 elements | 497.8 | 115.8 | 4.30× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 743.0 | 172.7 | 4.30× faster |
| broadcast shapes | 3 elements | 906.0 | 210.5 | 4.30× faster |
| linalg.norm | 8 × 6, float64, ord='nuc' | 11,985.7 | 2,783.2 | 4.31× faster |
| radians | 1,024 elements | 1,196.4 | 277.6 | 4.31× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,001.2 | 232.2 | 4.31× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,815.0 | 420.0 | 4.32× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 189.1 | 43.7 | 4.33× faster |
| deg2rad | 1,024 elements | 1,211.5 | 279.6 | 4.33× faster |
| broadcast shapes | 1,024 elements | 907.0 | 209.3 | 4.33× faster |
| degrees | 1,024 elements | 1,203.3 | 277.1 | 4.34× faster |
| meshgrid | two 32-element vectors | 7,989.7 | 1,838.5 | 4.35× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 785.2 | 180.5 | 4.35× faster |
| Arguments: searchsorted right | 8 elements | 704.2 | 161.5 | 4.36× faster |
| array | 1,024 elements | 18,518.0 | 4,244.9 | 4.36× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,800.0 | 1,100.0 | 4.36× faster |
| Output reuse: equal | 8 × 3, float64 | 351.7 | 80.5 | 4.37× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 184.4 | 42.2 | 4.37× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,500.0 | 800.0 | 4.38× faster |
| indices | 32 × 32 | 2,390.7 | 546.3 | 4.38× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,258.2 | 744.5 | 4.38× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 188.3 | 43.0 | 4.38× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,200.0 | 500.0 | 4.40× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 500.0 | 4.40× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 500.0 | 4.40× faster |
| cumsum | 1,024 elements | 4,706.8 | 1,068.7 | 4.40× faster |
| vecdot | 4,096 values per vector, stepped bool vectors, first pair true | 379.2 | 85.7 | 4.42× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,860.0 | 420.0 | 4.43× faster |
| Output reuse: negative | 4 × 512 × 8, reversed float64 input and stepped output | 24,384.7 | 5,499.7 | 4.43× faster |
| integer operator.true divide | 3 elements, int64 | 556.2 | 125.3 | 4.44× faster |
| vecdot | 1,024 elements | 859.2 | 193.5 | 4.44× faster |
| Output reuse: greater | 8 × 3, float64 | 350.8 | 79.0 | 4.44× faster |
| Output reuse: greater equal | 8 × 3, float64 | 351.0 | 79.0 | 4.44× faster |
| Output reuse: less | 8 × 3, float64 | 351.3 | 79.0 | 4.45× faster |
| all | 1,024 elements | 1,374.5 | 308.8 | 4.45× faster |
| Output reuse: not equal | 8 × 3, float64 | 354.0 | 79.5 | 4.45× faster |
| Output reuse: less equal | 8 × 3, float64 | 356.3 | 80.0 | 4.45× faster |
| unique: multidimensional input | 128 × 8 × 4, strided int64, all options | 111,094.4 | 24,920.0 | 4.46× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,140.0 | 480.0 | 4.46× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,297.9 | 289.9 | 4.48× faster |
| Array protocol: iter | 1,024 int64 elements | 23,172.0 | 5,173.7 | 4.48× faster |
| Slice assignment | 4 × 4 × 8, int64 to float64, reversed middle axis | 307.8 | 68.7 | 4.48× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 27,880.0 | 6,210.0 | 4.49× faster |
| vecdot | 64 values per vector, stepped bool vectors, first pair true | 384.3 | 85.5 | 4.49× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,600.0 | 800.0 | 4.50× faster |
| Array protocol: reversed | 1,024 int64 elements | 22,940.0 | 5,091.2 | 4.51× faster |
| sort | 16 × 64, int64, wide range, strided axis 0 | 5,161.5 | 1,143.5 | 4.51× faster |
| argsort | 16 × 64, finite float64, strided axis 0 | 6,674.7 | 1,474.8 | 4.53× faster |
| repeat | 3 elements | 638.2 | 141.0 | 4.53× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,810.0 | 620.0 | 4.53× faster |
| sort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 5,194.2 | 1,144.0 | 4.54× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,500.0 | 550.0 | 4.55× faster |
| Output reuse: amax | 512 × 3, float64 | 9,374.8 | 2,059.5 | 4.55× faster |
| integer divide | 1,024 elements, int64 | 1,297.7 | 284.9 | 4.55× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| Output reuse: positive | 4 × 512 × 8, reversed float64 input and stepped output | 25,291.2 | 5,524.7 | 4.58× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,720.0 | 1,030.0 | 4.58× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 5,500.0 | 1,200.0 | 4.58× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,900.0 | 850.0 | 4.59× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,600.0 | 1,000.0 | 4.60× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,300.0 | 500.0 | 4.60× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 11,788.7 | 2,561.3 | 4.60× faster |
| argsort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 52,776.9 | 11,463.2 | 4.60× faster |
| zeros like: dtype=float | 8 elements | 830.0 | 180.0 | 4.61× faster |
| around | 1,024 elements | 972.7 | 210.8 | 4.61× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,700.0 | 800.0 | 4.62× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,700.0 | 800.0 | 4.62× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 12,157.0 | 2,623.8 | 4.63× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 28,350.0 | 6,115.0 | 4.64× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 12,485.6 | 2,693.0 | 4.64× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,100.0 | 1,100.0 | 4.64× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,100.0 | 1,100.0 | 4.64× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 30,360.0 | 6,540.0 | 4.64× faster |
| Arguments: index range | 512 × 3, float64 | 21,435.0 | 4,610.0 | 4.65× faster |
| Output reuse: round | 512 × 3, float64 | 888.5 | 190.5 | 4.66× faster |
| zeros like: dtype=bool | 512 elements | 840.0 | 180.0 | 4.67× faster |
| Output reuse: invert | 4 × 512 × 8, reversed int64 input and stepped output | 26,030.5 | 5,575.5 | 4.67× faster |
| clip | 1,024 elements | 1,641.3 | 350.6 | 4.68× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,060.0 | 440.0 | 4.68× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 12,343.4 | 2,634.0 | 4.69× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 857.4 | 182.8 | 4.69× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,769.5 | 803.0 | 4.69× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 3,773.8 | 803.9 | 4.69× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,160.0 | 460.0 | 4.70× faster |
| ptp | 1,024 elements | 1,703.5 | 362.5 | 4.70× faster |
| 2D vector cross product | pre-existing rows | 344.8 | 73.3 | 4.70× faster |
| operator.matmul | 1,024 elements | 870.3 | 184.7 | 4.71× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 862.5 | 182.8 | 4.72× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 710.9 | 150.4 | 4.73× faster |
| sort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 45,373.4 | 9,597.7 | 4.73× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,238.3 | 681.2 | 4.75× faster |
| zeros like: dtype=float | 512 elements | 1,000.0 | 210.0 | 4.76× faster |
| dot | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 210,161.5 | 44,014.2 | 4.77× faster |
| inner | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 27,549.0 | 5,763.0 | 4.78× faster |
| hypot | 1,024 elements | 4,344.5 | 906.9 | 4.79× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 709.0 | 147.7 | 4.80× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,305.0 | 480.0 | 4.80× faster |
| 3D vector dot product | pre-existing rows | 356.0 | 74.0 | 4.81× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,300.0 | 1,100.0 | 4.82× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 727.3 | 150.8 | 4.82× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, row-major output | 25,421.6 | 5,268.0 | 4.83× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,415.0 | 293.0 | 4.83× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 11,600.0 | 2,400.0 | 4.83× faster |
| unique with inverse indices | 512 elements, int64, reversed | 11,600.0 | 2,400.0 | 4.83× faster |
| Output reuse: stack | 8 × 3, float64 | 1,666.3 | 344.3 | 4.84× faster |
| Output reuse: prod | 512 × 3, float64 | 4,481.0 | 925.5 | 4.84× faster |
| argwhere | 1,024 elements | 3,555.4 | 733.6 | 4.85× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,800.0 | 1,400.0 | 4.86× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 197.7 | 40.6 | 4.87× faster |
| Output reuse: radians | 512 × 3, float64 | 1,624.2 | 333.3 | 4.87× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,900.0 | 800.0 | 4.88× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 5,850.0 | 1,200.0 | 4.88× faster |
| argsort | 64 × 64, bool, strided axis 0 | 27,015.7 | 5,533.7 | 4.88× faster |
| zeros like: dtype=int | 8 elements | 830.0 | 170.0 | 4.88× faster |
| broadcast to | 1,024 elements | 1,636.3 | 335.0 | 4.88× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,025.8 | 824.2 | 4.88× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step 2 | 1,656.5 | 337.8 | 4.90× faster |
| distance | 1,024 elements | 1,868.4 | 379.9 | 4.92× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 2,897.3 | 589.1 | 4.92× faster |
| stack | 3 elements | 1,312.9 | 266.5 | 4.93× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,070.0 | 420.0 | 4.93× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,085.0 | 220.0 | 4.93× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,700.0 | 750.0 | 4.93× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step -1 | 1,672.2 | 338.5 | 4.94× faster |
| broadcast to | 3 elements | 1,657.0 | 335.3 | 4.94× faster |
| Typed indices: repeat | 32 indices, int64 vector, strided int64 counts | 719.2 | 145.5 | 4.94× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,852.7 | 779.3 | 4.94× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,780.0 | 360.0 | 4.94× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step -1 | 1,755.7 | 354.0 | 4.96× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 3,829.3 | 770.5 | 4.97× faster |
| unique: return index | 512 elements | 8,650.0 | 1,740.0 | 4.97× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 3,989.5 | 801.6 | 4.98× faster |
| Truth queries: nonzero | 8 × 32 × 32, float64, reversed batches, stepped last axis | 33,027.7 | 6,636.0 | 4.98× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,066.4 | 1,016.4 | 4.98× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 403.0 | 80.8 | 4.99× faster |
| Output reuse: absolute | 4 × 512 × 8, reversed int64 input and stepped output | 27,558.5 | 5,525.2 | 4.99× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,000.0 | 800.0 | 5.00× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,000.0 | 1,200.0 | 5.00× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,500.0 | 700.0 | 5.00× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 3,000.1 | 600.0 | 5.00× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,362.9 | 671.1 | 5.01× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 30,825.0 | 6,150.0 | 5.01× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,294.1 | 657.0 | 5.01× faster |
| Output reuse: argmin | 8 × 3, float64 | 706.0 | 140.8 | 5.01× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 2,951.2 | 588.3 | 5.02× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,777.8 | 354.3 | 5.02× faster |
| 2D vector dot product | pre-existing rows | 366.0 | 72.9 | 5.02× faster |
| unique: multidimensional input | 8 × 8 × 4, strided int64, all options | 13,572.5 | 2,701.5 | 5.02× faster |
| dot | 3 elements | 388.1 | 77.1 | 5.03× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 350.5 | 69.5 | 5.04× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,189.8 | 632.0 | 5.05× faster |
| round | 1,024 elements | 901.9 | 178.5 | 5.05× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,452.3 | 485.2 | 5.05× faster |
| Strided predicates: isposinf | 128 × 256, float64, transposed, column-major output | 10,033.4 | 1,984.1 | 5.06× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,644.1 | 522.7 | 5.06× faster |
| dot | 1,024 elements | 834.3 | 164.8 | 5.06× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,050.0 | 800.0 | 5.06× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,550.0 | 700.0 | 5.07× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,405.5 | 474.2 | 5.07× faster |
| zeros like: dtype=int | 512 elements | 1,015.0 | 200.0 | 5.08× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 2,906.6 | 572.7 | 5.08× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 403.3 | 79.3 | 5.09× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 4,278.1 | 841.0 | 5.09× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,492.2 | 489.8 | 5.09× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 795.7 | 156.3 | 5.09× faster |
| Row scatter | 4 × 4 × 8, int64 to float64, reversed row indices | 707.8 | 139.0 | 5.09× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 402.8 | 79.0 | 5.10× faster |
| bincount | 1,024 elements | 1,267.7 | 248.0 | 5.11× faster |
| Output reuse: argmax | 8 × 3, float64 | 709.7 | 138.8 | 5.11× faster |
| Strided predicates: isneginf | 128 × 256, float64, transposed, column-major output | 9,469.8 | 1,843.7 | 5.14× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,714.5 | 721.9 | 5.15× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,189.8 | 424.0 | 5.16× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,108.6 | 989.1 | 5.16× faster |
| prod | 1,024 elements | 2,345.2 | 453.2 | 5.17× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step 2 | 1,769.2 | 341.5 | 5.18× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 315.6 | 60.9 | 5.18× faster |
| moveaxis | 16 × 64 | 2,055.7 | 396.2 | 5.19× faster |
| moveaxis | 1 × 3 | 2,058.7 | 396.5 | 5.19× faster |
| interp | 1,024 elements | 3,534.5 | 680.5 | 5.19× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 316.4 | 60.9 | 5.20× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 2,030.0 | 390.0 | 5.21× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,000.0 | 1,150.0 | 5.22× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,700.0 | 900.0 | 5.22× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,880.0 | 360.0 | 5.22× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 3,831.0 | 732.2 | 5.23× faster |
| Array method: mean | 1,024 elements | 1,643.5 | 313.3 | 5.25× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,942.2 | 558.6 | 5.27× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,700.0 | 700.0 | 5.29× faster |
| Arguments: index range | 8 × 3, float64 | 1,502.5 | 284.0 | 5.29× faster |
| inner | 3 elements | 517.2 | 97.5 | 5.30× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,910.0 | 360.0 | 5.31× faster |
| determinant | 32 × 32 | 6,301.2 | 1,185.6 | 5.31× faster |
| Output reuse: left shift | 8 × 3, int64 | 404.0 | 76.0 | 5.32× faster |
| inner | 1,024 elements | 1,013.5 | 190.5 | 5.32× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,503.8 | 846.2 | 5.32× faster |
| linalg.det | 32 × 32 | 6,308.1 | 1,185.1 | 5.32× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,295.7 | 991.4 | 5.34× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 2,609.8 | 487.5 | 5.35× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,981.7 | 929.5 | 5.36× faster |
| linalg.norm | 4 × 8, float64, ord=2.5 | 2,779.0 | 518.5 | 5.36× faster |
| Output reuse: nansum | 512 × 3, float64 | 7,575.7 | 1,412.8 | 5.36× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,830.0 | 340.0 | 5.38× faster |
| array split | 1,024 elements | 4,609.0 | 855.2 | 5.39× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,890.0 | 350.0 | 5.40× faster |
| Output reuse: sum Boolean rows | 8 × 64, bool | 1,584.5 | 293.2 | 5.40× faster |
| sort | 16 × 64, finite float64, strided axis 0 | 7,545.2 | 1,393.7 | 5.41× faster |
| Output reuse: right shift | 8 × 3, int64 | 404.0 | 74.5 | 5.42× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,800.0 | 700.0 | 5.43× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,800.0 | 700.0 | 5.43× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,800.0 | 700.0 | 5.43× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,120.0 | 390.0 | 5.44× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,645.0 | 670.0 | 5.44× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,303.1 | 239.1 | 5.45× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,409.8 | 258.6 | 5.45× faster |
| nonzero | 1,024 elements | 2,447.7 | 448.2 | 5.46× faster |
| Truth queries: argwhere | 8 × 32 × 32, float64, reversed batches, stepped last axis | 35,691.4 | 6,512.7 | 5.48× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,621.5 | 841.0 | 5.50× faster |
| flatnonzero | 1,024 elements | 2,841.7 | 516.8 | 5.50× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,849.3 | 881.3 | 5.50× faster |
| Typed indices: take | 32 indices, transposed int64 matrix, wrap mode | 6,719.5 | 1,219.7 | 5.51× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,397.7 | 434.4 | 5.52× faster |
| 3D vector squared length | pre-existing rows | 390.3 | 70.7 | 5.52× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 2,623.0 | 475.0 | 5.52× faster |
| dot | 4,096 values per vector, stepped bool vectors, no shared true value | 6,627.0 | 1,200.0 | 5.52× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,323.0 | 239.5 | 5.52× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,460.5 | 264.1 | 5.53× faster |
| 2D vector squared length | pre-existing rows | 389.2 | 70.3 | 5.54× faster |
| split | 1,024 elements | 5,619.7 | 1,014.5 | 5.54× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,143.8 | 566.4 | 5.55× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,685.5 | 303.2 | 5.56× faster |
| squared length | 1,024 elements | 901.3 | 162.0 | 5.56× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,514.5 | 271.9 | 5.57× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 2,818.4 | 505.9 | 5.57× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,900.0 | 700.0 | 5.57× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,415.2 | 253.9 | 5.57× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,440.0 | 435.0 | 5.61× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 342.2 | 60.9 | 5.62× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,500.0 | 800.0 | 5.62× faster |
| inner | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 209,755.0 | 37,197.8 | 5.64× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,686.3 | 298.5 | 5.65× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,857.3 | 1,738.0 | 5.67× faster |
| 2D roll | 48 × 64, shifts (1, -1) | 6,725.5 | 1,185.8 | 5.67× faster |
| split | 3 elements | 4,355.0 | 767.0 | 5.68× faster |
| meshgrid | two 3-element vectors | 7,152.7 | 1,250.5 | 5.72× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 2,614.8 | 456.3 | 5.73× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 864.5 | 150.8 | 5.73× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,396.1 | 243.0 | 5.75× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,600.0 | 800.0 | 5.75× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,970.0 | 690.0 | 5.75× faster |
| Output reuse: stack | 512 × 3, float64 | 4,900.8 | 850.7 | 5.76× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 2,633.2 | 457.0 | 5.76× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 872.3 | 150.8 | 5.78× faster |
| Strided predicates: isneginf | 256 × 128, float64, fully reversed | 12,006.5 | 2,074.8 | 5.79× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 911.7 | 157.0 | 5.81× faster |
| random.uniform | 3 elements | 1,212.5 | 208.7 | 5.81× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,650.0 | 800.0 | 5.81× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 918.7 | 157.8 | 5.82× faster |
| diagflat | 32 elements | 2,835.5 | 486.5 | 5.83× faster |
| ravel multi index | 1,024 elements | 3,949.7 | 677.5 | 5.83× faster |
| array split | 3 elements | 4,199.7 | 719.2 | 5.84× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,369.9 | 234.4 | 5.84× faster |
| isneginf | 1,024 elements | 1,184.2 | 201.8 | 5.87× faster |
| amin | 1,024 elements | 1,041.5 | 177.3 | 5.87× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,700.0 | 800.0 | 5.88× faster |
| around | 3 elements | 752.7 | 127.5 | 5.90× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 342.2 | 57.8 | 5.92× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 9,440.2 | 1,593.0 | 5.93× faster |
| Array protocol: contains | 1,024 int64 elements | 1,270.6 | 213.9 | 5.94× faster |
| amax | 1,024 elements | 1,046.0 | 175.8 | 5.95× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 362.5 | 60.9 | 5.95× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,748.0 | 629.0 | 5.96× faster |
| Arguments: std dtype | 512 × 3, float64 | 15,035.0 | 2,520.0 | 5.97× faster |
| Output reuse: nansum along axis 1 | 512 × 64, float64, finite/NaN | 29,888.7 | 4,992.5 | 5.99× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,455.0 | 410.0 | 5.99× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,455.0 | 410.0 | 5.99× faster |
| Output reuse: logical and | 512 × 3, float64 | 1,758.8 | 293.2 | 6.00× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 500.0 | 6.00× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 500.0 | 6.00× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,080.0 | 180.0 | 6.00× faster |
| Arguments: sort descending | 512 × 3, float64 | 6,930.0 | 1,155.0 | 6.00× faster |
| Output reuse: take | 512 × 3, float64 | 2,141.0 | 354.5 | 6.04× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,866.8 | 474.5 | 6.04× faster |
| Arguments: var dtype | 512 × 3, float64 | 14,415.0 | 2,380.0 | 6.06× faster |
| Output reuse: std | 512 × 3, float64 | 15,984.0 | 2,628.8 | 6.08× faster |
| Array method: mean | 3 elements | 1,454.5 | 238.8 | 6.09× faster |
| argmin | 1,024 elements | 1,072.5 | 176.0 | 6.09× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 853.1 | 139.8 | 6.10× faster |
| take | 3 elements | 749.5 | 122.7 | 6.11× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,900.0 | 800.0 | 6.13× faster |
| Output reuse: var | 512 × 3, float64 | 15,309.8 | 2,497.2 | 6.13× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,440.0 | 560.0 | 6.14× faster |
| squared length | 3 elements | 452.4 | 73.5 | 6.16× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,547.7 | 413.3 | 6.16× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,800.0 | 1,100.0 | 6.18× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,299.2 | 209.0 | 6.22× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 350.0 | 56.2 | 6.23× faster |
| Arguments: var ddof | 512 × 3, float64 | 14,450.0 | 2,320.0 | 6.23× faster |
| Arguments: var correction | 512 × 3, float64 | 14,390.0 | 2,310.0 | 6.23× faster |
| isclose | 1,024 elements | 11,347.5 | 1,817.7 | 6.24× faster |
| unique: return index, return counts, return inverse | 512 elements | 18,110.0 | 2,890.0 | 6.27× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,750.0 | 598.0 | 6.27× faster |
| Broadcast assignment | 4 × 128 × 32 × 2, stepped float64 | 51,422.8 | 8,186.0 | 6.28× faster |
| Arguments: std ddof | 512 × 3, float64 | 14,985.0 | 2,380.0 | 6.30× faster |
| Arguments: std correction | 512 × 3, float64 | 14,930.0 | 2,370.0 | 6.30× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,840.0 | 450.0 | 6.31× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,748.8 | 909.0 | 6.32× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 924.2 | 146.1 | 6.33× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,220.0 | 825.0 | 6.33× faster |
| expand dims | 1,024 elements | 1,192.7 | 188.2 | 6.34× faster |
| zeros like | 1,024 elements | 926.9 | 145.2 | 6.38× faster |
| ones | 3 elements | 547.6 | 85.5 | 6.40× faster |
| searchsorted | 3 elements | 692.5 | 108.0 | 6.41× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,100.0 | 1,100.0 | 6.45× faster |
| Arguments: array split axis | 8 × 3, float64 | 4,125.3 | 638.0 | 6.47× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,203.8 | 185.5 | 6.49× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,213.3 | 1,413.3 | 6.52× faster |
| outer | 3 elements | 1,099.2 | 168.0 | 6.54× faster |
| sort | 64 × 64, bool, strided axis 0 | 26,246.7 | 3,994.2 | 6.57× faster |
| Arguments: unique options | 512 elements | 16,805.0 | 2,555.0 | 6.58× faster |
| ones like | 3 elements | 766.3 | 116.5 | 6.58× faster |
| hstack | 3 elements | 936.7 | 142.4 | 6.58× faster |
| Output reuse: amin | 512 × 3, float64 | 8,996.8 | 1,365.2 | 6.59× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,618.5 | 393.0 | 6.66× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,000.0 | 600.0 | 6.67× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,000.0 | 600.0 | 6.67× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,000.0 | 600.0 | 6.67× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,253.1 | 487.9 | 6.67× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 15,545.0 | 2,330.0 | 6.67× faster |
| expand dims | 3 elements | 1,260.5 | 188.5 | 6.69× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,700.0 | 1,000.0 | 6.70× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,700.0 | 1,000.0 | 6.70× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,700.0 | 1,000.0 | 6.70× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,530.0 | 1,120.0 | 6.72× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,288.5 | 191.5 | 6.73× faster |
| Strided predicates: isposinf | 256 × 128, float64, fully reversed | 13,012.7 | 1,922.1 | 6.77× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,334.4 | 491.4 | 6.79× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,360.0 | 200.0 | 6.80× faster |
| diagflat | 3 elements | 2,397.0 | 351.2 | 6.83× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,652.7 | 242.0 | 6.83× faster |
| argsort | 3 elements, non-monotonic | 981.0 | 143.2 | 6.85× faster |
| linspace | 1,024 elements | 3,312.4 | 483.3 | 6.85× faster |
| linspace: dtype=float64 | 8 samples | 2,830.0 | 410.0 | 6.90× faster |
| dot | 64 values per vector, stepped bool vectors, no shared true value | 491.7 | 71.2 | 6.91× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,800.0 | 550.0 | 6.91× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 29,175.0 | 4,200.0 | 6.95× faster |
| Output reuse: nanmax across rows | 8 × 33, float64 | 1,669.5 | 239.8 | 6.96× faster |
| argmax | 3 elements | 785.0 | 112.5 | 6.98× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,000.0 | 1,000.0 | 7.00× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,260.0 | 180.0 | 7.00× faster |
| Array method: all | 3 elements | 612.8 | 87.3 | 7.02× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 3,020.0 | 430.0 | 7.02× faster |
| isneginf | 3 elements | 818.0 | 116.3 | 7.03× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,401.6 | 341.0 | 7.04× faster |
| linspace: dtype=int64 | 8 samples | 3,240.0 | 460.0 | 7.04× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,664.5 | 236.0 | 7.05× faster |
| argmin | 3 elements | 790.5 | 112.0 | 7.06× faster |
| linspace: dtype=bool | 8 samples | 3,035.0 | 430.0 | 7.06× faster |
| Output reuse: nanmin across rows | 8 × 33, float64 | 1,765.2 | 250.0 | 7.06× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 503.5 | 71.3 | 7.06× faster |
| Arguments: argsort descending | 512 × 3, float64 | 7,860.0 | 1,110.0 | 7.08× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,900.0 | 550.0 | 7.09× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,100.0 | 1,000.0 | 7.10× faster |
| tile | 1,024 elements | 2,260.2 | 318.0 | 7.11× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,720.0 | 380.0 | 7.16× faster |
| sum | 1,024 elements | 1,120.6 | 155.8 | 7.19× faster |
| allclose | 1,024 elements | 11,840.7 | 1,646.2 | 7.19× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,200.0 | 1,000.0 | 7.20× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 3,055.0 | 420.0 | 7.27× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 28,620.0 | 3,920.0 | 7.30× faster |
| round | 3 elements | 666.9 | 90.7 | 7.35× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,700.0 | 500.0 | 7.40× faster |
| cumsum | 3 elements | 1,095.5 | 147.3 | 7.44× faster |
| isposinf | 1,024 elements | 1,518.7 | 204.0 | 7.44× faster |
| interp | 128 × 128, strided float64 queries, 128 samples | 500,240.6 | 66,781.7 | 7.49× faster |
| Truth queries: count nonzero | 3 × 6 × 4, float64, stepped last axis, axis 0 | 1,825.0 | 242.5 | 7.53× faster |
| unique with inverse indices | 512 elements, float64, reversed | 12,800.0 | 1,700.0 | 7.53× faster |
| linspace: retstep=True | 8 samples | 2,620.0 | 345.0 | 7.59× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,800.0 | 500.0 | 7.60× faster |
| unique: return index | 8 elements | 2,815.0 | 370.0 | 7.61× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,205.0 | 3,570.0 | 7.62× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 464.8 | 60.9 | 7.63× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,750.0 | 360.0 | 7.64× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 27,165.0 | 3,550.0 | 7.65× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 467.2 | 60.9 | 7.67× faster |
| Strided predicates: isneginf | 16 × 8, float64, transposed, column-major output | 784.3 | 102.2 | 7.67× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,935.2 | 252.0 | 7.68× faster |
| linspace: endpoint=False | 8 samples | 2,540.0 | 330.0 | 7.70× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 471.1 | 60.9 | 7.74× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 471.9 | 60.9 | 7.75× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,196.5 | 412.5 | 7.75× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,272.8 | 164.2 | 7.75× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 27,890.0 | 3,585.0 | 7.78× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,900.0 | 500.0 | 7.80× faster |
| Output reuse: sum | 8 × 3, float64 | 1,223.3 | 156.5 | 7.82× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 28,055.0 | 3,585.0 | 7.83× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,835.0 | 3,545.0 | 7.85× faster |
| ptp | 3 elements | 1,417.8 | 179.0 | 7.92× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 473.4 | 59.4 | 7.97× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,400.0 | 800.0 | 8.00× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,400.0 | 800.0 | 8.00× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,400.0 | 800.0 | 8.00× faster |
| indices | 2 × 2 | 1,708.7 | 213.3 | 8.01× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 12,850.0 | 1,600.0 | 8.03× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 467.2 | 57.8 | 8.08× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,500.0 | 800.0 | 8.12× faster |
| any | 3 elements | 1,210.3 | 147.8 | 8.19× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 29,090.0 | 3,540.0 | 8.22× faster |
| Output reuse: amax | 8 × 3, float64 | 1,368.5 | 166.0 | 8.24× faster |
| Output reuse: invert | 4 × 512 × 8, reversed bool input and stepped output | 25,019.5 | 3,012.2 | 8.31× faster |
| Arguments: interp period | 8 elements | 5,869.3 | 703.5 | 8.34× faster |
| interp.unordered | 1,024 elements | 45,308.7 | 5,420.2 | 8.36× faster |
| Output reuse: cumsum | 8 × 12, float64, transposed, axis 0 | 1,577.7 | 188.7 | 8.36× faster |
| zeros like | 3 elements | 709.4 | 84.8 | 8.37× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,700.0 | 800.0 | 8.38× faster |
| Output reuse: prod | 8 × 3, float64 | 1,243.0 | 148.2 | 8.39× faster |
| Output reuse: logical xor | 8 × 3, float64 | 824.0 | 97.5 | 8.45× faster |
| Output reuse: logical and | 8 × 3, float64 | 846.0 | 100.0 | 8.46× faster |
| 3D vector squared distance | pre-existing rows | 619.9 | 73.1 | 8.48× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,800.0 | 800.0 | 8.50× faster |
| dot | 64 values per vector, stepped bool vectors, first pair true | 447.2 | 52.3 | 8.55× faster |
| dot | 4,096 values per vector, stepped bool vectors, first pair true | 446.8 | 52.2 | 8.56× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,000.0 | 700.0 | 8.57× faster |
| 2D vector squared distance | pre-existing rows | 626.7 | 73.0 | 8.58× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 13,400.0 | 1,560.0 | 8.59× faster |
| Output reuse: cumprod | 8 × 12, float64, packed, axis 0 | 1,487.5 | 172.5 | 8.62× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 1,428.9 | 165.6 | 8.63× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,374.6 | 158.6 | 8.67× faster |
| interp.periodic | 3 elements | 5,705.5 | 655.2 | 8.71× faster |
| squared distance | 3 elements | 635.9 | 72.7 | 8.75× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,000.0 | 800.0 | 8.75× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,125.0 | 128.5 | 8.75× faster |
| prod | 3 elements | 1,006.0 | 114.0 | 8.82× faster |
| Output reuse: round | 8 × 3, float64 | 668.5 | 75.5 | 8.85× faster |
| 2D vector length (norm) | pre-existing rows | 737.9 | 83.2 | 8.87× faster |
| Truth queries: any | 3 × 6 × 4, float64, stepped last axis, all zeros | 1,252.2 | 141.0 | 8.88× faster |
| 3D vector length (norm) | pre-existing rows | 738.3 | 82.8 | 8.92× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 1,596.9 | 178.1 | 8.97× faster |
| isposinf | 3 elements | 1,051.5 | 117.2 | 8.97× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,325.0 | 370.0 | 8.99× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,355.0 | 150.7 | 8.99× faster |
| Order queries: searchsorted | 4,096 float64 values, 32 × 32 queries, strided | 42,329.4 | 4,703.7 | 9.00× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,300.0 | 700.0 | 9.00× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,340.0 | 260.0 | 9.00× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,364.2 | 151.0 | 9.03× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 1,616.0 | 178.1 | 9.07× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,450.0 | 270.0 | 9.07× faster |
| Output reuse: logical or | 8 × 3, float64 | 839.7 | 92.2 | 9.11× faster |
| cumprod | 3 elements | 998.6 | 109.1 | 9.15× faster |
| Output reuse: amin | 8 × 3, float64 | 1,370.0 | 149.2 | 9.18× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,350.0 | 800.0 | 9.19× faster |
| cross | 1,024 × 3 | 16,855.0 | 1,829.0 | 9.22× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,660.0 | 180.0 | 9.22× faster |
| any | 1,024 elements | 1,386.5 | 149.8 | 9.26× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 10,105.0 | 1,090.0 | 9.27× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 11,035.0 | 1,190.0 | 9.27× faster |
| Output reuse: all | 8 × 3, float64 | 1,269.0 | 136.8 | 9.28× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,050.0 | 650.0 | 9.31× faster |
| Strided predicates: isneginf | 8 × 16, float64, fully reversed | 1,146.8 | 123.2 | 9.31× faster |
| squared length | 16,384 values, stepped bool | 5,107.7 | 548.5 | 9.31× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 10,160.0 | 1,090.0 | 9.32× faster |
| Arguments: index memoryview | 512 × 3, float64 | 9,170.0 | 980.0 | 9.36× faster |
| mean | 1,024 elements | 2,008.5 | 214.5 | 9.36× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,729.8 | 183.5 | 9.43× faster |
| Output reuse: any | 8 × 3, float64 | 1,329.8 | 140.5 | 9.46× faster |
| 3D vector distance | pre-existing rows | 1,030.7 | 106.8 | 9.65× faster |
| clip | 3 elements | 1,317.8 | 136.5 | 9.65× faster |
| 2D vector distance | pre-existing rows | 1,039.5 | 107.3 | 9.69× faster |
| std | 1,024 elements | 6,687.7 | 689.5 | 9.70× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,607.7 | 165.3 | 9.73× faster |
| linalg.norm | 3 elements | 764.5 | 78.4 | 9.75× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,365.5 | 140.0 | 9.75× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 6,850.0 | 700.0 | 9.79× faster |
| roll | 1,024 elements | 4,626.3 | 471.0 | 9.82× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,727.3 | 175.8 | 9.83× faster |
| Strided predicates: isposinf | 16 × 8, float64, transposed, column-major output | 1,066.8 | 108.5 | 9.83× faster |
| var | 1,024 elements | 6,541.0 | 665.0 | 9.84× faster |
| Order queries: argmin | 8 × 16 float64, reversed | 1,148.3 | 115.3 | 9.96× faster |
| amax | 3 elements | 954.2 | 95.4 | 10.00× faster |
| sum | 3 elements | 932.6 | 92.0 | 10.14× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,896.3 | 186.0 | 10.20× faster |
| 2D roll | 8 × 12, shifts (1, -1) | 5,847.0 | 566.0 | 10.33× faster |
| Output reuse: take | 8 × 3, float64 | 1,061.5 | 102.7 | 10.34× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 20,897.5 | 2,015.0 | 10.37× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,300.0 | 600.0 | 10.50× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,630.3 | 154.2 | 10.57× faster |
| amin | 3 elements | 959.3 | 90.4 | 10.61× faster |
| distance | 3 elements | 1,080.7 | 101.7 | 10.63× faster |
| unique with inverse indices | 8 elements, int64, reversed | 6,400.0 | 600.0 | 10.67× faster |
| Truth queries: argwhere | 3 × 6 × 4, float64, reversed batches, stepped last axis | 2,622.7 | 243.8 | 10.76× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 6,500.0 | 600.0 | 10.83× faster |
| Output reuse: isneginf | 8 × 3, float64 | 754.0 | 69.5 | 10.85× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,023.8 | 183.2 | 11.05× faster |
| Output reuse: cumsum | 8 × 12, float64, reversed, flattened | 1,859.2 | 168.0 | 11.07× faster |
| Strided predicates: isposinf | 8 × 16, float64, fully reversed | 1,376.0 | 123.5 | 11.14× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,044.1 | 182.8 | 11.18× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 8,455.0 | 755.0 | 11.20× faster |
| sort | 1,024 elements, non-monotonic, repeated | 19,817.0 | 1,741.7 | 11.38× faster |
| Truth queries: count nonzero | 8 × 12, float64, packed, axis 0 | 1,661.7 | 144.0 | 11.54× faster |
| random.randint | 3 elements | 2,928.7 | 253.7 | 11.54× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,273.1 | 195.7 | 11.62× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,147.8 | 98.5 | 11.65× faster |
| Output reuse: any | 512 × 3, float64 | 5,078.7 | 435.8 | 11.65× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 2,105.0 | 180.0 | 11.69× faster |
| fabs | 1,024 elements | 2,183.0 | 186.5 | 11.71× faster |
| unique with inverse indices | 8 elements, float64, reversed | 7,100.0 | 600.0 | 11.83× faster |
| linspace: array endpoints, axis=1 | 512 samples | 12,260.0 | 1,030.0 | 11.90× faster |
| Strided predicates: contains | 4 × 8 × 4, float64, absent value, reversed batches, stepped last axis | 1,386.8 | 116.5 | 11.90× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 7,200.0 | 600.0 | 12.00× faster |
| mean | 3 elements | 1,720.2 | 142.3 | 12.09× faster |
| all | 3 elements | 1,129.1 | 93.3 | 12.10× faster |
| unique: multidimensional rows | 128 × 8 × 4, strided int64, all options | 115,500.4 | 9,284.3 | 12.44× faster |
| nansum | 1,024 elements, finite/NaN | 4,451.8 | 355.7 | 12.52× faster |
| Output reuse: cumsum | 512 × 32, float64, transposed, axis 0 | 96,419.3 | 7,689.0 | 12.54× faster |
| Output reuse: all | 512 × 3, float64 | 5,229.0 | 414.7 | 12.61× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,202.7 | 171.9 | 12.81× faster |
| linalg.det | 3 × 3 | 1,484.1 | 115.3 | 12.87× faster |
| determinant | 3 × 3 | 1,488.7 | 115.6 | 12.88× faster |
| Output reuse: clip | 8 × 3, float64 | 1,327.0 | 103.0 | 12.88× faster |
| 2D tile | 2 × 3, reps (2, 2) | 2,167.0 | 164.0 | 13.21× faster |
| normalize | 3 elements | 1,186.0 | 89.7 | 13.22× faster |
| Strided predicates: isfinite | 4 × 32 × 32, int64, reversed batches, stepped last axis | 1,982.9 | 148.3 | 13.37× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,785.2 | 133.5 | 13.37× faster |
| linspace | 3 elements | 2,421.5 | 180.8 | 13.39× faster |
| Output reuse: isposinf | 8 × 3, float64 | 955.2 | 70.5 | 13.55× faster |
| 2D vector normalization | pre-existing rows | 1,175.7 | 85.4 | 13.77× faster |
| argwhere | 3 elements | 1,549.3 | 112.2 | 13.81× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,261.7 | 163.3 | 13.85× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 30,500.0 | 2,180.0 | 13.99× faster |
| tile | 3 elements | 1,954.5 | 139.0 | 14.06× faster |
| Output reuse: mean | 8 × 3, float64 | 2,359.7 | 166.8 | 14.15× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 30,555.0 | 2,150.0 | 14.21× faster |
| sum | 128 values, packed bool | 1,315.5 | 91.7 | 14.35× faster |
| roll | 3 elements | 4,257.0 | 294.0 | 14.48× faster |
| 3D vector normalization | pre-existing rows | 1,251.0 | 86.1 | 14.53× faster |
| Output reuse: cumprod | 512 × 32, float64, packed, axis 0 | 57,262.0 | 3,933.7 | 14.56× faster |
| random.seed | seed value | 1,465.7 | 100.5 | 14.58× faster |
| Output reuse: var | 8 × 3, float64 | 5,409.7 | 370.0 | 14.62× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 32,150.0 | 2,190.0 | 14.68× faster |
| linspace: array endpoints, axis=1 | 8 samples | 7,840.0 | 530.0 | 14.79× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 31,320.0 | 2,060.0 | 15.20× faster |
| Output reuse: std | 8 × 3, float64 | 5,686.0 | 373.3 | 15.23× faster |
| nanmax | 3 elements, finite/NaN | 1,778.0 | 115.5 | 15.39× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,565.8 | 487.2 | 15.53× faster |
| nanmin | 3 elements, finite/NaN | 1,757.7 | 113.0 | 15.55× faster |
| unique: return counts | 8 elements | 5,145.0 | 330.0 | 15.59× faster |
| Array protocol: contains | 3 int64 elements | 1,087.7 | 68.0 | 16.00× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,149.7 | 193.0 | 16.32× faster |
| unique: return index, return counts, return inverse | 8 elements | 9,140.0 | 560.0 | 16.32× faster |
| Output reuse: logical or | 512 × 3, float64 | 1,749.5 | 105.3 | 16.61× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 28,915.0 | 1,740.0 | 16.62× faster |
| Output reuse: sin | 4 × 512 × 8, stepped int64 input and float64 output | 223,454.2 | 13,200.7 | 16.93× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,324.0 | 309.8 | 17.19× faster |
| mean method: out | 512 × 4 × 3, float64 | 28,245.1 | 1,640.0 | 17.22× faster |
| mean function: out | 512 × 4 × 3, float64 | 29,590.0 | 1,705.0 | 17.35× faster |
| Output reuse: nansum along axis 1 | 8 × 33, float64, finite/NaN | 2,882.2 | 165.3 | 17.44× faster |
| Arguments: var correction | 8 × 3, float64 | 5,256.5 | 301.0 | 17.46× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 28,625.0 | 1,630.0 | 17.56× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,771.0 | 156.5 | 17.71× faster |
| Arguments: unique equal nan | 8 elements | 5,338.7 | 295.0 | 18.10× faster |
| sum method: out | 512 × 4 × 3, float64 | 27,145.0 | 1,470.0 | 18.47× faster |
| Arguments: unique options | 8 elements | 8,799.3 | 473.5 | 18.58× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 27,335.0 | 1,460.0 | 18.72× faster |
| sum function: out | 512 × 4 × 3, float64 | 28,015.1 | 1,440.0 | 19.45× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 28,090.0 | 1,440.0 | 19.51× faster |
| unique | 1,024 elements | 8,307.5 | 418.7 | 19.84× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,825.0 | 287.5 | 20.26× faster |
| Arguments: std correction | 8 × 3, float64 | 5,607.3 | 275.3 | 20.37× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,615.0 | 274.0 | 20.49× faster |
| Typed indices: take | 32 indices, reversed float64 vector, Boolean indices | 3,750.7 | 182.2 | 20.59× faster |
| Output reuse: ptp | 512 × 3, float64 | 16,351.3 | 791.3 | 20.66× faster |
| nansum | 3 elements, finite/NaN | 2,441.7 | 117.0 | 20.87× faster |
| allclose | 16 × 16, strided float64, broadcast column | 12,336.5 | 590.7 | 20.88× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,574.3 | 264.7 | 21.06× faster |
| unique: return counts | 512 elements | 7,285.0 | 330.0 | 22.08× faster |
| Typed indices: take | 32 indices, reversed float64 vector, stepped int64 indices | 3,767.7 | 170.3 | 22.12× faster |
| isclose | 16 × 16, strided float64, broadcast column | 11,328.0 | 461.2 | 24.56× faster |
| isclose | 16 × 16, strided int64, broadcast column | 11,545.5 | 454.5 | 25.40× faster |
| Typed indices: take | 1,024 indices, 65,536-element reversed float64 vector | 22,792.2 | 877.5 | 25.97× faster |
| unique | 3 elements | 5,300.0 | 176.1 | 30.10× faster |
| sum | 16,384 values, packed bool | 7,958.7 | 258.5 | 30.79× faster |
| unique: axis=0, return counts | 512 × 2 | 144,390.1 | 4,480.0 | 32.23× faster |
| std | 3 elements | 5,384.7 | 162.2 | 33.20× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 147,680.1 | 4,430.0 | 33.34× faster |
| isclose | 3 elements | 8,460.2 | 246.7 | 34.29× faster |
| unique: axis=0, return index | 8 × 2 | 16,955.0 | 480.0 | 35.32× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 195,800.0 | 5,540.0 | 35.34× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 23,055.1 | 650.0 | 35.47× faster |
| unique: axis=0, return index | 512 × 2 | 145,020.1 | 3,820.0 | 37.96× faster |
| unique: axis=0, return counts | 8 × 2 | 19,185.0 | 490.0 | 39.15× faster |
| unique: multidimensional rows | 8 × 8 × 4, strided int64, all options | 71,554.8 | 1,826.0 | 39.19× faster |
| var | 3 elements | 4,819.5 | 122.0 | 39.50× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 21,288.5 | 513.7 | 41.44× faster |
| allclose | 3 elements | 9,856.0 | 154.3 | 63.88× faster |
| cross | 3 elements | 11,036.0 | 89.6 | 123.17× faster |
| Array protocol: repr | 3 int64 elements | 13,550.5 | 109.1 | 124.20× faster |
| 3D vector cross product | pre-existing rows | 11,650.0 | 93.2 | 125.00× faster |
| Typed indices: take | 32 indices, 65,536-element reversed float64 vector | 22,274.0 | 161.2 | 138.18× faster |
| coplanar | 4 points | 14,262.2 | 56.2 | 253.78× faster |
| coplanar | 1,024 points | 740,639.1 | 1,048.5 | 706.38× faster |
| get vector math | Python setting | — | 55.0 | — |
| set vector math | Python setting | — | 56.4 | — |
| vector math | Python setting | — | 963.2 | — |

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
