# nvarray full benchmark (aarch64, linux)

**Run started** 2026-12-18 09:25 MST on **fluffy**

Transcendental math: **scalar default**

**4585 benchmark measurements** · **2291 NumPy comparisons**

nvarray faster than NumPy: **2284/2291**
Output reuse at or above 2.0× NumPy: **223/272**
Median nvarray vs NumPy: **3.17× faster** · Average nvarray vs NumPy: **4.81× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Column-major output rows time allocation. Output reuse rows supply a preallocated `out` and time the whole public call, including any intermediate allocations.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.
**Below 2.0×** marks an output reuse row below its speed target.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| asarray **NumPy wins** | 3 elements | 67.2 | 69.0 | 1.03× slower |
| asarray **NumPy wins** | 1,024 elements | 68.0 | 69.5 | 1.02× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 68.3 | 69.5 | 1.02× slower |
| cos **NumPy wins** | 1,024 elements | 4,282.2 | 4,347.4 | 1.02× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 68.3 | 69.2 | 1.01× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 53.3 | 53.4 | 1.00× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 53.4 | 53.5 | 1.00× slower |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 13,350.0 | 13,200.0 | 1.01× faster |
| Output reuse: arccos **Below 2.0×** | 512 × 3, float64 | 6,807.3 | 6,695.0 | 1.02× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 10,900.0 | 1.02× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 10,000.0 | 9,800.0 | 1.02× faster |
| arcsinh | 1,024 elements | 6,882.3 | 6,733.8 | 1.02× faster |
| log10 | 1,024 elements | 5,259.0 | 5,143.5 | 1.02× faster |
| Output reuse: log10 **Below 2.0×** | 512 × 3, float64 | 7,985.0 | 7,803.8 | 1.02× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,200.0 | 11,900.0 | 1.03× faster |
| arctan2 | 1,024 elements | 8,460.6 | 8,243.8 | 1.03× faster |
| sinh | 1,024 elements | 6,453.7 | 6,287.2 | 1.03× faster |
| Output reuse: log1p **Below 2.0×** | 512 × 3, float64 | 7,751.3 | 7,539.8 | 1.03× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 14,300.0 | 13,900.0 | 1.03× faster |
| Output reuse: arctan2 **Below 2.0×** | 512 × 3, float64 | 11,098.3 | 10,774.0 | 1.03× faster |
| Output reuse: arcsin **Below 2.0×** | 512 × 3, float64 | 6,520.5 | 6,324.7 | 1.03× faster |
| Output reuse: cos **Below 2.0×** | 512 × 3, float64 | 5,785.0 | 5,599.8 | 1.03× faster |
| Output reuse: arctan **Below 2.0×** | 512 × 3, float64 | 4,944.0 | 4,783.0 | 1.03× faster |
| Output reuse: sinh **Below 2.0×** | 512 × 3, float64 | 10,083.3 | 9,751.2 | 1.03× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 11,700.0 | 11,300.0 | 1.04× faster |
| Arguments: array copy | 512 × 3, float64 | 140.0 | 135.0 | 1.04× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 12,400.0 | 11,950.0 | 1.04× faster |
| sin out | 512 elements | 2,250.0 | 2,165.0 | 1.04× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 84,315.2 | 81,111.5 | 1.04× faster |
| expm1 | 1,024 elements | 3,856.8 | 3,708.5 | 1.04× faster |
| Output reuse: arcsinh **Below 2.0×** | 512 × 3, float64 | 10,805.8 | 10,376.5 | 1.04× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 73,670.3 | 70,716.5 | 1.04× faster |
| log1p | 1,024 elements | 5,012.0 | 4,811.0 | 1.04× faster |
| arcsin | 1,024 elements | 4,122.5 | 3,951.3 | 1.04× faster |
| arctan | 1,024 elements | 3,427.5 | 3,284.3 | 1.04× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 11,400.0 | 10,900.0 | 1.05× faster |
| Output reuse: tan **Below 2.0×** | 512 × 3, float64 | 6,115.2 | 5,825.7 | 1.05× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 10,300.0 | 9,800.0 | 1.05× faster |
| arccos | 1,024 elements | 4,336.4 | 4,123.6 | 1.05× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 11,700.0 | 11,100.0 | 1.05× faster |
| Output reuse: expm1 **Below 2.0×** | 512 × 3, float64 | 5,987.3 | 5,678.3 | 1.05× faster |
| Array method: tobytes | 1,024 elements | 224.1 | 212.5 | 1.05× faster |
| tan | 1,024 elements | 4,550.9 | 4,309.6 | 1.06× faster |
| Array method: tolist | 3 elements | 133.6 | 126.4 | 1.06× faster |
| Output reuse: sin **Below 2.0×** | 512 × 3, float64 | 6,171.5 | 5,836.5 | 1.06× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 900.0 | 850.0 | 1.06× faster |
| Array method: tolist | 1,024 elements | 16,482.0 | 15,565.0 | 1.06× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 12,000.0 | 11,300.0 | 1.06× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,100.0 | 11,300.0 | 1.07× faster |
| sin | 1,024 elements | 4,098.7 | 3,806.3 | 1.08× faster |
| Arguments: asarray copy | 512 × 3, float64 | 140.0 | 130.0 | 1.08× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 70,289.8 | 63,579.0 | 1.11× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 900.0 | 1.11× faster |
| Array method: tobytes | 3 elements | 99.4 | 88.6 | 1.12× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 900.0 | 800.0 | 1.12× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 900.0 | 800.0 | 1.12× faster |
| Array method: tolist.rows | 3 × 3 float64 | 226.5 | 200.3 | 1.13× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 850.0 | 750.0 | 1.13× faster |
| pow | 1,024 elements | 6,859.9 | 6,023.5 | 1.14× faster |
| power | 1,024 elements | 6,857.8 | 6,009.8 | 1.14× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 800.0 | 700.0 | 1.14× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 58,601.5 | 51,181.8 | 1.14× faster |
| Array method: reshape | 1,024 elements | 185.2 | 160.8 | 1.15× faster |
| Array method: transpose | 3 elements | 191.8 | 166.2 | 1.15× faster |
| Array method: transpose | 1,024 elements | 186.5 | 161.0 | 1.16× faster |
| Arguments: array copy | 8 × 3, float64 | 118.0 | 99.8 | 1.18× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,232.9 | 1,040.6 | 1.18× faster |
| Arguments: asarray copy | 8 × 3, float64 | 117.5 | 99.0 | 1.19× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 139.3 | 117.0 | 1.19× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 10,500.0 | 8,800.0 | 1.19× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 900.0 | 750.0 | 1.20× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 1,000.0 | 1.20× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 1,000.0 | 1.20× faster |
| Output reuse: power **Below 2.0×** | 512 × 3, float64 | 10,568.2 | 8,802.7 | 1.20× faster |
| Output reuse: log2 **Below 2.0×** | 512 × 3, float64 | 5,550.2 | 4,599.0 | 1.21× faster |
| Array method: ravel | 1,024 elements | 117.7 | 97.3 | 1.21× faster |
| Array method: ravel | 3 elements | 118.3 | 96.7 | 1.22× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 800.0 | 650.0 | 1.23× faster |
| log2 | 1,024 elements | 3,678.8 | 2,987.7 | 1.23× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 10,500.0 | 8,500.0 | 1.24× faster |
| Output reuse: log **Below 2.0×** | 512 × 3, float64 | 5,552.0 | 4,469.5 | 1.24× faster |
| Array protocol: reversed | 3 int64 elements | 298.0 | 238.5 | 1.25× faster |
| log | 1,024 elements | 3,665.0 | 2,911.5 | 1.26× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,400.0 | 1,100.0 | 1.27× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,400.0 | 1,100.0 | 1.27× faster |
| Output reuse: arcsinh **Below 2.0×** | 8 × 3, float64 | 374.0 | 291.5 | 1.28× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 899.9 | 700.0 | 1.29× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| Arguments: astype copy | 512 × 3, float64 | 170.0 | 130.0 | 1.31× faster |
| Output reuse: sin **Below 2.0×** | 4 × 4 × 8, stepped int64 input and float64 output | 1,152.5 | 880.8 | 1.31× faster |
| zeros | 1,024 elements | 229.8 | 174.9 | 1.31× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,399.8 | 1,061.9 | 1.32× faster |
| true divide | 1,024 elements | 509.7 | 384.9 | 1.32× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 9,800.0 | 7,400.0 | 1.32× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,200.0 | 900.0 | 1.33× faster |
| Output reuse: sinh **Below 2.0×** | 8 × 3, float64 | 355.0 | 265.0 | 1.34× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 10,000.0 | 7,400.0 | 1.35× faster |
| Arguments: astype copy | 8 × 3, float64 | 135.5 | 100.0 | 1.35× faster |
| Output reuse: sqrt **Below 2.0×** | 512 × 3, float64 | 773.5 | 567.2 | 1.36× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,100.0 | 800.0 | 1.38× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 800.0 | 1.38× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,100.0 | 800.0 | 1.38× faster |
| Output reuse: exp **Below 2.0×** | 512 × 3, float64 | 4,607.0 | 3,344.5 | 1.38× faster |
| Array method: reshape | 3 elements | 192.3 | 139.3 | 1.38× faster |
| Output reuse: log10 **Below 2.0×** | 8 × 3, float64 | 350.7 | 249.8 | 1.40× faster |
| exp | 1,024 elements | 3,227.2 | 2,294.0 | 1.41× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,200.0 | 850.0 | 1.41× faster |
| Output reuse: log1p **Below 2.0×** | 8 × 3, float64 | 319.0 | 225.7 | 1.41× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,000.0 | 700.0 | 1.43× faster |
| empty | 1,024 elements | 159.1 | 110.0 | 1.45× faster |
| Output reuse: expm1 **Below 2.0×** | 8 × 3, float64 | 291.8 | 201.5 | 1.45× faster |
| Output reuse: arcsin **Below 2.0×** | 8 × 3, float64 | 305.7 | 209.0 | 1.46× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 750.0 | 1.47× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,100.0 | 750.0 | 1.47× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,200.0 | 800.0 | 1.50× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| in-place power | 3 elements | 600.0 | 400.0 | 1.50× faster |
| float64 | scalar 1,024 | 123.0 | 82.0 | 1.50× faster |
| nvarray | 1,024 elements | 219.3 | 146.1 | 1.50× faster |
| nvarray | 3 elements | 149.4 | 98.1 | 1.52× faster |
| Output reuse: arctan **Below 2.0×** | 8 × 3, float64 | 282.0 | 182.0 | 1.55× faster |
| float64 | scalar 3 | 129.8 | 83.0 | 1.56× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| empty | 3 elements | 137.9 | 85.6 | 1.61× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 11,600.0 | 7,200.0 | 1.61× faster |
| Output reuse: arccos **Below 2.0×** | 8 × 3, float64 | 322.7 | 200.2 | 1.61× faster |
| Output reuse: log2 **Below 2.0×** | 8 × 3, float64 | 295.5 | 182.7 | 1.62× faster |
| iterable | 1,024 elements | 114.0 | 69.8 | 1.63× faster |
| sqrt out | 512 elements | 490.0 | 300.0 | 1.63× faster |
| Output reuse: tan **Below 2.0×** | 8 × 3, float64 | 308.2 | 188.0 | 1.64× faster |
| sqrt | 1,024 elements | 675.9 | 412.1 | 1.64× faster |
| iterable | 3 elements | 113.5 | 68.8 | 1.65× faster |
| arcsinh | 3 elements | 257.5 | 154.7 | 1.66× faster |
| Output reuse: log **Below 2.0×** | 8 × 3, float64 | 294.0 | 176.5 | 1.67× faster |
| zeros | 3 elements | 150.3 | 90.2 | 1.67× faster |
| sinh | 3 elements | 253.5 | 152.0 | 1.67× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,391.0 | 5,607.8 | 1.67× faster |
| arctan | 3 elements | 239.8 | 142.3 | 1.69× faster |
| expm1 | 3 elements | 244.0 | 144.5 | 1.69× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,035.5 | 5,343.7 | 1.69× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,100.0 | 650.0 | 1.69× faster |
| log1p | 3 elements | 244.8 | 144.5 | 1.69× faster |
| Output reuse: cos **Below 2.0×** | 8 × 3, float64 | 305.2 | 179.8 | 1.70× faster |
| log10 | 3 elements | 246.7 | 145.2 | 1.70× faster |
| Output reuse: sin **Below 2.0×** | 8 × 3, float64 | 312.5 | 183.7 | 1.70× faster |
| arcsin | 3 elements | 246.0 | 144.5 | 1.70× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 9,094.9 | 5,338.7 | 1.70× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 12,200.0 | 7,100.0 | 1.72× faster |
| log2 | 3 elements | 241.5 | 139.5 | 1.73× faster |
| sin out | 8 elements | 330.0 | 190.0 | 1.74× faster |
| Array method: copy | 3 elements | 176.7 | 101.6 | 1.74× faster |
| exp | 3 elements | 242.2 | 139.2 | 1.74× faster |
| log | 3 elements | 243.0 | 139.5 | 1.74× faster |
| Output reuse: exp **Below 2.0×** | 8 × 3, float64 | 284.2 | 162.7 | 1.75× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,214.4 | 5,259.4 | 1.75× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 8,909.0 | 5,083.2 | 1.75× faster |
| Column-major output: divide | 16 × 8, float64, transposed | 344.5 | 195.8 | 1.76× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 9,397.6 | 5,320.7 | 1.77× faster |
| Output reuse: sqrt **Below 2.0×** | 16 × 8, float64, column-major input and output | 343.7 | 193.8 | 1.77× faster |
| Array method: copy | 1,024 elements | 341.3 | 191.9 | 1.78× faster |
| Array method: flatten | 3 elements | 184.3 | 103.4 | 1.78× faster |
| arctan2 | 3 elements | 285.2 | 159.4 | 1.79× faster |
| Output reuse: square **Below 2.0×** | 16 × 8, float64, column-major input and output | 333.2 | 185.7 | 1.79× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 500.0 | 1.80× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 1,779.7 | 987.9 | 1.80× faster |
| Column-major output: less | 16 × 8, float64, transposed | 358.5 | 199.0 | 1.80× faster |
| Column-major output: sqrt | 16 × 8, float64, transposed | 353.5 | 196.0 | 1.80× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,000.0 | 550.0 | 1.82× faster |
| Array method: flatten | 1,024 elements | 349.9 | 191.6 | 1.83× faster |
| Column-major output: equal | 16 × 8, float64, transposed | 344.0 | 187.0 | 1.84× faster |
| Column-major output: greater equal | 16 × 8, float64, transposed | 342.2 | 186.0 | 1.84× faster |
| Column-major output: bitwise and | 16 × 8, int64, transposed | 370.5 | 200.7 | 1.85× faster |
| Column-major output: less equal | 16 × 8, float64, transposed | 345.8 | 186.7 | 1.85× faster |
| Column-major output: greater | 16 × 8, float64, transposed | 345.5 | 186.5 | 1.85× faster |
| Column-major output: bitwise or | 16 × 8, int64, transposed | 374.0 | 201.8 | 1.85× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,050.0 | 565.6 | 1.86× faster |
| Column-major output: not equal | 16 × 8, float64, transposed | 348.3 | 187.5 | 1.86× faster |
| concatenate | 1,024 elements | 746.0 | 401.2 | 1.86× faster |
| Column-major output: add | 16 × 8, float64, transposed | 354.0 | 190.2 | 1.86× faster |
| tan | 3 elements | 249.9 | 134.1 | 1.86× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 410.0 | 220.0 | 1.86× faster |
| Column-major output: bitwise xor | 16 × 8, int64, transposed | 355.5 | 190.5 | 1.87× faster |
| frombuffer.writable | 3 elements | 191.5 | 102.5 | 1.87× faster |
| frombuffer.writable | 1,024 elements | 191.5 | 102.5 | 1.87× faster |
| Column-major output: multiply | 16 × 8, float64, transposed | 370.0 | 198.0 | 1.87× faster |
| Output reuse: absolute **Below 2.0×** | 16 × 8, float64, column-major input and output | 313.5 | 167.7 | 1.87× faster |
| sin | 3 elements | 239.7 | 127.9 | 1.87× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,500.0 | 800.0 | 1.88× faster |
| Column-major output: absolute | 16 × 8, float64, transposed | 323.2 | 172.3 | 1.88× faster |
| Column-major output: subtract | 16 × 8, float64, transposed | 369.8 | 196.3 | 1.88× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,700.0 | 900.0 | 1.89× faster |
| Column-major output: add | 16 × 8, int64, transposed | 376.5 | 199.0 | 1.89× faster |
| Output reuse: arctan2 **Below 2.0×** | 8 × 3, float64 | 501.5 | 265.0 | 1.89× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,717.2 | 906.3 | 1.89× faster |
| Column-major output: floor | 16 × 8, float64, transposed | 337.3 | 178.0 | 1.89× faster |
| Column-major output: negative | 16 × 8, float64, transposed | 330.0 | 173.5 | 1.90× faster |
| Column-major output: square | 16 × 8, float64, transposed | 341.5 | 179.5 | 1.90× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 9,322.2 | 4,888.7 | 1.91× faster |
| Column-major output: invert | 16 × 8, int64, transposed | 346.3 | 181.5 | 1.91× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,819.5 | 1,475.6 | 1.91× faster |
| Output reuse: bitwise and **Below 2.0×** | 16 × 8, int64, column-major input and output | 347.3 | 181.7 | 1.91× faster |
| arccos | 3 elements | 238.7 | 124.6 | 1.92× faster |
| degrees | 3 elements | 233.1 | 121.6 | 1.92× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 9,271.5 | 4,833.2 | 1.92× faster |
| Output reuse: divide **Below 2.0×** | 16 × 8, float64, column-major input and output | 354.5 | 184.7 | 1.92× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 993.4 | 517.2 | 1.92× faster |
| Output reuse: bitwise xor **Below 2.0×** | 16 × 8, int64, column-major input and output | 356.7 | 185.5 | 1.92× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 15,000.0 | 7,800.0 | 1.92× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,417.9 | 4,885.5 | 1.93× faster |
| Output reuse: bitwise or **Below 2.0×** | 16 × 8, int64, column-major input and output | 350.0 | 181.5 | 1.93× faster |
| cos | 3 elements | 237.1 | 122.9 | 1.93× faster |
| sqrt out | 8 elements | 290.0 | 150.0 | 1.93× faster |
| Output reuse: negative **Below 2.0×** | 16 × 8, float64, column-major input and output | 338.7 | 175.0 | 1.94× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 1,600.0 | 1.94× faster |
| fmax | 1,024 elements | 487.5 | 251.5 | 1.94× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,466.4 | 4,882.0 | 1.94× faster |
| radians | 3 elements | 245.1 | 126.4 | 1.94× faster |
| where(condition): 1d | 8 elements | 330.0 | 170.0 | 1.94× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 14,800.0 | 7,600.0 | 1.95× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 1,749.6 | 898.4 | 1.95× faster |
| deg2rad | 3 elements | 244.2 | 125.3 | 1.95× faster |
| integer multiply | 1,024 elements, int64 | 664.3 | 340.6 | 1.95× faster |
| Output reuse: trunc **Below 2.0×** | 512 × 3, float64 | 394.7 | 202.3 | 1.95× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, Boolean indices | 4,844.0 | 2,478.0 | 1.95× faster |
| Output reuse: floor **Below 2.0×** | 16 × 8, float64, column-major input and output | 342.5 | 175.0 | 1.96× faster |
| Output reuse: add **Below 2.0×** | 16 × 8, int64, column-major input and output | 351.5 | 179.5 | 1.96× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 699.2 | 357.0 | 1.96× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 694.1 | 353.9 | 1.96× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 1,725.0 | 878.9 | 1.96× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 357.7 | 181.5 | 1.97× faster |
| fmin | 1,024 elements | 474.7 | 240.3 | 1.98× faster |
| concatenate | 3 elements | 413.0 | 209.0 | 1.98× faster |
| Column-major output: logical or | 16 × 8, float64, transposed | 415.7 | 210.3 | 1.98× faster |
| Array method: astype | 3 elements | 234.1 | 118.4 | 1.98× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 679.7 | 343.7 | 1.98× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 707.4 | 357.0 | 1.98× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 720.3 | 363.3 | 1.98× faster |
| Arguments: empty like shape | 8 × 3, float64 | 315.5 | 159.0 | 1.98× faster |
| Output reuse: divmod **Below 2.0×** | 8 × 3, float64 | 706.8 | 356.0 | 1.99× faster |
| Output reuse: add **Below 2.0×** | 16 × 8, float64, column-major input and output | 356.8 | 179.7 | 1.99× faster |
| sum | 4 × 32 × 8 × 8, bool, strided axes (0, 2) | 16,383.0 | 8,250.8 | 1.99× faster |
| rad2deg | 3 elements | 245.9 | 123.7 | 1.99× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 375.5 | 188.7 | 1.99× faster |
| integer subtract | 1,024 elements, int64 | 521.7 | 261.7 | 1.99× faster |
| Output reuse: power **Below 2.0×** | 8 × 3, float64 | 523.3 | 262.5 | 1.99× faster |
| Column-major output: logical not | 16 × 8, float64, transposed | 388.5 | 194.8 | 1.99× faster |
| squeeze | 1 × 16 × 64 | 246.5 | 123.5 | 2.00× faster |
| Output reuse: subtract **Below 2.0×** | 16 × 8, float64, column-major input and output | 350.5 | 175.5 | 2.00× faster |
| Output reuse: invert **Below 2.0×** | 16 × 8, int64, column-major input and output | 350.8 | 175.5 | 2.00× faster |
| 2D repeat, axis 0 | 48 × 64, count 2 | 1,640.5 | 820.5 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,600.0 | 800.0 | 2.00× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,600.0 | 1,300.0 | 2.00× faster |
| in-place mod | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place power | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| Arguments: empty like shape | 512 × 3, float64 | 390.0 | 195.0 | 2.00× faster |
| multiply | 1,024 elements | 478.8 | 238.6 | 2.01× faster |
| Output reuse: floor | 512 × 3, float64 | 392.3 | 195.3 | 2.01× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 885.0 | 440.0 | 2.01× faster |
| Overlapping slice assignment | 8 × 31, stepped int64 | 420.5 | 209.0 | 2.01× faster |
| Output reuse: square | 512 × 3, float64 | 415.2 | 205.5 | 2.02× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 723.4 | 357.8 | 2.02× faster |
| Output reuse: logical not | 16 × 8, float64, column-major input and output | 361.8 | 178.7 | 2.02× faster |
| Output reuse: multiply | 16 × 8, float64, column-major input and output | 352.2 | 173.8 | 2.03× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 5,954.3 | 2,932.0 | 2.03× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 761.7 | 375.0 | 2.03× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,713.3 | 843.0 | 2.03× faster |
| Column-major output: logical and | 16 × 8, float64, transposed | 421.0 | 206.5 | 2.04× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 687.9 | 337.1 | 2.04× faster |
| where(condition): 2d | 8 × 2 | 500.0 | 245.0 | 2.04× faster |
| column stack | 1,024 elements | 1,728.5 | 846.5 | 2.04× faster |
| divide | 1,024 elements | 520.7 | 254.7 | 2.04× faster |
| Arguments: transpose axes | 512 × 3, float64 | 450.0 | 220.0 | 2.05× faster |
| Strided predicates: isnan | 4 × 32 × 32, float64, reversed batches, stepped last axis | 2,228.3 | 1,089.2 | 2.05× faster |
| Output reuse: absolute | 128 × 256, float64, column-major input and output | 5,963.0 | 2,913.8 | 2.05× faster |
| integer floor divide | 3 elements, int64 | 258.7 | 126.3 | 2.05× faster |
| isscalar | 3 elements | 538.8 | 263.0 | 2.05× faster |
| integer remainder | 3 elements, int64 | 265.1 | 129.4 | 2.05× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 897.5 | 438.0 | 2.05× faster |
| integer minimum | 1,024 elements, int64 | 475.0 | 231.8 | 2.05× faster |
| signbit | 3 elements | 236.0 | 115.0 | 2.05× faster |
| empty like | 3 elements | 210.8 | 102.5 | 2.06× faster |
| Output reuse: greater | 16 × 8, float64, column-major input and output | 368.8 | 179.2 | 2.06× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 680.0 | 330.0 | 2.06× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 20,100.0 | 9,750.0 | 2.06× faster |
| Output reuse: abs | 512 × 3, float64 | 415.5 | 201.5 | 2.06× faster |
| Output reuse: ceil | 512 × 3, float64 | 395.2 | 191.5 | 2.06× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,200.0 | 1,549.5 | 2.07× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 1,500.0 | 2.07× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 1,500.0 | 2.07× faster |
| Output reuse: divide | 512 × 3, float64 | 666.5 | 322.5 | 2.07× faster |
| square | 3 elements | 238.7 | 115.5 | 2.07× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 808.2 | 390.6 | 2.07× faster |
| Output reuse: equal | 16 × 8, float64, column-major input and output | 371.0 | 179.3 | 2.07× faster |
| Strided predicates: signbit | 4 × 32 × 32, int64, reversed batches, stepped last axis | 2,316.9 | 1,119.3 | 2.07× faster |
| isnan | 1,024 elements | 394.8 | 190.5 | 2.07× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 776.6 | 374.6 | 2.07× faster |
| Output reuse: isfinite | 512 × 3, float64 | 385.0 | 185.7 | 2.07× faster |
| Output reuse: greater equal | 16 × 8, float64, column-major input and output | 372.7 | 179.7 | 2.07× faster |
| Output reuse: not equal | 16 × 8, float64, column-major input and output | 351.0 | 169.2 | 2.07× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,080.9 | 1,002.3 | 2.08× faster |
| Output reuse: logical and | 128 × 256, float64, column-major input and output | 15,997.9 | 7,697.9 | 2.08× faster |
| Column-major output: logical xor | 16 × 8, float64, transposed | 404.5 | 194.5 | 2.08× faster |
| Output reuse: rint | 512 × 3, float64 | 412.3 | 198.0 | 2.08× faster |
| Output reuse: logical or | 16 × 8, float64, column-major input and output | 396.7 | 190.5 | 2.08× faster |
| Arguments: tobytes order | 8 × 3, float64 | 249.0 | 119.5 | 2.08× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 13,170.0 | 6,320.0 | 2.08× faster |
| isinf | 1,024 elements | 392.7 | 188.2 | 2.09× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 13,170.0 | 6,310.0 | 2.09× faster |
| Output reuse: logical and | 16 × 8, float64, column-major input and output | 401.8 | 192.5 | 2.09× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 811.7 | 388.7 | 2.09× faster |
| Arguments: bincount weights | 8 elements | 371.3 | 177.8 | 2.09× faster |
| Column-major output: absolute | 128 × 256, float64, transposed | 6,044.1 | 2,893.5 | 2.09× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 1,982.0 | 948.4 | 2.09× faster |
| integer operator.power | 3 elements, int64 | 282.2 | 135.0 | 2.09× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 910.0 | 435.0 | 2.09× faster |
| integer maximum | 1,024 elements, int64 | 509.9 | 243.7 | 2.09× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 565.2 | 270.0 | 2.09× faster |
| Output reuse: less equal | 16 × 8, float64, column-major input and output | 357.5 | 170.7 | 2.09× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 703.5 | 335.9 | 2.09× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 1,982.4 | 946.5 | 2.09× faster |
| fmin.different | 1,024 elements | 452.3 | 215.8 | 2.10× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,101.2 | 1,001.9 | 2.10× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 10,700.0 | 5,100.0 | 2.10× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 750.4 | 357.0 | 2.10× faster |
| Output reuse: negative | 4 × 512 × 8, reversed float64 input and stepped output | 11,624.0 | 5,524.0 | 2.10× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 725.0 | 344.5 | 2.10× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 667.3 | 316.5 | 2.11× faster |
| square | 1,024 elements | 426.0 | 201.8 | 2.11× faster |
| Output reuse: fmin | 512 × 3, float64 | 754.2 | 356.8 | 2.11× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 917.5 | 434.0 | 2.11× faster |
| integer operator.multiply | 1,024 elements, int64 | 694.1 | 328.3 | 2.11× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 723.8 | 342.2 | 2.12× faster |
| bitwise and | 1,024 elements | 548.9 | 259.4 | 2.12× faster |
| Output reuse: sign | 512 × 3, float64 | 942.0 | 445.0 | 2.12× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,250.0 | 590.0 | 2.12× faster |
| Output reuse: fmax | 512 × 3, float64 | 760.0 | 358.5 | 2.12× faster |
| operator.divmod | 3 elements | 637.2 | 300.5 | 2.12× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 753.9 | 355.5 | 2.12× faster |
| isscalar | 1,024 elements | 538.3 | 253.8 | 2.12× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 490.5 | 231.0 | 2.12× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 557.2 | 262.2 | 2.13× faster |
| Strided predicates: isnan | 128 × 256, float64, transposed, column-major output | 3,663.1 | 1,722.3 | 2.13× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,518.7 | 714.0 | 2.13× faster |
| integer greater equal | 1,024 elements, int64 | 441.8 | 207.7 | 2.13× faster |
| isnan | 3 elements | 242.5 | 114.0 | 2.13× faster |
| Output reuse: logical or | 128 × 256, float64, column-major input and output | 16,021.7 | 7,531.3 | 2.13× faster |
| trunc | 1,024 elements | 425.8 | 200.0 | 2.13× faster |
| integer divmod | 3 elements, int64 | 587.3 | 275.8 | 2.13× faster |
| Column-major output: logical or | 128 × 256, float64, transposed | 15,334.3 | 7,200.9 | 2.13× faster |
| isinf | 3 elements | 243.2 | 114.2 | 2.13× faster |
| isfinite | 3 elements | 246.0 | 115.5 | 2.13× faster |
| ravel multi index | 16 × 16, broadcast, per-axis modes | 2,073.7 | 973.2 | 2.13× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 513.2 | 240.7 | 2.13× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,128.1 | 998.0 | 2.13× faster |
| Output reuse: square | 128 × 256, float64, column-major input and output | 5,991.9 | 2,808.2 | 2.13× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 731.2 | 342.2 | 2.14× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 542.8 | 254.0 | 2.14× faster |
| Order queries: argmin | 256 × 128 float64, reversed | 21,248.5 | 9,942.2 | 2.14× faster |
| logical and | 3 elements | 265.4 | 124.1 | 2.14× faster |
| integer less equal | 1,024 elements, int64 | 440.2 | 205.8 | 2.14× faster |
| bitwise or | 1,024 elements | 546.6 | 255.5 | 2.14× faster |
| greater | 1,024 elements | 452.3 | 211.4 | 2.14× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 553.2 | 258.5 | 2.14× faster |
| interp | 128 × 128, strided float64 queries, 2 samples | 46,162.5 | 21,566.5 | 2.14× faster |
| size | 1,024 elements | 196.3 | 91.7 | 2.14× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 744.5 | 347.7 | 2.14× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 709.4 | 331.3 | 2.14× faster |
| Output reuse: negative | 4 × 4 × 8, reversed float64 input and stepped output | 477.0 | 222.5 | 2.14× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 496.5 | 231.5 | 2.14× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 556.0 | 259.0 | 2.15× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 13,470.0 | 6,270.0 | 2.15× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 569.5 | 265.0 | 2.15× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 366.0 | 170.3 | 2.15× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 10,750.0 | 5,000.0 | 2.15× faster |
| Output reuse: negative | 512 × 3, float64 | 431.3 | 200.5 | 2.15× faster |
| integer operator.subtract | 1,024 elements, int64 | 553.4 | 257.2 | 2.15× faster |
| ndim | 3 elements | 160.3 | 74.5 | 2.15× faster |
| fromiter | 3 elements | 463.8 | 215.5 | 2.15× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,300.0 | 2.15× faster |
| add | 1,024 elements | 495.1 | 229.8 | 2.15× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,275.6 | 1,982.8 | 2.16× faster |
| integer mod | 3 elements, int64 | 267.0 | 123.7 | 2.16× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 20,400.0 | 9,450.0 | 2.16× faster |
| operator.xor | 1,024 elements | 535.4 | 248.0 | 2.16× faster |
| integer greater | 1,024 elements, int64 | 451.1 | 208.9 | 2.16× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,039.1 | 943.7 | 2.16× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 488.5 | 226.0 | 2.16× faster |
| sign | 1,024 elements | 758.1 | 350.5 | 2.16× faster |
| rint | 3 elements | 234.7 | 108.5 | 2.16× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 765.6 | 353.9 | 2.16× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,255.0 | 580.0 | 2.16× faster |
| sort | 256 × 64, int64, wide range, strided axis 0 | 335,700.2 | 155,025.0 | 2.17× faster |
| ndim | 1,024 elements | 160.3 | 74.0 | 2.17× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,300.0 | 600.0 | 2.17× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 708.6 | 327.0 | 2.17× faster |
| size | 3 elements | 198.3 | 91.5 | 2.17× faster |
| Strided predicates: isnan | 16 × 8, float64, transposed, column-major output | 246.7 | 113.7 | 2.17× faster |
| isfinite | 1,024 elements | 383.0 | 176.5 | 2.17× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 595.7 | 274.5 | 2.17× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 548.5 | 252.7 | 2.17× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 714.1 | 328.9 | 2.17× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 716.0 | 329.7 | 2.17× faster |
| pow | 3 elements | 275.7 | 126.8 | 2.17× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 732.4 | 336.7 | 2.18× faster |
| Output reuse: less | 16 × 8, float64, column-major input and output | 392.7 | 180.5 | 2.18× faster |
| Output reuse: add | 128 × 256, float64, column-major input and output | 8,992.1 | 4,131.0 | 2.18× faster |
| greater equal | 1,024 elements | 457.0 | 209.9 | 2.18× faster |
| integer less | 1,024 elements, int64 | 448.3 | 205.9 | 2.18× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 719.9 | 330.5 | 2.18× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 499.5 | 229.2 | 2.18× faster |
| subtract | 1,024 elements | 499.9 | 229.2 | 2.18× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 550.0 | 2.18× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 369.1 | 169.1 | 2.18× faster |
| maximum | 1,024 elements | 486.1 | 222.6 | 2.18× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 544.0 | 248.9 | 2.19× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 731.3 | 334.4 | 2.19× faster |
| integer operator.greater | 1,024 elements, int64 | 465.1 | 212.5 | 2.19× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 727.3 | 332.0 | 2.19× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 687.1 | 313.3 | 2.19× faster |
| minimum | 1,024 elements | 486.6 | 221.7 | 2.19× faster |
| integer equal | 1,024 elements, int64 | 453.3 | 206.2 | 2.20× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,100.0 | 500.0 | 2.20× faster |
| in-place bitwise and | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| array | 3 elements | 235.2 | 106.9 | 2.20× faster |
| Output reuse: greater | 512 × 3, float64 | 527.5 | 239.7 | 2.20× faster |
| Output reuse: add | 1,024 elements, packed float64 | 418.2 | 190.0 | 2.20× faster |
| Output reuse: greater equal | 512 × 3, float64 | 525.0 | 238.5 | 2.20× faster |
| integer operator.less | 1,024 elements, int64 | 468.0 | 212.1 | 2.21× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 748.4 | 338.3 | 2.21× faster |
| signbit | 1,024 elements | 360.5 | 162.8 | 2.21× faster |
| Output reuse: add | 512 × 3, float64 | 594.5 | 268.3 | 2.22× faster |
| Column-major output: square | 128 × 256, float64, transposed | 5,751.0 | 2,594.7 | 2.22× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,538.0 | 693.8 | 2.22× faster |
| hypot | 3 elements | 268.7 | 121.1 | 2.22× faster |
| fabs | 3 elements | 234.3 | 105.5 | 2.22× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 545.7 | 245.7 | 2.22× faster |
| empty like | 1,024 elements | 241.0 | 108.5 | 2.22× faster |
| Output reuse: degrees | 8 × 3, float64 | 224.5 | 101.0 | 2.22× faster |
| integer negative | 1,024 elements, int64 | 425.5 | 191.4 | 2.22× faster |
| Output reuse: less equal | 512 × 3, float64 | 531.8 | 239.0 | 2.23× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 935.7 | 420.5 | 2.23× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 1,300.0 | 2.23× faster |
| Output reuse: equal | 512 × 3, float64 | 532.2 | 238.5 | 2.23× faster |
| 2D vector component-wise division | pre-existing rows | 281.4 | 125.8 | 2.24× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 940.0 | 420.0 | 2.24× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 348.3 | 155.5 | 2.24× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 742.2 | 331.2 | 2.24× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 512.2 | 228.5 | 2.24× faster |
| invert | 3 elements | 233.2 | 104.0 | 2.24× faster |
| Output reuse: less | 512 × 3, float64 | 533.5 | 237.7 | 2.24× faster |
| Output reuse: radians | 8 × 3, float64 | 219.0 | 97.5 | 2.25× faster |
| equal | 1,024 elements | 471.4 | 209.8 | 2.25× faster |
| Output reuse: logical xor | 16 × 8, float64, column-major input and output | 438.2 | 195.0 | 2.25× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 21,800.0 | 9,700.0 | 2.25× faster |
| right shift | 1,024 elements | 604.7 | 269.0 | 2.25× faster |
| Arguments: astype dtype | 8 × 3, float64 | 241.7 | 107.5 | 2.25× faster |
| rint | 1,024 elements | 422.8 | 188.0 | 2.25× faster |
| bitwise invert | 3 elements | 233.0 | 103.6 | 2.25× faster |
| in-place right shift | 3 elements | 899.9 | 400.0 | 2.25× faster |
| less | 1,024 elements | 471.1 | 209.4 | 2.25× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 728.5 | 323.8 | 2.25× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,350.0 | 600.0 | 2.25× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 400.0 | 2.25× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 400.0 | 2.25× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 400.0 | 2.25× faster |
| in-place floor divide | 3 elements | 900.0 | 400.0 | 2.25× faster |
| in-place bitwise and | 3 elements | 900.0 | 400.0 | 2.25× faster |
| in-place bitwise or | 3 elements | 900.0 | 400.0 | 2.25× faster |
| in-place bitwise xor | 3 elements | 900.0 | 400.0 | 2.25× faster |
| in-place left shift | 3 elements | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 1,925.0 | 855.1 | 2.25× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 22,300.0 | 9,900.0 | 2.25× faster |
| Column-major output: negative | 128 × 256, float64, transposed | 5,797.4 | 2,571.7 | 2.25× faster |
| Output reuse: isinf | 512 × 3, float64 | 399.7 | 177.3 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 768.0 | 340.2 | 2.26× faster |
| bitwise not | 3 elements | 234.2 | 103.5 | 2.26× faster |
| minimum | 3 elements | 262.8 | 116.0 | 2.27× faster |
| integer maximum | 3 elements, int64 | 255.8 | 112.8 | 2.27× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 756.6 | 333.6 | 2.27× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 719.5 | 317.2 | 2.27× faster |
| clip | 64 × 64, int64, broadcast array bounds | 7,579.5 | 3,341.2 | 2.27× faster |
| power | 3 elements | 288.8 | 127.3 | 2.27× faster |
| sort | 256 × 64, finite float64, strided axis 0 | 447,303.8 | 197,030.3 | 2.27× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 750.0 | 330.0 | 2.27× faster |
| 2D repeat, axis 1 | 8 × 12, count 2 | 780.0 | 342.8 | 2.28× faster |
| Array method: astype | 1,024 elements | 504.1 | 221.5 | 2.28× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,700.0 | 4,700.0 | 2.28× faster |
| Strided predicates: signbit | 16 × 8, float64, transposed, column-major output | 234.5 | 103.0 | 2.28× faster |
| integer minimum | 3 elements, int64 | 257.5 | 113.0 | 2.28× faster |
| Output reuse: multiply | 512 × 3, float64 | 592.5 | 260.0 | 2.28× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 11,400.0 | 5,000.0 | 2.28× faster |
| integer negative | 3 elements, int64 | 235.1 | 103.1 | 2.28× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, column-major output | 3,681.2 | 1,613.9 | 2.28× faster |
| trunc | 3 elements | 242.5 | 106.3 | 2.28× faster |
| Output reuse: vecdot | 8 × 3, float64 | 459.0 | 201.2 | 2.28× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 713.7 | 312.5 | 2.28× faster |
| bitwise xor | 1,024 elements | 584.5 | 255.7 | 2.29× faster |
| integer operator.negative | 1,024 elements, int64 | 434.1 | 189.9 | 2.29× faster |
| Column-major output: logical and | 128 × 256, float64, transposed | 15,416.5 | 6,742.7 | 2.29× faster |
| maximum | 3 elements | 262.5 | 114.8 | 2.29× faster |
| Output reuse: isnan | 512 × 3, float64 | 400.2 | 175.0 | 2.29× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,300.0 | 4,500.0 | 2.29× faster |
| Output reuse: positive | 4 × 512 × 8, reversed float64 input and stepped output | 12,563.0 | 5,486.3 | 2.29× faster |
| Column-major output: invert | 128 × 256, int64, transposed | 6,074.0 | 2,652.3 | 2.29× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 750.0 | 327.3 | 2.29× faster |
| Array protocol: unpickle | 3 int64 elements | 2,565.4 | 1,118.9 | 2.29× faster |
| Output reuse: subtract | 512 × 3, float64 | 598.0 | 260.8 | 2.29× faster |
| sign | 3 elements | 243.3 | 106.1 | 2.29× faster |
| Output reuse: divide | 128 × 256, float64, column-major input and output | 8,846.2 | 3,853.5 | 2.30× faster |
| atleast 1d | 1,024 elements | 205.5 | 89.5 | 2.30× faster |
| Arguments: astype dtype | 512 × 3, float64 | 620.0 | 270.0 | 2.30× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 717.6 | 312.5 | 2.30× faster |
| Output reuse: nanmax across strided rows | 512 × 64, float64, step 2 | 14,807.5 | 6,437.8 | 2.30× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 730.1 | 317.2 | 2.30× faster |
| integer add | 1,024 elements, int64 | 518.5 | 225.1 | 2.30× faster |
| Column-major output: floor | 128 × 256, float64, transposed | 5,996.8 | 2,603.4 | 2.30× faster |
| frombuffer | 1,024 elements | 224.2 | 97.3 | 2.30× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 382.5 | 166.0 | 2.30× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 229.4 | 99.5 | 2.31× faster |
| Strided predicates: isinf | 16 × 8, float64, transposed, column-major output | 247.2 | 107.2 | 2.31× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 371.1 | 160.9 | 2.31× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 721.1 | 312.5 | 2.31× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 1,300.0 | 2.31× faster |
| column stack | 3 elements | 1,142.8 | 495.2 | 2.31× faster |
| nanmax | 1,024 elements, finite/NaN | 1,818.5 | 786.3 | 2.31× faster |
| integer operator.less equal | 1,024 elements, int64 | 469.5 | 203.0 | 2.31× faster |
| sqrt | 3 elements | 229.5 | 99.2 | 2.31× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 731.3 | 316.0 | 2.31× faster |
| Output reuse: floor | 128 × 256, float64, column-major input and output | 5,957.7 | 2,571.9 | 2.32× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 369.5 | 159.5 | 2.32× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, column-major output | 259.5 | 112.0 | 2.32× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 802.0 | 346.1 | 2.32× faster |
| copysign | 1,024 elements | 737.0 | 318.0 | 2.32× faster |
| Output reuse: sqrt | 4 × 4 × 8, stepped int64 input and float64 output | 538.5 | 232.3 | 2.32× faster |
| atleast 1d | 3 elements | 206.7 | 89.0 | 2.32× faster |
| less equal | 1,024 elements | 488.7 | 210.3 | 2.32× faster |
| Output reuse: positive | 4 × 4 × 8, reversed float64 input and stepped output | 505.3 | 217.0 | 2.33× faster |
| integer operator.equal | 1,024 elements, int64 | 469.8 | 201.6 | 2.33× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 759.8 | 325.0 | 2.34× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,300.0 | 4,400.0 | 2.34× faster |
| Arguments: tobytes order | 512 × 3, float64 | 820.0 | 350.0 | 2.34× faster |
| Typed indices: unravel index | 32 indices, strided int64 matrix, C order | 715.5 | 305.2 | 2.34× faster |
| 2D repeat, axis 1 | 64 × 48, reversed bool, variable counts | 7,001.2 | 2,984.7 | 2.35× faster |
| integer not equal | 1,024 elements, int64 | 490.3 | 209.0 | 2.35× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 716.8 | 305.5 | 2.35× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 588.7 | 250.8 | 2.35× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 711.7 | 303.1 | 2.35× faster |
| floor | 1,024 elements | 415.0 | 176.7 | 2.35× faster |
| negative | 1,024 elements | 451.9 | 192.3 | 2.35× faster |
| Output reuse: signbit | 512 × 3, float64 | 363.8 | 154.8 | 2.35× faster |
| result type | 3 elements | 172.9 | 73.5 | 2.35× faster |
| Typed indices: unravel index | 1,024 indices, strided int64 matrix, C order | 3,716.5 | 1,579.7 | 2.35× faster |
| operator.floordiv | 3 elements | 288.0 | 122.4 | 2.35× faster |
| Output reuse: concatenate | 8 × 3, float64 | 475.0 | 201.5 | 2.36× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,071.9 | 878.9 | 2.36× faster |
| Output reuse: clip | 512 × 3, float64 | 1,771.3 | 750.5 | 2.36× faster |
| 3D vector absolute value | pre-existing rows | 236.6 | 100.2 | 2.36× faster |
| reshape | 1,024 elements | 522.2 | 220.8 | 2.37× faster |
| fmax | 3 elements | 269.7 | 114.0 | 2.37× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 691.4 | 292.2 | 2.37× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,390.0 | 1,010.0 | 2.37× faster |
| argsort | 256 × 64, int64, wide range, strided axis 0 | 378,770.8 | 159,999.5 | 2.37× faster |
| Output reuse: nanmin across strided rows | 512 × 64, float64, step 2 | 15,505.8 | 6,547.2 | 2.37× faster |
| Output reuse: invert | 4 × 4 × 8, reversed int64 input and stepped output | 514.0 | 217.0 | 2.37× faster |
| Column-major output: less equal | 128 × 256, float64, transposed | 6,502.0 | 2,744.1 | 2.37× faster |
| linalg.norm | 32 × 64, float64, ord=2.5 | 17,382.0 | 7,335.7 | 2.37× faster |
| absolute | 3 elements | 236.7 | 99.8 | 2.37× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 742.2 | 312.9 | 2.37× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 769.1 | 324.2 | 2.37× faster |
| not equal | 1,024 elements | 495.2 | 208.7 | 2.37× faster |
| Strided predicates: isinf | 128 × 256, float64, transposed, column-major output | 3,768.6 | 1,586.8 | 2.37× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 568.0 | 239.1 | 2.38× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,070.0 | 450.0 | 2.38× faster |
| argsort | 256 × 64, finite float64, strided axis 0 | 482,985.3 | 203,087.3 | 2.38× faster |
| 2D tile | 48 × 64, reps (2, 3) | 6,059.3 | 2,547.8 | 2.38× faster |
| atleast 2d | 3 elements | 384.8 | 161.7 | 2.38× faster |
| Row scatter | 64 × 48 × 8, int64 to float64, reversed row indices | 5,926.8 | 2,489.6 | 2.38× faster |
| atleast 2d | 1,024 elements | 382.3 | 160.5 | 2.38× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 565.2 | 237.1 | 2.38× faster |
| Arguments: transpose axes | 8 × 3, float64 | 425.5 | 178.3 | 2.39× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,075.0 | 869.5 | 2.39× faster |
| copysign | 3 elements | 262.7 | 109.8 | 2.39× faster |
| Output reuse: floor divide | 8 × 3, float64 | 455.5 | 190.0 | 2.40× faster |
| integer positive | 3 elements, int64 | 233.6 | 97.4 | 2.40× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 749.6 | 312.5 | 2.40× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 500.0 | 2.40× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 500.0 | 2.40× faster |
| in-place bitwise or | 1,024 elements | 1,200.0 | 500.0 | 2.40× faster |
| in-place bitwise xor | 1,024 elements | 1,200.0 | 500.0 | 2.40× faster |
| in-place left shift | 1,024 elements | 1,200.0 | 500.0 | 2.40× faster |
| in-place right shift | 1,024 elements | 1,200.0 | 500.0 | 2.40× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 744.5 | 310.2 | 2.40× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 602.3 | 250.8 | 2.40× faster |
| Output reuse: invert | 128 × 256, int64, column-major input and output | 5,802.6 | 2,416.1 | 2.40× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 661.7 | 275.4 | 2.40× faster |
| logical and | 1,024 elements | 797.9 | 331.9 | 2.40× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 2,935.0 | 1,220.0 | 2.41× faster |
| left shift | 1,024 elements | 573.4 | 237.9 | 2.41× faster |
| Arguments: fromiter count | 8 Python integers | 572.0 | 237.2 | 2.41× faster |
| Array method: max | 1,024 elements | 531.6 | 220.4 | 2.41× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 787.9 | 326.6 | 2.41× faster |
| unravel index | 3 elements | 525.5 | 217.7 | 2.41× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 575.4 | 238.3 | 2.41× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 571.9 | 236.7 | 2.42× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 605.1 | 250.0 | 2.42× faster |
| vector norm: ord=3, axis=0 | 512 elements | 6,057.5 | 2,500.2 | 2.42× faster |
| integer absolute | 3 elements, int64 | 246.7 | 101.8 | 2.42× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 717.6 | 296.1 | 2.42× faster |
| integer operator.remainder | 3 elements, int64 | 280.8 | 115.5 | 2.43× faster |
| Output reuse: not equal | 512 × 3, float64 | 584.7 | 240.5 | 2.43× faster |
| integer operator.greater equal | 1,024 elements, int64 | 497.5 | 204.6 | 2.43× faster |
| operator.right shift | 1,024 elements | 645.1 | 264.9 | 2.44× faster |
| Typed indices: take | 32 indices, int64 matrix, reversed 3D int64 indices | 871.3 | 357.2 | 2.44× faster |
| abs | 1,024 elements | 437.9 | 179.5 | 2.44× faster |
| Strided predicates: contains | 4 × 32 × 32, float64, absent value, reversed batches, stepped last axis | 3,476.9 | 1,424.9 | 2.44× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 749.6 | 307.0 | 2.44× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,331.6 | 954.7 | 2.44× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,305.1 | 943.7 | 2.44× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 582.4 | 238.3 | 2.44× faster |
| ceil | 1,024 elements | 429.0 | 175.5 | 2.44× faster |
| Column-major output: divide | 128 × 256, float64, transposed | 8,924.2 | 3,650.8 | 2.44× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,193.7 | 896.9 | 2.45× faster |
| linalg.norm | 24 × 18, float64, ord='nuc' | 22,251.5 | 9,094.0 | 2.45× faster |
| absolute | 1,024 elements | 437.4 | 178.7 | 2.45× faster |
| bincount | 3 elements | 275.8 | 112.5 | 2.45× faster |
| divmod | 1,024 elements | 5,581.8 | 2,276.7 | 2.45× faster |
| integer floor divide | 1,024 elements, int64 | 1,249.9 | 509.7 | 2.45× faster |
| nanmin | 1,024 elements, finite/NaN | 1,836.5 | 748.3 | 2.45× faster |
| logical not | 3 elements | 239.4 | 97.4 | 2.46× faster |
| frombuffer | 3 elements | 225.5 | 91.7 | 2.46× faster |
| 2D repeat, axis 1 | 8 × 12, reversed bool, variable counts | 915.0 | 372.0 | 2.46× faster |
| interp | 16 × 16, strided float64 queries, 128 samples | 3,512.3 | 1,427.2 | 2.46× faster |
| Typed indices: repeat | 1,024 indices, int64 vector, strided int64 counts | 3,526.0 | 1,432.5 | 2.46× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,209.8 | 897.7 | 2.46× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,315.0 | 940.0 | 2.46× faster |
| Output reuse: invert | 4 × 512 × 8, reversed int64 input and stepped output | 13,599.3 | 5,521.2 | 2.46× faster |
| sum | 4 × 4 × 8 × 8, bool, strided axes (0, 2) | 3,501.0 | 1,421.2 | 2.46× faster |
| integer operator.not equal | 1,024 elements, int64 | 499.4 | 202.7 | 2.46× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 744.9 | 302.3 | 2.46× faster |
| sum | 4 × 32 × 8 × 8, int64, strided axes (0, 2) | 15,485.0 | 6,281.3 | 2.47× faster |
| Output reuse: negative | 128 × 256, float64, column-major input and output | 6,160.9 | 2,499.0 | 2.47× faster |
| Output reuse: bitwise xor | 128 × 256, int64, column-major input and output | 8,633.4 | 3,501.6 | 2.47× faster |
| logical xor | 3 elements | 260.7 | 105.7 | 2.47× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 7,400.0 | 3,000.0 | 2.47× faster |
| where(condition): 1d | 512 elements | 1,160.0 | 470.0 | 2.47× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 603.5 | 244.5 | 2.47× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 428.1 | 173.4 | 2.47× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 2,534.8 | 1,026.6 | 2.47× faster |
| positive | 3 elements | 239.3 | 96.9 | 2.47× faster |
| integer divmod | 1,024 elements, int64 | 1,978.9 | 800.6 | 2.47× faster |
| round.decimals | 3 elements | 1,577.8 | 637.0 | 2.48× faster |
| fmin | 3 elements | 275.0 | 111.0 | 2.48× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 621.9 | 250.8 | 2.48× faster |
| Output reuse: nanmin along axis 0 | 512 × 64, float64, finite/NaN | 11,600.3 | 4,674.7 | 2.48× faster |
| Truth queries: nonzero | 3 × 6 × 4, float64, reversed batches, stepped last axis | 1,078.5 | 434.5 | 2.48× faster |
| Output reuse: nanmax along axis 0 | 512 × 64, float64, finite/NaN | 11,584.5 | 4,661.2 | 2.49× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,200.0 | 4,100.0 | 2.49× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,370.0 | 550.0 | 2.49× faster |
| logical or | 1,024 elements | 798.8 | 320.3 | 2.49× faster |
| negative | 3 elements | 249.7 | 100.1 | 2.49× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 625.0 | 250.4 | 2.50× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 577.3 | 231.2 | 2.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 741.4 | 296.9 | 2.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 741.4 | 296.9 | 2.50× faster |
| operator.left shift | 1,024 elements | 593.0 | 236.8 | 2.50× faster |
| Column-major output: add | 128 × 256, float64, transposed | 8,856.1 | 3,535.2 | 2.51× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 579.7 | 231.3 | 2.51× faster |
| bool | scalar 1,024 | 191.0 | 76.2 | 2.51× faster |
| integer greater equal | 3 elements, int64 | 258.7 | 103.1 | 2.51× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 734.4 | 292.6 | 2.51× faster |
| unravel index | 1,024 elements | 1,829.0 | 728.5 | 2.51× faster |
| Output reuse: bitwise or | 128 × 256, int64, column-major input and output | 8,498.7 | 3,384.8 | 2.51× faster |
| Output reuse: add | 128 × 256, int64, column-major input and output | 8,983.8 | 3,577.4 | 2.51× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,800.0 | 4,300.0 | 2.51× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 629.3 | 250.4 | 2.51× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,204.7 | 1,275.0 | 2.51× faster |
| Output reuse: add | 32,768 elements, packed float64 | 8,772.7 | 3,487.7 | 2.52× faster |
| Output reuse: multiply | 128 × 256, float64, column-major input and output | 8,690.2 | 3,453.8 | 2.52× faster |
| 2D vector absolute value | pre-existing rows | 236.3 | 93.9 | 2.52× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 757.0 | 300.8 | 2.52× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,251.6 | 894.5 | 2.52× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 596.9 | 237.1 | 2.52× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 619.9 | 246.1 | 2.52× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 1,763.7 | 700.0 | 2.52× faster |
| bool | scalar 3 | 184.0 | 73.0 | 2.52× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 572.3 | 227.0 | 2.52× faster |
| diag | 32 elements | 999.0 | 396.2 | 2.52× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 671.5 | 266.2 | 2.52× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,100.0 | 4,400.0 | 2.52× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,110.0 | 440.0 | 2.52× faster |
| Output reuse: greater equal | 128 × 256, float64, column-major input and output | 6,552.6 | 2,595.9 | 2.52× faster |
| Column-major output: greater | 128 × 256, float64, transposed | 6,689.6 | 2,647.3 | 2.53× faster |
| operator.divmod | 1,024 elements | 2,010.0 | 795.3 | 2.53× faster |
| logical or | 3 elements | 267.6 | 105.8 | 2.53× faster |
| result type | 1,024 elements | 187.2 | 73.9 | 2.53× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,090.0 | 430.0 | 2.53× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 580.5 | 228.9 | 2.54× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 626.6 | 246.9 | 2.54× faster |
| integer operator.invert | 3 elements, int64 | 253.8 | 100.0 | 2.54× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,300.0 | 1,300.0 | 2.54× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,300.0 | 1,300.0 | 2.54× faster |
| integer operator.negative | 3 elements, int64 | 253.5 | 99.8 | 2.54× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,548.0 | 1,003.1 | 2.54× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 627.3 | 246.9 | 2.54× faster |
| Output reuse: vecdot | 512 × 3, float64 | 2,590.0 | 1,019.2 | 2.54× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 3,050.0 | 1,200.0 | 2.54× faster |
| Output reuse: not equal | 128 × 256, float64, column-major input and output | 6,710.7 | 2,640.1 | 2.54× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,417.2 | 950.8 | 2.54× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 577.3 | 227.0 | 2.54× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 621.9 | 244.5 | 2.54× faster |
| Output reuse: invert | 4 × 4 × 8, reversed bool input and stepped output | 487.3 | 191.5 | 2.54× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,100.0 | 2.55× faster |
| Output reuse: maximum | 512 × 3, float64 | 759.5 | 298.0 | 2.55× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,555.5 | 1,002.3 | 2.55× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 688.7 | 269.9 | 2.55× faster |
| Output reuse: minimum | 512 × 3, float64 | 755.5 | 296.0 | 2.55× faster |
| Column-major output: bitwise and | 128 × 256, int64, transposed | 8,932.1 | 3,499.3 | 2.55× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,700.0 | 3,800.0 | 2.55× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 634.8 | 248.4 | 2.56× faster |
| integer abs | 3 elements, int64 | 249.3 | 97.5 | 2.56× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,560.0 | 610.0 | 2.56× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 444.5 | 173.8 | 2.56× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,553.9 | 998.4 | 2.56× faster |
| searchsorted | 1,024 elements | 10,096.5 | 3,946.5 | 2.56× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 660.5 | 257.8 | 2.56× faster |
| Output reuse: equal | 128 × 256, float64, column-major input and output | 6,646.0 | 2,593.8 | 2.56× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,000.0 | 3,900.0 | 2.56× faster |
| integer operator.positive | 1,024 elements, int64 | 504.4 | 196.6 | 2.57× faster |
| around.decimals | 1,024 elements | 2,207.8 | 860.5 | 2.57× faster |
| operator.floordiv | 1,024 elements | 1,279.8 | 498.6 | 2.57× faster |
| shape | 3 elements | 182.3 | 71.0 | 2.57× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,344.9 | 912.9 | 2.57× faster |
| copy | 1,024 elements | 488.5 | 189.7 | 2.58× faster |
| round.decimals | 1,024 elements | 2,188.0 | 849.5 | 2.58× faster |
| Column-major output: bitwise xor | 128 × 256, int64, transposed | 8,951.6 | 3,474.7 | 2.58× faster |
| Strided predicates: isnan | 256 × 128, float64, fully reversed | 5,215.5 | 2,024.4 | 2.58× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,800.0 | 3,800.0 | 2.58× faster |
| around.decimals | 3 elements | 1,604.2 | 621.2 | 2.58× faster |
| Output reuse: remainder | 8 × 3, float64 | 443.5 | 171.7 | 2.58× faster |
| sum | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 15,750.7 | 6,097.3 | 2.58× faster |
| add | 3 elements | 275.2 | 106.5 | 2.58× faster |
| Array protocol: pickle | 3 int64 elements | 3,894.8 | 1,507.1 | 2.58× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 639.1 | 247.3 | 2.58× faster |
| Output reuse: absolute | 4 × 4 × 8, reversed int64 input and stepped output | 522.3 | 201.8 | 2.59× faster |
| Strided predicates: signbit | 128 × 256, float64, transposed, column-major output | 3,646.0 | 1,408.3 | 2.59× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 731.6 | 282.4 | 2.59× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 628.1 | 242.2 | 2.59× faster |
| Output reuse: divmod | 512 × 3, float64 | 7,440.3 | 2,869.0 | 2.59× faster |
| ceil | 3 elements | 234.2 | 90.3 | 2.59× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 935.2 | 360.2 | 2.60× faster |
| floor divide | 3 elements | 274.1 | 105.5 | 2.60× faster |
| Output reuse: less | 128 × 256, float64, column-major input and output | 6,416.3 | 2,469.0 | 2.60× faster |
| integer pow | 3 elements, int64 | 261.5 | 100.6 | 2.60× faster |
| integer operator.add | 1,024 elements, int64 | 551.4 | 212.1 | 2.60× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,300.0 | 500.0 | 2.60× faster |
| full | 1,024 elements | 735.3 | 282.7 | 2.60× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,334.8 | 1,281.3 | 2.60× faster |
| Column-major output: add | 128 × 256, int64, transposed | 8,947.0 | 3,435.0 | 2.60× faster |
| floor | 3 elements | 234.9 | 90.1 | 2.61× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 627.3 | 240.6 | 2.61× faster |
| Output reuse: greater | 128 × 256, float64, column-major input and output | 6,720.3 | 2,576.8 | 2.61× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 12,000.0 | 4,600.0 | 2.61× faster |
| Column-major output: greater equal | 128 × 256, float64, transposed | 6,375.6 | 2,443.4 | 2.61× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,611.7 | 1,000.8 | 2.61× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 565.2 | 216.4 | 2.61× faster |
| where(condition): 2d | 512 × 2 | 4,130.0 | 1,580.0 | 2.61× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,354.7 | 900.8 | 2.61× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 671.9 | 257.0 | 2.61× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,249.2 | 860.2 | 2.61× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,230.5 | 852.7 | 2.62× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,491.0 | 952.0 | 2.62× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 2,367.6 | 904.7 | 2.62× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 662.5 | 253.1 | 2.62× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,000.0 | 4,200.0 | 2.62× faster |
| diag | 3 elements | 757.2 | 289.0 | 2.62× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 567.2 | 216.4 | 2.62× faster |
| Output reuse: bitwise and | 128 × 256, int64, column-major input and output | 8,533.9 | 3,254.2 | 2.62× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 651.6 | 248.4 | 2.62× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,550.0 | 4,400.0 | 2.62× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,900.0 | 4,150.0 | 2.63× faster |
| Column-major output: multiply | 128 × 256, float64, transposed | 8,793.5 | 3,347.7 | 2.63× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 639.1 | 243.0 | 2.63× faster |
| 3D vector negation | pre-existing rows | 255.7 | 97.2 | 2.63× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 393.7 | 149.6 | 2.63× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 598.4 | 227.3 | 2.63× faster |
| abs | 3 elements | 252.3 | 95.8 | 2.63× faster |
| Typed indices: take | 1,024 indices, transposed int64 matrix, wrap mode | 102,392.8 | 38,877.3 | 2.63× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,800.0 | 4,100.0 | 2.63× faster |
| integer power | 3 elements, int64 | 265.1 | 100.6 | 2.64× faster |
| reshape | 3 elements | 529.7 | 201.0 | 2.64× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,900.0 | 1,100.0 | 2.64× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 1,100.0 | 2.64× faster |
| Column-major output: bitwise or | 128 × 256, int64, transposed | 8,586.2 | 3,253.7 | 2.64× faster |
| Column-major output: not equal | 128 × 256, float64, transposed | 6,406.0 | 2,426.4 | 2.64× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,100.0 | 4,200.0 | 2.64× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,049.5 | 3,800.0 | 2.64× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,272.3 | 859.0 | 2.65× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,510.5 | 948.4 | 2.65× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 1,781.2 | 672.7 | 2.65× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 585.5 | 221.1 | 2.65× faster |
| transpose | 16 × 64 | 317.3 | 119.8 | 2.65× faster |
| multiply | 3 elements | 265.7 | 100.3 | 2.65× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,260.5 | 853.1 | 2.65× faster |
| Column-major output: subtract | 128 × 256, float64, transposed | 8,598.1 | 3,244.5 | 2.65× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 2,367.2 | 892.2 | 2.65× faster |
| integer absolute | 1,024 elements, int64 | 500.3 | 188.3 | 2.66× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 450.8 | 169.5 | 2.66× faster |
| integer positive | 1,024 elements, int64 | 521.3 | 195.9 | 2.66× faster |
| Output reuse: subtract | 128 × 256, float64, column-major input and output | 9,158.1 | 3,441.5 | 2.66× faster |
| mean | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 18,206.7 | 6,839.7 | 2.66× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 659.4 | 247.7 | 2.66× faster |
| transpose | 1 × 3 | 319.5 | 120.0 | 2.66× faster |
| Strided predicates: isfinite | 256 × 128, float64, fully reversed | 5,023.2 | 1,884.4 | 2.67× faster |
| shape | 1,024 elements | 188.5 | 70.7 | 2.67× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,200.0 | 4,200.0 | 2.67× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,040.0 | 390.0 | 2.67× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 587.9 | 220.3 | 2.67× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 587.9 | 220.3 | 2.67× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 634.0 | 237.5 | 2.67× faster |
| Strided predicates: isnan | 4 × 8 × 4, float64, reversed batches, stepped last axis | 474.7 | 177.8 | 2.67× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 398.4 | 149.2 | 2.67× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 637.1 | 238.3 | 2.67× faster |
| bitwise invert | 1,024 elements | 488.3 | 182.6 | 2.67× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 718.8 | 268.7 | 2.68× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 634.0 | 236.7 | 2.68× faster |
| Output reuse: sqrt | 128 × 256, float64, column-major input and output | 10,971.2 | 4,095.7 | 2.68× faster |
| Output reuse: less equal | 128 × 256, float64, column-major input and output | 6,686.0 | 2,494.4 | 2.68× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,650.0 | 3,600.0 | 2.68× faster |
| bitwise not | 1,024 elements | 491.3 | 183.2 | 2.68× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,950.0 | 1,100.0 | 2.68× faster |
| Output reuse: square | 8 × 3, float64 | 216.0 | 80.5 | 2.68× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,407.4 | 896.9 | 2.68× faster |
| 2D vector unary plus | pre-existing rows | 252.4 | 94.0 | 2.69× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,291.4 | 853.1 | 2.69× faster |
| true divide | 3 elements | 253.3 | 94.3 | 2.69× faster |
| integer abs | 1,024 elements, int64 | 505.3 | 188.0 | 2.69× faster |
| not equal | 3 elements | 279.7 | 104.0 | 2.69× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 680.9 | 253.1 | 2.69× faster |
| integer operator.absolute | 1,024 elements, int64 | 501.1 | 186.2 | 2.69× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,500.0 | 1,300.0 | 2.69× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,500.0 | 1,300.0 | 2.69× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,350.8 | 873.0 | 2.69× faster |
| divide | 3 elements | 261.0 | 96.9 | 2.69× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 591.4 | 219.5 | 2.69× faster |
| integer less equal | 3 elements, int64 | 259.2 | 96.2 | 2.69× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,700.0 | 3,600.0 | 2.69× faster |
| 3D vector unary plus | pre-existing rows | 253.1 | 93.9 | 2.70× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 999.9 | 2.70× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 639.5 | 236.7 | 2.70× faster |
| invert | 1,024 elements | 503.8 | 186.4 | 2.70× faster |
| Output reuse: sqrt | 8 × 3, float64 | 211.0 | 78.0 | 2.71× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,300.0 | 850.0 | 2.71× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,100.0 | 4,100.0 | 2.71× faster |
| Array method: prod | 3 elements | 440.3 | 162.5 | 2.71× faster |
| nonzero | 3 elements | 413.5 | 152.5 | 2.71× faster |
| Output reuse: absolute | 4 × 512 × 8, reversed int64 input and stepped output | 14,883.3 | 5,487.3 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| Output reuse: sign | 8 × 3, float64 | 226.7 | 83.5 | 2.71× faster |
| Output reuse: invert | 512 × 3, int64 | 493.2 | 181.5 | 2.72× faster |
| subtract | 3 elements | 280.5 | 103.2 | 2.72× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 680.9 | 250.4 | 2.72× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 667.2 | 245.3 | 2.72× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 725.4 | 266.4 | 2.72× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 419.5 | 154.0 | 2.72× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,431.6 | 892.2 | 2.73× faster |
| integer less | 3 elements, int64 | 275.6 | 101.0 | 2.73× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 582.8 | 213.3 | 2.73× faster |
| integer subtract | 3 elements, int64 | 263.8 | 96.4 | 2.74× faster |
| integer operator.positive | 3 elements, int64 | 266.9 | 97.5 | 2.74× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 288.8 | 105.5 | 2.74× faster |
| mod | 3 elements | 269.8 | 98.5 | 2.74× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 653.1 | 238.3 | 2.74× faster |
| Column-major output: sqrt | 128 × 256, float64, transposed | 11,300.7 | 4,122.1 | 2.74× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 599.6 | 218.7 | 2.74× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 664.8 | 242.2 | 2.74× faster |
| full like | 1,024 elements | 881.3 | 321.0 | 2.75× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,371.9 | 863.7 | 2.75× faster |
| integer greater | 3 elements, int64 | 277.8 | 101.1 | 2.75× faster |
| greater equal | 3 elements | 267.0 | 97.1 | 2.75× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,300.0 | 1,200.0 | 2.75× faster |
| Output reuse: floor divide | 512 × 3, float64 | 7,525.7 | 2,736.2 | 2.75× faster |
| diagonal | 1 × 3 | 526.5 | 191.3 | 2.75× faster |
| integer not equal | 3 elements, int64 | 261.8 | 95.1 | 2.75× faster |
| integer add | 3 elements, int64 | 264.5 | 95.9 | 2.76× faster |
| Column-major output: less | 128 × 256, float64, transposed | 6,667.8 | 2,417.4 | 2.76× faster |
| diagonal | 32 × 32 | 530.0 | 192.0 | 2.76× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,700.0 | 4,600.0 | 2.76× faster |
| 2D vector negation | pre-existing rows | 255.4 | 92.5 | 2.76× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 675.0 | 243.8 | 2.77× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 673.0 | 243.0 | 2.77× faster |
| integer operator.absolute | 3 elements, int64 | 267.3 | 96.4 | 2.77× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 579.7 | 209.0 | 2.77× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,165.0 | 420.0 | 2.77× faster |
| Column-major output: equal | 128 × 256, float64, transposed | 6,652.3 | 2,392.7 | 2.78× faster |
| left shift | 3 elements | 263.3 | 94.7 | 2.78× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,400.0 | 4,100.0 | 2.78× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,200.0 | 1,150.0 | 2.78× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 676.2 | 243.0 | 2.78× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 702.7 | 252.5 | 2.78× faster |
| arange | 3 elements | 322.4 | 115.7 | 2.79× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 664.1 | 238.3 | 2.79× faster |
| bincount | 64 × 64, flattened, stepped float64 weights | 8,184.2 | 2,936.5 | 2.79× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,472.7 | 887.1 | 2.79× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 703.3 | 252.2 | 2.79× faster |
| bitwise xor | 3 elements | 260.8 | 93.5 | 2.79× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 428.2 | 153.5 | 2.79× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 711.0 | 254.8 | 2.79× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 705.5 | 252.7 | 2.79× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 591.4 | 211.7 | 2.79× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,400.8 | 859.4 | 2.79× faster |
| Arguments: unique equal nan | 512 elements | 7,320.0 | 2,620.0 | 2.79× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 664.8 | 237.9 | 2.79× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 2,399.6 | 857.4 | 2.80× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,400.0 | 500.0 | 2.80× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,600.0 | 4,500.0 | 2.80× faster |
| eye | 2 × 2 | 770.0 | 274.8 | 2.80× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,500.0 | 4,100.0 | 2.80× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 730.9 | 260.5 | 2.81× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 679.7 | 242.2 | 2.81× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,420.7 | 860.9 | 2.81× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,100.0 | 4,300.0 | 2.81× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,433.2 | 864.5 | 2.81× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 2,401.2 | 853.1 | 2.81× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 673.0 | 239.1 | 2.81× faster |
| equal | 3 elements | 281.0 | 99.8 | 2.82× faster |
| greater | 3 elements | 267.6 | 95.0 | 2.82× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,553.9 | 906.3 | 2.82× faster |
| Strided predicates: isinf | 256 × 128, float64, fully reversed | 5,322.8 | 1,887.8 | 2.82× faster |
| Typed indices: take | 1,024 indices, int64 matrix, reversed 3D int64 indices | 2,265.0 | 803.3 | 2.82× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 674.6 | 239.1 | 2.82× faster |
| integer operator.invert | 1,024 elements, int64 | 534.1 | 189.3 | 2.82× faster |
| outer | 1,024 elements | 6,461.5 | 2,288.7 | 2.82× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,149.5 | 4,300.0 | 2.83× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,428.5 | 859.0 | 2.83× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 704.7 | 249.2 | 2.83× faster |
| Output reuse: sum | 512 × 3, float64 | 4,695.8 | 1,659.7 | 2.83× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,421.9 | 855.9 | 2.83× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,900.0 | 4,200.0 | 2.83× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,190.0 | 420.0 | 2.83× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,190.0 | 420.0 | 2.83× faster |
| Output reuse: isinf | 8 × 3, float64 | 220.5 | 77.8 | 2.83× faster |
| eye | 32 × 32 | 1,047.5 | 369.5 | 2.83× faster |
| bitwise or | 3 elements | 269.7 | 95.1 | 2.84× faster |
| less | 3 elements | 270.6 | 95.4 | 2.84× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 12,200.0 | 4,300.0 | 2.84× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,698.8 | 950.8 | 2.84× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,500.0 | 4,400.0 | 2.84× faster |
| right shift | 3 elements | 258.3 | 90.9 | 2.84× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 705.9 | 248.4 | 2.84× faster |
| bitwise and | 3 elements | 266.0 | 93.6 | 2.84× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,700.0 | 950.0 | 2.84× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,400.0 | 1,900.0 | 2.84× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,400.0 | 1,900.0 | 2.84× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,429.0 | 854.5 | 2.84× faster |
| remainder | 3 elements | 270.6 | 95.0 | 2.85× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 681.2 | 239.1 | 2.85× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 16,100.0 | 5,650.0 | 2.85× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,449.6 | 858.6 | 2.85× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,437.1 | 853.1 | 2.86× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,698.4 | 944.5 | 2.86× faster |
| squeeze | 1 × 3 | 238.8 | 83.5 | 2.86× faster |
| fmin.different | 3 elements | 247.5 | 86.5 | 2.86× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 2,480.1 | 865.6 | 2.87× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,641.7 | 1,268.5 | 2.87× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 667.6 | 232.4 | 2.87× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 673.8 | 234.4 | 2.87× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,449.5 | 1,200.0 | 2.87× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,599.5 | 1,600.0 | 2.87× faster |
| Array method: any | 3 elements | 734.8 | 255.5 | 2.88× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 13,250.0 | 4,600.0 | 2.88× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,100.0 | 4,200.0 | 2.88× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 673.0 | 233.6 | 2.88× faster |
| Arguments: reshape copy | 8 × 3, float64 | 791.2 | 274.5 | 2.88× faster |
| less equal | 3 elements | 271.1 | 94.0 | 2.88× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,019.2 | 700.0 | 2.88× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 676.2 | 234.4 | 2.88× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 710.2 | 246.1 | 2.89× faster |
| Output reuse: invert | 8 × 3, int64 | 205.5 | 71.2 | 2.89× faster |
| integer multiply | 3 elements, int64 | 263.1 | 91.1 | 2.89× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 13,000.0 | 4,500.0 | 2.89× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,584.8 | 894.5 | 2.89× faster |
| floor divide | 1,024 elements | 5,152.0 | 1,782.4 | 2.89× faster |
| Output reuse: trunc | 8 × 3, float64 | 206.7 | 71.5 | 2.89× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 965.6 | 334.0 | 2.89× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,583.6 | 893.0 | 2.89× faster |
| Output reuse: signbit | 8 × 3, float64 | 214.2 | 74.0 | 2.89× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 16,500.0 | 5,700.0 | 2.89× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 13,050.0 | 4,500.0 | 2.90× faster |
| Output reuse: floor | 8 × 3, float64 | 208.8 | 72.0 | 2.90× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,900.0 | 4,100.0 | 2.90× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,900.0 | 4,100.0 | 2.90× faster |
| Output reuse: isnan | 8 × 3, float64 | 220.8 | 76.0 | 2.91× faster |
| Output reuse: logical xor | 128 × 256, float64, column-major input and output | 19,644.2 | 6,753.1 | 2.91× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,200.0 | 1,100.0 | 2.91× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 1,100.0 | 2.91× faster |
| flip | 1,024 elements | 346.3 | 119.0 | 2.91× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,282.5 | 440.5 | 2.91× faster |
| flip | 3 elements | 346.5 | 119.0 | 2.91× faster |
| Output reuse: copysign | 512 × 3, float64 | 972.0 | 333.5 | 2.91× faster |
| count nonzero | 3 elements | 231.8 | 79.5 | 2.92× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,500.0 | 1,200.0 | 2.92× faster |
| 3D vector component-wise multiplication | pre-existing rows | 286.6 | 98.2 | 2.92× faster |
| Array method: min | 1,024 elements | 787.4 | 269.7 | 2.92× faster |
| Truth queries: count nonzero | 8 × 32 × 32, float64, stepped last axis, axis 0 | 8,298.0 | 2,839.8 | 2.92× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,140.0 | 390.0 | 2.92× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,000.0 | 4,100.0 | 2.93× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,000.0 | 4,100.0 | 2.93× faster |
| Output reuse: abs | 8 × 3, float64 | 219.7 | 75.0 | 2.93× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 682.8 | 232.8 | 2.93× faster |
| integer equal | 3 elements, int64 | 274.9 | 93.7 | 2.93× faster |
| vstack | 1,024 elements | 1,696.2 | 577.5 | 2.94× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 7,650.0 | 2,600.0 | 2.94× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,628.9 | 893.0 | 2.94× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 430.5 | 146.1 | 2.95× faster |
| Output reuse: negative | 8 × 3, float64 | 220.2 | 74.7 | 2.95× faster |
| intp | scalar 1,024 | 224.2 | 76.0 | 2.95× faster |
| Output reuse: isfinite | 8 × 3, float64 | 221.5 | 75.0 | 2.95× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 3,908.0 | 1,321.3 | 2.96× faster |
| frombuffer.offset | 1,024 elements | 420.2 | 142.0 | 2.96× faster |
| intp | scalar 3 | 214.7 | 72.5 | 2.96× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,850.0 | 1,300.0 | 2.96× faster |
| Column-major output: logical xor | 128 × 256, float64, transposed | 18,773.1 | 6,329.9 | 2.97× faster |
| Output reuse: rint | 8 × 3, float64 | 214.0 | 72.0 | 2.97× faster |
| isclose | 128 × 128, strided int64, broadcast column | 48,478.5 | 16,247.0 | 2.98× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 1,814.1 | 607.8 | 2.98× faster |
| ones | 1,024 elements | 847.0 | 283.1 | 2.99× faster |
| interp.periodic | 1,024 elements | 24,874.5 | 8,309.0 | 2.99× faster |
| Strided predicates: isnan | 8 × 16, float64, fully reversed | 390.7 | 130.3 | 3.00× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,400.0 | 800.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,400.0 | 800.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,400.0 | 800.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,400.0 | 800.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,400.0 | 800.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,400.0 | 800.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,700.0 | 900.0 | 3.00× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,693.4 | 897.7 | 3.00× faster |
| Output reuse: ceil | 8 × 3, float64 | 207.7 | 69.2 | 3.00× faster |
| int64 | scalar 1,024 | 215.7 | 71.7 | 3.01× faster |
| Output reuse: nanmax across strided rows | 512 × 64, float64, step -1 | 14,614.7 | 4,856.3 | 3.01× faster |
| Output reuse: nanmin across strided rows | 512 × 64, float64, step -1 | 15,354.8 | 5,094.0 | 3.01× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 404.4 | 134.1 | 3.02× faster |
| Array protocol: iter | 3 int64 elements | 465.8 | 154.3 | 3.02× faster |
| integer operator.greater | 3 elements, int64 | 282.7 | 93.6 | 3.02× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,160.9 | 714.8 | 3.02× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,270.0 | 420.0 | 3.02× faster |
| Array method: all | 1,024 elements | 873.5 | 288.8 | 3.02× faster |
| Strided predicates: signbit | 256 × 128, float64, fully reversed | 5,039.9 | 1,666.2 | 3.02× faster |
| Arguments: interp period | 512 elements | 9,875.0 | 3,260.0 | 3.03× faster |
| copy | 3 elements | 314.5 | 103.8 | 3.03× faster |
| Arguments: bincount weights | 512 elements | 970.0 | 320.0 | 3.03× faster |
| Array method: max | 3 elements | 404.3 | 133.3 | 3.03× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,550.0 | 1,500.0 | 3.03× faster |
| fliplr | 1,024 elements | 282.8 | 93.0 | 3.04× faster |
| Slice assignment | 64 × 48 × 8, int64 to float64, reversed middle axis | 11,923.0 | 3,920.3 | 3.04× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 7,300.0 | 2,400.0 | 3.04× faster |
| integer operator.less | 3 elements, int64 | 284.1 | 93.4 | 3.04× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,500.0 | 4,100.0 | 3.05× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,229.3 | 731.2 | 3.05× faster |
| integer operator.not equal | 3 elements, int64 | 286.0 | 93.8 | 3.05× faster |
| integer operator.equal | 3 elements, int64 | 286.4 | 93.8 | 3.05× faster |
| int64 | scalar 3 | 221.2 | 72.2 | 3.06× faster |
| Array method: min | 3 elements | 402.3 | 131.2 | 3.07× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,029.5 | 661.7 | 3.07× faster |
| Output reuse: nanmax along axis 0 | 8 × 33, float64, finite/NaN | 1,779.8 | 579.0 | 3.07× faster |
| random.randint | 1,024 elements | 8,763.5 | 2,850.5 | 3.07× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,300.0 | 4,000.0 | 3.08× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,000.0 | 1,300.0 | 3.08× faster |
| fliplr | 3 elements | 287.8 | 93.5 | 3.08× faster |
| 3D vector subtraction | pre-existing rows | 286.9 | 93.2 | 3.08× faster |
| vecdot | 3 elements | 422.8 | 137.3 | 3.08× faster |
| Strided predicates: isfinite | 8 × 16, float64, fully reversed | 406.3 | 131.8 | 3.08× faster |
| integer operator.power | 1,024 elements, int64 | 1,560.8 | 506.0 | 3.08× faster |
| normalize | 1,024 elements | 1,988.4 | 644.3 | 3.09× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 7,100.0 | 2,300.0 | 3.09× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 7,100.0 | 2,300.0 | 3.09× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,351.2 | 437.0 | 3.09× faster |
| sort | 3 elements, non-monotonic | 596.5 | 192.8 | 3.09× faster |
| 3D vector addition | pre-existing rows | 287.9 | 93.0 | 3.10× faster |
| frombuffer.offset | 3 elements | 423.5 | 136.8 | 3.10× faster |
| Output reuse: positive | 8 × 3, float64 | 223.0 | 72.0 | 3.10× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,500.0 | 5,000.0 | 3.10× faster |
| interp | 16 × 16, strided float64 queries, 2 samples | 1,487.2 | 479.3 | 3.10× faster |
| Strided predicates: signbit | 8 × 16, float64, fully reversed | 375.5 | 121.0 | 3.10× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 2,720.7 | 876.2 | 3.11× faster |
| 2D vector subtraction | pre-existing rows | 287.3 | 92.4 | 3.11× faster |
| integer operator.greater equal | 3 elements, int64 | 308.2 | 99.1 | 3.11× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D vector component-wise multiplication | pre-existing rows | 288.5 | 92.7 | 3.11× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,050.0 | 1,300.0 | 3.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,357.2 | 434.0 | 3.13× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,034.8 | 650.4 | 3.13× faster |
| Output reuse: fmax | 8 × 3, float64 | 346.0 | 110.5 | 3.13× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 1,839.1 | 586.7 | 3.13× faster |
| trace | 32 × 32 | 761.7 | 242.5 | 3.14× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,600.0 | 2,100.0 | 3.14× faster |
| Arguments: take clip | 512 × 3, float64 | 1,950.0 | 620.0 | 3.15× faster |
| Strided predicates: isinf | 8 × 16, float64, fully reversed | 413.7 | 131.2 | 3.15× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 16,400.0 | 5,200.0 | 3.15× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 2,020.0 | 640.0 | 3.16× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,000.0 | 1,900.0 | 3.16× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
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
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| in-place floor divide | 1,024 elements | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 599.9 | 3.17× faster |
| count nonzero | 1,024 elements | 513.2 | 162.0 | 3.17× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 705.5 | 222.7 | 3.17× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,550.0 | 4,900.0 | 3.17× faster |
| 2D vector addition | pre-existing rows | 293.6 | 92.4 | 3.18× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 7,000.0 | 2,200.0 | 3.18× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 7,000.0 | 2,200.0 | 3.18× faster |
| Output reuse: hypot | 8 × 3, float64 | 409.0 | 128.5 | 3.18× faster |
| Output reuse: fmin | 8 × 3, float64 | 344.5 | 108.2 | 3.18× faster |
| Output reuse: fabs | 8 × 3, float64 | 232.0 | 72.8 | 3.19× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,700.0 | 2,100.0 | 3.19× faster |
| arange | 1,024 elements | 658.2 | 206.1 | 3.19× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,370.1 | 428.6 | 3.20× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 712.1 | 222.7 | 3.20× faster |
| integer operator.less equal | 3 elements, int64 | 298.8 | 93.4 | 3.20× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 1,886.7 | 588.3 | 3.21× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,100.0 | 1,900.0 | 3.21× faster |
| sum | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 3,427.0 | 1,066.5 | 3.21× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,138.3 | 664.1 | 3.22× faster |
| Arguments: fromiter count | 512 Python integers | 7,515.0 | 2,330.0 | 3.23× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 2,704.3 | 837.5 | 3.23× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,200.0 | 1,300.0 | 3.23× faster |
| Truth queries: any | 8 × 32 × 32, float64, stepped last axis, all zeros | 4,988.5 | 1,538.5 | 3.24× faster |
| fromiter | 1,024 elements | 14,307.7 | 4,402.5 | 3.25× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,950.0 | 600.0 | 3.25× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,950.0 | 600.0 | 3.25× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,950.0 | 600.0 | 3.25× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,950.0 | 600.0 | 3.25× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,950.0 | 600.0 | 3.25× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 800.0 | 3.25× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,950.0 | 600.0 | 3.25× faster |
| integer power | 1,024 elements, int64 | 1,543.6 | 474.9 | 3.25× faster |
| array equal | 1,024 elements | 1,130.0 | 347.5 | 3.25× faster |
| random.rand | 3 elements | 445.5 | 137.0 | 3.25× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,300.0 | 4,700.0 | 3.26× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,119.5 | 343.7 | 3.26× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 680.1 | 208.6 | 3.26× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,500.0 | 2,300.0 | 3.26× faster |
| sum | 4 × 4 × 8 × 8, int64, strided axes (0, 2) | 3,384.0 | 1,037.7 | 3.26× faster |
| operator.right shift | 3 elements | 285.7 | 87.5 | 3.27× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,140.6 | 655.5 | 3.27× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 702.0 | 214.8 | 3.27× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,700.0 | 2,050.0 | 3.27× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,800.0 | 550.0 | 3.27× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,600.0 | 1,100.0 | 3.27× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,112.1 | 948.4 | 3.28× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,140.6 | 652.3 | 3.28× faster |
| trace | 1 × 3 | 768.0 | 234.0 | 3.28× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,988.7 | 910.5 | 3.28× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 705.1 | 214.8 | 3.28× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,550.0 | 2,300.0 | 3.28× faster |
| array equiv | 1,024 elements | 1,367.0 | 416.0 | 3.29× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 941.0 | 286.0 | 3.29× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,200.0 | 3,100.0 | 3.29× faster |
| operator.left shift | 3 elements | 292.6 | 88.9 | 3.29× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 1,972.3 | 599.2 | 3.29× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,900.0 | 2,400.0 | 3.29× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 850.0 | 3.29× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 850.0 | 3.29× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 850.0 | 3.29× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,832.8 | 859.4 | 3.30× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,600.1 | 2,000.0 | 3.30× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,117.6 | 944.5 | 3.30× faster |
| logical xor | 1,024 elements | 898.2 | 272.0 | 3.30× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,200.0 | 4,600.0 | 3.30× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,250.0 | 3,100.0 | 3.31× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,979.7 | 900.8 | 3.31× faster |
| Output reuse: copysign | 8 × 3, float64 | 337.7 | 102.0 | 3.31× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,119.9 | 941.8 | 3.31× faster |
| broadcast arrays | 1,024 elements | 935.0 | 282.2 | 3.31× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,300.0 | 1,900.0 | 3.32× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,077.7 | 626.6 | 3.32× faster |
| operator.xor | 3 elements | 290.3 | 87.5 | 3.32× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,848.8 | 858.6 | 3.32× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 1,904.3 | 573.8 | 3.32× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,383.6 | 715.6 | 3.33× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 2,971.9 | 892.2 | 3.33× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,000.0 | 900.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 900.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 8,000.0 | 2,400.0 | 3.33× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 7,000.0 | 2,100.0 | 3.33× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,855.9 | 855.9 | 3.34× faster |
| Order queries: argmax | 256 × 128 float64, axis 1 | 11,936.5 | 3,575.2 | 3.34× faster |
| broadcast arrays | 3 elements | 942.2 | 282.2 | 3.34× faster |
| 3D vector component-wise division | pre-existing rows | 298.6 | 89.4 | 3.34× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,350.0 | 1,900.0 | 3.34× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,350.0 | 1,900.0 | 3.34× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,240.0 | 670.0 | 3.34× faster |
| Array protocol: repr | 1,024 int64 elements | 19,252.0 | 5,755.6 | 3.34× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,349.5 | 1,000.0 | 3.35× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,700.0 | 2,000.0 | 3.35× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,700.0 | 2,000.0 | 3.35× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,222.7 | 961.7 | 3.35× faster |
| integer operator.multiply | 3 elements, int64 | 289.7 | 86.4 | 3.35× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,100.0 | 4,500.0 | 3.36× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 7,050.0 | 2,100.0 | 3.36× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,350.0 | 700.0 | 3.36× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,000.4 | 893.4 | 3.36× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,018.8 | 898.4 | 3.36× faster |
| variable-count repeat | 512 elements, int64, reversed | 11,100.0 | 3,300.0 | 3.36× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,200.0 | 950.0 | 3.37× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,400.0 | 1,900.0 | 3.37× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,011.3 | 893.7 | 3.37× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,218.4 | 954.7 | 3.37× faster |
| integer operator.bitwise or | 3 elements, int64 | 291.3 | 86.4 | 3.37× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 800.0 | 3.38× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 800.0 | 3.38× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 800.0 | 3.38× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 800.0 | 3.38× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 800.0 | 3.38× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 800.0 | 3.38× faster |
| integer operator.subtract | 3 elements, int64 | 291.5 | 86.1 | 3.39× faster |
| Strided predicates: signbit | 4 × 8 × 4, int64, reversed batches, stepped last axis | 536.2 | 158.3 | 3.39× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,893.7 | 853.9 | 3.39× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 500.0 | 3.40× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,700.0 | 500.0 | 3.40× faster |
| diff | 1,024 elements | 1,647.5 | 484.5 | 3.40× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 727.3 | 213.3 | 3.41× faster |
| integer operator.bitwise and | 3 elements, int64 | 309.3 | 90.6 | 3.41× faster |
| argsort | 16 × 64, int64, wide range, strided axis 0 | 5,086.0 | 1,487.5 | 3.42× faster |
| variable-count repeat | 512 elements, float64, reversed | 10,600.0 | 3,100.0 | 3.42× faster |
| ix  | 3 elements | 1,790.1 | 523.1 | 3.42× faster |
| integer pow | 1,024 elements, int64 | 1,632.2 | 476.6 | 3.42× faster |
| Strided predicates: isneginf | 256 × 128, float64, fully reversed | 11,848.7 | 3,459.6 | 3.42× faster |
| integer operator.add | 3 elements, int64 | 293.6 | 85.7 | 3.43× faster |
| matmul | 3 elements | 492.4 | 143.7 | 3.43× faster |
| random.rand | 1,024 elements | 3,869.5 | 1,129.0 | 3.43× faster |
| cumprod | 1,024 elements | 4,512.1 | 1,316.2 | 3.43× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,200.0 | 2,100.0 | 3.43× faster |
| Output reuse: remainder | 512 × 3, float64 | 7,447.5 | 2,171.0 | 3.43× faster |
| integer mod | 1,024 elements, int64 | 1,680.8 | 489.8 | 3.43× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,100.0 | 4,400.0 | 3.43× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,100.0 | 320.0 | 3.44× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,100.0 | 900.0 | 3.44× faster |
| Output reuse: sqrt | 4 × 512 × 8, stepped int64 input and float64 output | 10,959.1 | 3,181.4 | 3.44× faster |
| flatnonzero | 3 elements | 752.8 | 218.5 | 3.45× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 733.6 | 212.9 | 3.45× faster |
| linspace: dtype=float64 | 512 samples | 3,620.0 | 1,050.0 | 3.45× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 550.0 | 3.45× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 539.4 | 156.1 | 3.46× faster |
| Output reuse: add | 8 × 3, float64 | 368.7 | 106.7 | 3.46× faster |
| Output reuse: nanmin across rows | 512 × 64, float64 | 11,818.0 | 3,413.5 | 3.46× faster |
| integer remainder | 1,024 elements, int64 | 1,684.4 | 486.5 | 3.46× faster |
| array equiv | 3 elements | 1,057.7 | 305.3 | 3.46× faster |
| inner | 4,096 values per vector, 8 × 8 Boolean inner products | 881.2 | 254.2 | 3.47× faster |
| bincount | 16 × 16, flattened, stepped float64 weights | 969.0 | 279.5 | 3.47× faster |
| Output reuse: logical not | 512 × 3, float64 | 910.3 | 262.5 | 3.47× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,300.0 | 950.0 | 3.47× faster |
| logical not | 1,024 elements | 748.4 | 215.3 | 3.48× faster |
| Order queries: searchsorted | 64 float64 values, 4 × 4 queries, strided | 884.7 | 254.3 | 3.48× faster |
| vstack | 3 elements | 1,283.2 | 368.8 | 3.48× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,270.0 | 650.0 | 3.49× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 800.0 | 3.50× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 800.0 | 3.50× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 800.0 | 3.50× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,750.0 | 500.0 | 3.50× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,300.0 | 1,800.0 | 3.50× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,750.0 | 499.9 | 3.50× faster |
| ix  | 1,024 elements | 1,805.6 | 515.6 | 3.50× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,565.7 | 446.7 | 3.51× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,020.0 | 290.0 | 3.52× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,571.9 | 731.2 | 3.52× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 553.8 | 157.2 | 3.52× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,700.0 | 1,900.0 | 3.53× faster |
| isclose | 128 × 128, strided float64, broadcast column | 47,176.3 | 13,356.0 | 3.53× faster |
| take | 1,024 elements | 1,346.0 | 380.7 | 3.54× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,950.0 | 550.0 | 3.55× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,200.0 | 899.9 | 3.56× faster |
| Output reuse: divide | 8 × 3, float64 | 358.5 | 100.8 | 3.56× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 564.1 | 158.6 | 3.56× faster |
| positive | 1,024 elements | 685.4 | 192.6 | 3.56× faster |
| Array method: prod | 1,024 elements | 1,717.5 | 482.5 | 3.56× faster |
| Array method: any | 1,024 elements | 912.5 | 256.2 | 3.56× faster |
| random.uniform | 1,024 elements | 4,884.8 | 1,371.0 | 3.56× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 549.3 | 154.1 | 3.56× faster |
| diff | 3 elements | 1,407.7 | 394.5 | 3.57× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,693.7 | 474.4 | 3.57× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 559.5 | 156.7 | 3.57× faster |
| 2D repeat, axis 0 | 8 × 12, count 2 | 694.5 | 194.5 | 3.57× faster |
| mod | 1,024 elements | 4,934.0 | 1,380.4 | 3.57× faster |
| Output reuse: nanmax across rows | 512 × 64, float64 | 11,914.3 | 3,332.8 | 3.57× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 2,974.6 | 831.6 | 3.58× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,378.1 | 664.8 | 3.58× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,400.0 | 950.0 | 3.58× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,150.0 | 600.0 | 3.58× faster |
| Output reuse: invert | 4 × 512 × 8, reversed bool input and stepped output | 10,851.5 | 3,025.5 | 3.59× faster |
| remainder | 1,024 elements | 4,946.8 | 1,378.3 | 3.59× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,382.0 | 663.2 | 3.59× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 565.6 | 157.4 | 3.59× faster |
| squared length | 128 values, packed bool | 197.0 | 54.8 | 3.59× faster |
| argsort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 4,825.3 | 1,342.0 | 3.60× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 500.0 | 3.60× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,800.0 | 500.0 | 3.60× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 500.0 | 3.60× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,800.0 | 500.0 | 3.60× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,800.0 | 500.0 | 3.60× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,200.0 | 2,000.0 | 3.60× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,200.0 | 2,000.0 | 3.60× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,800.0 | 499.9 | 3.60× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 571.1 | 158.6 | 3.60× faster |
| clip | 16 × 16, int64, broadcast array bounds | 2,117.0 | 587.8 | 3.60× faster |
| 3D vector addition | indexed row, tuple as left operand | 570.8 | 158.4 | 3.60× faster |
| allclose | 128 × 128, strided float64, broadcast column | 50,847.8 | 14,105.8 | 3.60× faster |
| argmax | 1,024 elements | 1,124.7 | 312.0 | 3.60× faster |
| Overlapping slice assignment | 128 × 31, stepped int64 | 3,082.0 | 854.7 | 3.61× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,765.6 | 1,319.5 | 3.61× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,526.2 | 1,252.0 | 3.62× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,955.0 | 540.0 | 3.62× faster |
| ones like | 1,024 elements | 1,040.5 | 287.3 | 3.62× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, row-major output | 473.5 | 130.7 | 3.62× faster |
| identity | 32 × 32 | 1,460.5 | 403.0 | 3.62× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, stepped int64 indices | 5,362.2 | 1,477.0 | 3.63× faster |
| inner | 64 values per vector, 8 × 8 Boolean inner products | 891.3 | 245.3 | 3.63× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 575.2 | 158.2 | 3.64× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,000.0 | 1,100.0 | 3.64× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,000.0 | 1,100.0 | 3.64× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,000.0 | 1,100.0 | 3.64× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,000.0 | 1,100.0 | 3.64× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 2,548.4 | 700.8 | 3.64× faster |
| Output reuse: right shift | 512 × 3, int64 | 701.5 | 192.8 | 3.64× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,163.7 | 594.5 | 3.64× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 572.2 | 157.1 | 3.64× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,323.0 | 363.0 | 3.64× faster |
| array equal | 3 elements | 867.8 | 238.0 | 3.65× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,650.0 | 1,000.0 | 3.65× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 576.6 | 157.8 | 3.65× faster |
| dot | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 26,021.3 | 7,109.8 | 3.66× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,023.0 | 825.0 | 3.66× faster |
| Output reuse: left shift | 512 × 3, int64 | 709.3 | 193.5 | 3.67× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,525.0 | 688.7 | 3.67× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 600.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,300.0 | 900.0 | 3.67× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,300.0 | 900.0 | 3.67× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,200.0 | 600.0 | 3.67× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,200.0 | 600.0 | 3.67× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,200.0 | 600.0 | 3.67× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,200.0 | 600.0 | 3.67× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,200.0 | 600.0 | 3.67× faster |
| 2D repeat, axis 1 | 48 × 64, count 2 | 4,638.7 | 1,264.0 | 3.67× faster |
| ravel multi index | 3 elements | 643.0 | 175.2 | 3.67× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,350.0 | 2,000.0 | 3.67× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 568.7 | 154.7 | 3.68× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 1,848.0 | 500.8 | 3.69× faster |
| Arguments: index range | 512 × 3, float64 | 17,140.0 | 4,640.0 | 3.69× faster |
| squared length | 16,384 values, packed bool | 804.0 | 217.5 | 3.70× faster |
| Order queries: argmax | 8 × 16 float64, axis 1 | 782.2 | 211.5 | 3.70× faster |
| Output reuse: mean | 512 × 3, float64 | 6,050.8 | 1,636.0 | 3.70× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,700.0 | 1,000.0 | 3.70× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,850.0 | 500.0 | 3.70× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,850.0 | 500.0 | 3.70× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,700.0 | 1,000.0 | 3.70× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,850.0 | 499.9 | 3.70× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,740.0 | 1,550.0 | 3.70× faster |
| Output reuse: positive | 512 × 3, float64 | 782.5 | 211.3 | 3.70× faster |
| stack | 1,024 elements | 1,856.9 | 501.2 | 3.70× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 552.1 | 149.0 | 3.71× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,300.0 | 1,700.0 | 3.71× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 582.0 | 157.0 | 3.71× faster |
| 2D vector addition | indexed row, tuple as right operand | 557.2 | 150.3 | 3.71× faster |
| Arguments: take clip | 8 × 3, float64 | 793.5 | 214.0 | 3.71× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,150.0 | 849.5 | 3.71× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,930.0 | 520.0 | 3.71× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 555.8 | 149.7 | 3.71× faster |
| divmod | 3 elements | 595.9 | 160.5 | 3.71× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 1,822.3 | 490.6 | 3.71× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,032.8 | 277.5 | 3.72× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,350.0 | 900.0 | 3.72× faster |
| Output reuse: hypot | 512 × 3, float64 | 4,975.0 | 1,335.5 | 3.73× faster |
| Output reuse: multiply | 8 × 3, float64 | 361.5 | 97.0 | 3.73× faster |
| count nonzero | 16,384 values, packed bool | 805.3 | 216.0 | 3.73× faster |
| dot | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 23,237.5 | 6,222.2 | 3.73× faster |
| Output reuse: subtract | 8 × 3, float64 | 363.5 | 97.3 | 3.74× faster |
| 2D vector addition | indexed row, tuple as left operand | 586.7 | 157.0 | 3.74× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 648.0 | 173.4 | 3.74× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 646.9 | 173.0 | 3.74× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 977.3 | 261.0 | 3.74× faster |
| Output reuse: minimum | 8 × 3, float64 | 347.0 | 92.5 | 3.75× faster |
| Output reuse: maximum | 8 × 3, float64 | 347.8 | 92.7 | 3.75× faster |
| rollaxis | 16 × 64 | 505.0 | 134.5 | 3.75× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,220.0 | 590.0 | 3.76× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,200.0 | 850.0 | 3.76× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 2,000.0 | 530.0 | 3.77× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 640.2 | 169.5 | 3.78× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,400.0 | 900.0 | 3.78× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,400.0 | 900.0 | 3.78× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,400.0 | 900.0 | 3.78× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,400.0 | 900.0 | 3.78× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,400.0 | 900.0 | 3.78× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 646.5 | 171.1 | 3.78× faster |
| Output reuse: nanmax | 512 × 3, float64 | 9,014.5 | 2,383.2 | 3.78× faster |
| integer divide | 3 elements, int64 | 548.5 | 144.8 | 3.79× faster |
| dot | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 175,948.7 | 46,411.7 | 3.79× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,550.0 | 1,200.0 | 3.79× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,550.0 | 1,200.0 | 3.79× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 2,664.1 | 702.0 | 3.80× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| Column-major output: logical not | 128 × 256, float64, transposed | 13,519.7 | 3,555.3 | 3.80× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 748.8 | 196.9 | 3.80× faster |
| inner | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 187,636.2 | 49,339.0 | 3.80× faster |
| ravel multi index | 64 × 64, broadcast, per-axis modes | 22,498.7 | 5,910.5 | 3.81× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 657.8 | 172.7 | 3.81× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 693.4 | 182.0 | 3.81× faster |
| rollaxis | 1 × 3 | 510.7 | 134.0 | 3.81× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 548.0 | 143.7 | 3.81× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,100.0 | 550.0 | 3.82× faster |
| Output reuse: logical not | 128 × 256, float64, column-major input and output | 13,532.7 | 3,544.2 | 3.82× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 981.5 | 257.0 | 3.82× faster |
| Strided predicates: isfinite | 4 × 8 × 4, int64, reversed batches, stepped last axis | 452.0 | 118.3 | 3.82× faster |
| vecdot | 4,096 values per vector, stepped bool vectors, first pair true | 399.5 | 104.5 | 3.82× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 651.2 | 170.3 | 3.82× faster |
| integer true divide | 3 elements, int64 | 550.5 | 143.9 | 3.83× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 574.1 | 150.0 | 3.83× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 650.0 | 169.5 | 3.83× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 567.3 | 147.9 | 3.84× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,340.0 | 610.0 | 3.84× faster |
| 3D vector addition | indexed row, tuple as right operand | 573.1 | 149.0 | 3.85× faster |
| inner | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 22,498.8 | 5,842.5 | 3.85× faster |
| linspace: retstep=True | 512 samples | 3,370.0 | 875.0 | 3.85× faster |
| matmul | 1,024 elements | 914.8 | 237.4 | 3.85× faster |
| Array method: sum | 1,024 elements | 605.1 | 156.9 | 3.86× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,785.0 | 1,240.0 | 3.86× faster |
| identity | 2 × 2 | 1,134.3 | 293.7 | 3.86× faster |
| vecdot | 64 values per vector, stepped bool vectors, first pair true | 405.5 | 104.8 | 3.87× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,362.1 | 868.7 | 3.87× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,371.9 | 869.9 | 3.88× faster |
| Arguments: clip bounds | 512 × 3, float64 | 1,900.0 | 490.0 | 3.88× faster |
| linspace: dtype=bool | 512 samples | 3,920.0 | 1,010.0 | 3.88× faster |
| linspace: dtype=int64 | 512 samples | 4,350.0 | 1,120.0 | 3.88× faster |
| Order queries: searchsorted | 4,096 int64 values, 32 × 32 queries, strided | 10,481.5 | 2,698.5 | 3.88× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,500.0 | 900.0 | 3.89× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,500.0 | 900.0 | 3.89× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 644.5 | 165.6 | 3.89× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 763.7 | 196.1 | 3.89× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 1,746.9 | 448.4 | 3.90× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 587.0 | 150.6 | 3.90× faster |
| vecdot | 1,024 elements | 859.0 | 219.7 | 3.91× faster |
| Output reuse: nanmin along axis 0 | 8 × 33, float64, finite/NaN | 1,695.3 | 433.2 | 3.91× faster |
| Broadcast assignment | 4 × 8 × 32 × 2, stepped float64 | 3,265.7 | 833.8 | 3.92× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 713.3 | 182.0 | 3.92× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,059.4 | 525.4 | 3.92× faster |
| rad2deg | 1,024 elements | 1,237.9 | 315.2 | 3.93× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,078.1 | 528.9 | 3.93× faster |
| Order queries: searchsorted | 64 int64 values, 4 × 4 queries, strided | 852.0 | 216.8 | 3.93× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 720.3 | 182.8 | 3.94× faster |
| where | 1,024 elements | 1,126.9 | 285.5 | 3.95× faster |
| linalg.norm | 1,024 elements | 1,318.9 | 333.2 | 3.96× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 465.9 | 117.6 | 3.96× faster |
| Arguments: take wrap | 8 × 3, float64 | 809.3 | 204.0 | 3.97× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,190.0 | 1,800.0 | 3.99× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,600.0 | 900.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,800.0 | 1,200.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,400.0 | 600.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| in-place mod | 1,024 elements | 2,400.0 | 600.0 | 4.00× faster |
| Arguments: searchsorted right | 512 elements | 840.0 | 210.0 | 4.00× faster |
| count nonzero | 128 values, packed bool | 196.5 | 49.0 | 4.01× faster |
| sort | 16 × 64, bool, strided axis 0 | 12,558.3 | 3,131.5 | 4.01× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,628.9 | 655.5 | 4.01× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 1,757.0 | 437.9 | 4.01× faster |
| integer operator.matmul | 3 elements, int64 | 504.7 | 125.7 | 4.02× faster |
| linalg.norm | 8 × 6, float64, ord='nuc' | 10,723.5 | 2,668.8 | 4.02× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,118.2 | 278.0 | 4.02× faster |
| squared distance | 1,024 elements | 1,368.4 | 339.3 | 4.03× faster |
| Truth queries: count nonzero | 512 × 64, float64, packed, axis 0 | 16,994.7 | 4,196.3 | 4.05× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 843.3 | 208.2 | 4.05× faster |
| hstack | 1,024 elements | 1,430.4 | 351.7 | 4.07× faster |
| interp.unordered | 3 elements | 562.3 | 138.0 | 4.07× faster |
| Arguments: ones like shape | 8 × 3, float64 | 873.2 | 214.3 | 4.07× faster |
| Arguments: full like shape | 8 × 3, float64 | 860.7 | 211.0 | 4.08× faster |
| 2D vector addition | existing row, tuple as right operand | 476.0 | 116.4 | 4.09× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,165.0 | 1,260.0 | 4.10× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,170.0 | 1,260.0 | 4.10× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,700.0 | 899.9 | 4.11× faster |
| broadcast shapes | 3 elements | 916.0 | 222.7 | 4.11× faster |
| Output reuse: sum Boolean rows | 512 × 64, bool | 12,099.5 | 2,939.0 | 4.12× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,500.0 | 850.0 | 4.12× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,655.0 | 401.5 | 4.12× faster |
| Output reuse: cumsum | 512 × 32, float64, reversed, flattened | 60,804.5 | 14,744.3 | 4.12× faster |
| radians | 1,024 elements | 1,248.8 | 302.6 | 4.13× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 488.4 | 118.3 | 4.13× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 764.8 | 185.2 | 4.13× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,100.0 | 750.0 | 4.13× faster |
| where | 3 elements | 540.8 | 130.8 | 4.13× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,680.0 | 890.0 | 4.13× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 2,885.2 | 694.9 | 4.15× faster |
| argsort | 16 × 64, bool, strided axis 0 | 14,360.0 | 3,457.0 | 4.15× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,640.0 | 875.0 | 4.16× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 2,894.1 | 695.3 | 4.16× faster |
| dot | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 209,048.0 | 50,220.5 | 4.16× faster |
| full like | 3 elements | 634.8 | 152.5 | 4.16× faster |
| repeat | 1,024 elements | 1,916.3 | 460.0 | 4.17× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,550.0 | 850.0 | 4.18× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 744.5 | 178.1 | 4.18× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 550.0 | 4.18× faster |
| squared length | 128 values, stepped bool | 223.2 | 53.3 | 4.19× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 494.9 | 117.9 | 4.20× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,100.0 | 500.0 | 4.20× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 500.0 | 4.20× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 471.4 | 112.2 | 4.20× faster |
| meshgrid | two 32-element vectors | 7,972.0 | 1,894.3 | 4.21× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,480.5 | 589.1 | 4.21× faster |
| interp | 3 elements | 566.8 | 134.5 | 4.21× faster |
| 2D vector subtraction | existing row, tuple as left operand | 471.3 | 111.8 | 4.22× faster |
| full | 3 elements | 490.7 | 116.3 | 4.22× faster |
| broadcast shapes | 1,024 elements | 904.5 | 213.8 | 4.23× faster |
| integer operator.true divide | 3 elements, int64 | 602.5 | 142.4 | 4.23× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 495.9 | 117.1 | 4.23× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 764.8 | 180.5 | 4.24× faster |
| Output reuse: not equal | 8 × 3, float64 | 352.0 | 83.0 | 4.24× faster |
| degrees | 1,024 elements | 1,297.4 | 305.7 | 4.24× faster |
| operator.matmul | 3 elements | 465.8 | 109.7 | 4.25× faster |
| mean | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 4,440.5 | 1,045.7 | 4.25× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,400.0 | 800.0 | 4.25× faster |
| cumsum | 1,024 elements | 4,453.5 | 1,047.5 | 4.25× faster |
| 3D vector addition | existing row, tuple as right operand | 494.2 | 116.0 | 4.26× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 476.0 | 111.7 | 4.26× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 5,550.0 | 1,300.0 | 4.27× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,700.0 | 1,100.0 | 4.27× faster |
| 2D vector subtraction | existing row, tuple as right operand | 473.2 | 110.4 | 4.29× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 780.5 | 181.6 | 4.30× faster |
| unique: multidimensional input | 128 × 8 × 4, strided int64, all options | 106,070.7 | 24,674.2 | 4.30× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,150.0 | 500.0 | 4.30× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,765.0 | 410.0 | 4.30× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 769.1 | 178.1 | 4.32× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,309.8 | 766.4 | 4.32× faster |
| Output reuse: greater | 8 × 3, float64 | 351.5 | 81.3 | 4.32× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 781.3 | 180.5 | 4.33× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 481.8 | 111.3 | 4.33× faster |
| Output reuse: equal | 8 × 3, float64 | 349.5 | 80.7 | 4.33× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,200.0 | 1,200.0 | 4.33× faster |
| indices | 32 × 32 | 2,413.8 | 557.0 | 4.33× faster |
| Output reuse: less | 8 × 3, float64 | 349.2 | 80.5 | 4.34× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 820.3 | 189.1 | 4.34× faster |
| inner | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 26,081.0 | 6,004.0 | 4.34× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 196.9 | 45.3 | 4.35× faster |
| Slice assignment | 4 × 4 × 8, int64 to float64, reversed middle axis | 303.7 | 69.7 | 4.36× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,800.0 | 1,100.0 | 4.36× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 746.9 | 171.1 | 4.37× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,500.0 | 800.0 | 4.38× faster |
| Output reuse: greater equal | 8 × 3, float64 | 350.2 | 80.0 | 4.38× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 25,885.0 | 5,910.0 | 4.38× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 206.2 | 46.9 | 4.40× faster |
| 3D vector subtraction | existing row, tuple as left operand | 491.8 | 111.8 | 4.40× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 490.1 | 111.3 | 4.40× faster |
| array | 1,024 elements | 18,461.0 | 4,190.1 | 4.41× faster |
| Array method: sum | 3 elements | 425.9 | 96.5 | 4.41× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 793.4 | 179.7 | 4.42× faster |
| Output reuse: less equal | 8 × 3, float64 | 353.3 | 80.0 | 4.42× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,165.0 | 490.0 | 4.42× faster |
| Output reuse: amax | 512 × 3, float64 | 8,536.0 | 1,927.5 | 4.43× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,142.6 | 707.8 | 4.44× faster |
| 3D vector subtraction | existing row, tuple as right operand | 492.0 | 110.5 | 4.45× faster |
| integer divide | 1,024 elements, int64 | 1,352.8 | 303.8 | 4.45× faster |
| sort | 16 × 64, int64, wide range, strided axis 0 | 5,101.2 | 1,145.0 | 4.46× faster |
| repeat | 3 elements | 628.7 | 141.0 | 4.46× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 767.6 | 171.9 | 4.47× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,425.0 | 990.0 | 4.47× faster |
| integer true divide | 1,024 elements, int64 | 1,352.0 | 302.1 | 4.48× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 203.1 | 45.3 | 4.48× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 203.1 | 45.3 | 4.48× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 768.0 | 171.1 | 4.49× faster |
| deg2rad | 1,024 elements | 1,297.0 | 288.7 | 4.49× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,600.0 | 800.0 | 4.50× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 22,500.0 | 5,000.0 | 4.50× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,531.7 | 340.0 | 4.51× faster |
| argsort | 16 × 64, finite float64, strided axis 0 | 6,903.5 | 1,531.0 | 4.51× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 775.4 | 171.9 | 4.51× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,229.3 | 715.6 | 4.51× faster |
| around | 1,024 elements | 908.0 | 201.2 | 4.51× faster |
| zeros like: dtype=bool | 8 elements | 835.0 | 185.0 | 4.51× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 204.7 | 45.3 | 4.52× faster |
| 2D vector addition | existing row, tuple as left operand | 504.3 | 111.4 | 4.53× faster |
| 3D vector addition | existing row, tuple as left operand | 507.0 | 111.5 | 4.55× faster |
| sort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 4,929.0 | 1,083.2 | 4.55× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,140.0 | 470.0 | 4.55× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,199.5 | 700.0 | 4.57× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,977.2 | 868.7 | 4.58× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,777.3 | 824.2 | 4.58× faster |
| linspace: endpoint=False | 512 samples | 3,210.0 | 700.0 | 4.59× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 11,450.8 | 2,496.9 | 4.59× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 11,453.1 | 2,496.9 | 4.59× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,790.0 | 390.0 | 4.59× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,300.0 | 500.0 | 4.60× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,300.0 | 500.0 | 4.60× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,240.0 | 485.0 | 4.62× faster |
| argsort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 51,970.0 | 11,240.3 | 4.62× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,700.0 | 800.0 | 4.62× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,700.0 | 800.0 | 4.62× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,965.0 | 640.0 | 4.63× faster |
| Output reuse: round | 512 × 3, float64 | 873.5 | 188.5 | 4.63× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,100.0 | 1,100.0 | 4.64× faster |
| zeros like: dtype=int | 8 elements | 835.0 | 180.0 | 4.64× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 27,115.0 | 5,835.0 | 4.65× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,840.0 | 610.0 | 4.66× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,677.3 | 789.8 | 4.66× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 894.9 | 192.2 | 4.66× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 11,641.0 | 2,498.0 | 4.66× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,800.0 | 600.0 | 4.67× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,800.0 | 600.0 | 4.67× faster |
| zeros like: dtype=bool | 512 elements | 890.0 | 190.0 | 4.68× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,700.0 | 1,000.0 | 4.70× faster |
| ptp | 1,024 elements | 1,616.5 | 343.2 | 4.71× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 11,819.1 | 2,507.8 | 4.71× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,381.7 | 292.9 | 4.72× faster |
| hypot | 1,024 elements | 4,375.2 | 927.2 | 4.72× faster |
| Arguments: index range | 8 × 3, float64 | 1,440.0 | 305.0 | 4.72× faster |
| stack | 3 elements | 1,339.4 | 283.4 | 4.73× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 3,795.7 | 803.1 | 4.73× faster |
| all | 1,024 elements | 1,471.5 | 311.2 | 4.73× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,454.7 | 518.7 | 4.73× faster |
| clip | 1,024 elements | 1,715.3 | 361.5 | 4.74× faster |
| sort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 46,075.5 | 9,705.7 | 4.75× faster |
| Output reuse: radians | 512 × 3, float64 | 1,633.3 | 344.0 | 4.75× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,800.0 | 800.0 | 4.75× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,140.0 | 450.0 | 4.76× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 767.6 | 161.3 | 4.76× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 29,315.0 | 6,150.0 | 4.77× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 767.2 | 160.9 | 4.77× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,457.8 | 305.2 | 4.78× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,725.0 | 360.0 | 4.79× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,400.0 | 500.0 | 4.80× faster |
| Arguments: searchsorted right | 8 elements | 758.7 | 158.0 | 4.80× faster |
| operator.matmul | 1,024 elements | 926.0 | 192.8 | 4.80× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,224.5 | 462.0 | 4.81× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,300.0 | 1,100.0 | 4.82× faster |
| Typed indices: repeat | 32 indices, int64 vector, strided int64 counts | 720.7 | 149.2 | 4.83× faster |
| argwhere | 1,024 elements | 3,571.0 | 739.0 | 4.83× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 7,250.0 | 1,500.0 | 4.83× faster |
| distance | 1,024 elements | 1,831.9 | 378.8 | 4.84× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 3,877.7 | 800.8 | 4.84× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 2,519.9 | 519.9 | 4.85× faster |
| Output reuse: prod | 512 × 3, float64 | 4,286.5 | 884.3 | 4.85× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 932.0 | 192.2 | 4.85× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,828.5 | 787.1 | 4.86× faster |
| zeros like: dtype=float | 8 elements | 830.0 | 170.0 | 4.88× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 30,390.0 | 6,220.0 | 4.89× faster |
| unique: multidimensional input | 8 × 8 × 4, strided int64, all options | 13,717.7 | 2,807.5 | 4.89× faster |
| unique with inverse indices | 512 elements, int64, reversed | 11,500.0 | 2,350.0 | 4.89× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 214.1 | 43.7 | 4.90× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 403.3 | 82.3 | 4.90× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 3,676.5 | 750.0 | 4.90× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,810.0 | 980.0 | 4.91× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,342.2 | 273.4 | 4.91× faster |
| Output reuse: stack | 8 × 3, float64 | 1,571.0 | 320.0 | 4.91× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,426.2 | 290.2 | 4.91× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 5,900.0 | 1,200.0 | 4.92× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,077.3 | 1,030.5 | 4.93× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 2,957.0 | 599.2 | 4.93× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, row-major output | 24,949.8 | 5,051.4 | 4.94× faster |
| unique: return index | 512 elements | 8,780.0 | 1,775.0 | 4.95× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,435.9 | 492.2 | 4.95× faster |
| Row scatter | 4 × 4 × 8, int64 to float64, reversed row indices | 687.2 | 138.8 | 4.95× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,706.0 | 344.5 | 4.95× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,200.0 | 1,050.0 | 4.95× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,860.0 | 375.0 | 4.96× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 344.8 | 69.5 | 4.96× faster |
| Strided predicates: isneginf | 128 × 256, float64, transposed, column-major output | 9,446.1 | 1,904.0 | 4.96× faster |
| broadcast to | 3 elements | 1,618.2 | 326.0 | 4.96× faster |
| argsort | 64 × 64, bool, strided axis 0 | 26,625.5 | 5,346.7 | 4.98× faster |
| broadcast to | 1,024 elements | 1,624.0 | 325.7 | 4.99× faster |
| inner | 3 elements | 477.7 | 95.8 | 4.99× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step -1 | 1,680.2 | 336.8 | 4.99× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 3,735.5 | 747.5 | 5.00× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 12,000.0 | 2,400.0 | 5.00× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,500.0 | 700.0 | 5.00× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,950.0 | 390.0 | 5.00× faster |
| moveaxis | 1 × 3 | 2,040.5 | 407.8 | 5.00× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,702.3 | 539.1 | 5.01× faster |
| 3D vector dot product | pre-existing rows | 390.5 | 77.8 | 5.02× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 404.5 | 80.5 | 5.02× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,294.5 | 655.5 | 5.03× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step -1 | 1,700.5 | 338.2 | 5.03× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 406.3 | 80.8 | 5.03× faster |
| moveaxis | 16 × 64 | 2,006.7 | 398.5 | 5.04× faster |
| 2D vector dot product | pre-existing rows | 389.3 | 77.1 | 5.05× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,476.2 | 490.2 | 5.05× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step 2 | 1,698.8 | 336.3 | 5.05× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,820.0 | 360.0 | 5.06× faster |
| prod | 1,024 elements | 2,222.0 | 439.5 | 5.06× faster |
| Output reuse: argmax | 8 × 3, float64 | 700.5 | 138.5 | 5.06× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,077.0 | 1,000.8 | 5.07× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,100.0 | 1,200.0 | 5.08× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,100.0 | 1,200.0 | 5.08× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,390.0 | 470.0 | 5.09× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 3,940.2 | 773.8 | 5.09× faster |
| round | 1,024 elements | 909.5 | 178.6 | 5.09× faster |
| zeros like: dtype=float | 512 elements | 1,020.0 | 200.0 | 5.10× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 2,951.6 | 577.3 | 5.11× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,123.0 | 1,000.8 | 5.12× faster |
| Truth queries: nonzero | 8 × 32 × 32, float64, reversed batches, stepped last axis | 34,836.5 | 6,800.5 | 5.12× faster |
| zeros like: dtype=int | 512 elements | 1,025.0 | 200.0 | 5.12× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,600.0 | 700.0 | 5.14× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,600.0 | 700.0 | 5.14× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,600.0 | 700.0 | 5.14× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 700.0 | 5.14× faster |
| bincount | 1,024 elements | 1,324.2 | 257.0 | 5.15× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 845.7 | 164.1 | 5.15× faster |
| Output reuse: argmin | 8 × 3, float64 | 710.5 | 137.7 | 5.16× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 890.2 | 172.5 | 5.16× faster |
| inner | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 205,831.5 | 39,825.7 | 5.17× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,342.6 | 259.4 | 5.18× faster |
| interp | 1,024 elements | 3,371.0 | 651.0 | 5.18× faster |
| Array protocol: reversed | 1,024 int64 elements | 26,066.5 | 5,032.2 | 5.18× faster |
| Array method: mean | 1,024 elements | 1,594.5 | 307.3 | 5.19× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step 2 | 1,918.2 | 369.3 | 5.19× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,870.0 | 360.0 | 5.19× faster |
| inner | 1,024 elements | 931.0 | 179.2 | 5.20× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 334.4 | 64.1 | 5.22× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,335.0 | 827.2 | 5.24× faster |
| Strided predicates: isposinf | 128 × 256, float64, transposed, column-major output | 10,283.7 | 1,956.7 | 5.26× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 763.7 | 145.3 | 5.26× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,080.0 | 205.0 | 5.27× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,334.4 | 253.1 | 5.27× faster |
| linalg.norm | 4 × 8, float64, ord=2.5 | 2,771.8 | 525.5 | 5.27× faster |
| Output reuse: left shift | 8 × 3, int64 | 402.2 | 76.2 | 5.28× faster |
| sort | 16 × 64, finite float64, strided axis 0 | 6,866.5 | 1,300.8 | 5.28× faster |
| Output reuse: right shift | 8 × 3, int64 | 402.5 | 76.2 | 5.28× faster |
| Array protocol: iter | 1,024 int64 elements | 27,534.0 | 5,209.8 | 5.29× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,700.0 | 700.0 | 5.29× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,700.0 | 700.0 | 5.29× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,565.6 | 296.1 | 5.29× faster |
| Output reuse: nansum | 512 × 3, float64 | 7,025.5 | 1,324.5 | 5.30× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,910.0 | 360.0 | 5.31× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,698.5 | 883.3 | 5.32× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 2,814.8 | 528.1 | 5.33× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,697.8 | 318.5 | 5.33× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,800.0 | 900.0 | 5.33× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,725.5 | 883.0 | 5.35× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 339.1 | 63.3 | 5.36× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,750.0 | 700.0 | 5.36× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,750.0 | 700.0 | 5.36× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,750.0 | 700.0 | 5.36× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,496.5 | 279.3 | 5.36× faster |
| Output reuse: logical not | 8 × 3, float64 | 459.0 | 85.5 | 5.37× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,426.2 | 265.6 | 5.37× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,571.5 | 664.8 | 5.37× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,300.0 | 800.0 | 5.38× faster |
| determinant | 32 × 32 | 6,643.0 | 1,235.6 | 5.38× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,164.4 | 588.3 | 5.38× faster |
| 2D vector cross product | pre-existing rows | 419.1 | 77.9 | 5.38× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 2,686.7 | 499.2 | 5.38× faster |
| Arguments: array split axis | 512 × 3, float64 | 4,095.0 | 760.0 | 5.39× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,700.0 | 500.0 | 5.40× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,468.0 | 271.1 | 5.41× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 2,537.9 | 468.4 | 5.42× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,723.0 | 318.0 | 5.42× faster |
| flatnonzero | 1,024 elements | 2,678.8 | 493.7 | 5.43× faster |
| nonzero | 1,024 elements | 2,332.3 | 429.0 | 5.44× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,161.7 | 581.2 | 5.44× faster |
| dot | 1,024 elements | 856.4 | 157.0 | 5.45× faster |
| linalg.det | 32 × 32 | 6,618.1 | 1,208.4 | 5.48× faster |
| 2D vector squared length | pre-existing rows | 418.5 | 76.3 | 5.48× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 600.0 | 5.50× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,850.0 | 700.0 | 5.50× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,400.0 | 800.0 | 5.50× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,017.0 | 1,633.3 | 5.52× faster |
| diagflat | 32 elements | 2,616.7 | 473.2 | 5.53× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,669.0 | 841.5 | 5.55× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,220.0 | 400.0 | 5.55× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,292.2 | 412.9 | 5.55× faster |
| 3D vector squared length | pre-existing rows | 421.1 | 75.8 | 5.56× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,639.5 | 654.5 | 5.56× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,900.0 | 700.0 | 5.57× faster |
| Output reuse: sum Boolean rows | 8 × 64, bool | 1,604.2 | 287.0 | 5.59× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 902.3 | 160.9 | 5.61× faster |
| array split | 1,024 elements | 4,477.0 | 797.5 | 5.61× faster |
| split | 1,024 elements | 4,936.5 | 876.2 | 5.63× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 903.9 | 160.2 | 5.64× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 2,550.4 | 451.6 | 5.65× faster |
| dot | 4,096 values per vector, stepped bool vectors, no shared true value | 7,036.5 | 1,242.8 | 5.66× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,555.0 | 450.0 | 5.68× faster |
| Truth queries: argwhere | 8 × 32 × 32, float64, reversed batches, stepped last axis | 35,700.7 | 6,280.5 | 5.68× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 9,068.3 | 1,595.3 | 5.68× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,585.5 | 454.0 | 5.69× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 971.1 | 170.3 | 5.70× faster |
| Arguments: array split axis | 8 × 3, float64 | 4,067.0 | 712.0 | 5.71× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 911.3 | 159.4 | 5.72× faster |
| squared length | 1,024 elements | 888.6 | 155.0 | 5.73× faster |
| dot | 3 elements | 423.0 | 73.7 | 5.74× faster |
| isneginf | 1,024 elements | 1,180.7 | 205.0 | 5.76× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,900.0 | 850.0 | 5.76× faster |
| Typed indices: take | 32 indices, transposed int64 matrix, wrap mode | 6,862.3 | 1,188.3 | 5.77× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,804.2 | 657.5 | 5.79× faster |
| 2D roll | 48 × 64, shifts (1, -1) | 6,709.3 | 1,156.2 | 5.80× faster |
| around | 3 elements | 707.0 | 121.8 | 5.80× faster |
| array split | 3 elements | 3,862.5 | 664.2 | 5.82× faster |
| meshgrid | two 3-element vectors | 7,259.5 | 1,246.3 | 5.82× faster |
| Output reuse: stack | 512 × 3, float64 | 4,690.2 | 805.0 | 5.83× faster |
| Array method: mean | 3 elements | 1,412.0 | 242.2 | 5.83× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,420.0 | 415.0 | 5.83× faster |
| Output reuse: logical and | 512 × 3, float64 | 1,738.7 | 297.7 | 5.84× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 365.6 | 62.5 | 5.85× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,100.0 | 700.0 | 5.86× faster |
| squared length | 3 elements | 449.7 | 76.5 | 5.88× faster |
| hstack | 3 elements | 987.8 | 168.0 | 5.88× faster |
| ravel multi index | 1,024 elements | 3,778.0 | 642.5 | 5.88× faster |
| split | 3 elements | 4,412.7 | 750.0 | 5.88× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 370.3 | 62.5 | 5.92× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,430.0 | 410.0 | 5.93× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,336.7 | 225.0 | 5.94× faster |
| isclose | 1,024 elements | 10,396.2 | 1,745.8 | 5.95× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,410.0 | 570.0 | 5.98× faster |
| take | 3 elements | 694.3 | 116.0 | 5.99× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,900.0 | 650.0 | 6.00× faster |
| Output reuse: var | 512 × 3, float64 | 15,037.0 | 2,485.8 | 6.05× faster |
| Output reuse: take | 512 × 3, float64 | 2,030.0 | 335.2 | 6.06× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 3,041.8 | 502.2 | 6.06× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,464.8 | 405.5 | 6.08× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 372.7 | 60.9 | 6.12× faster |
| Output reuse: std | 512 × 3, float64 | 15,102.8 | 2,463.7 | 6.13× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,262.3 | 205.5 | 6.14× faster |
| argmin | 1,024 elements | 1,073.0 | 174.5 | 6.15× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,700.0 | 600.0 | 6.17× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,110.0 | 180.0 | 6.17× faster |
| amax | 1,024 elements | 1,112.4 | 180.1 | 6.18× faster |
| unique: return index, return counts, return inverse | 512 elements | 17,300.0 | 2,800.0 | 6.18× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 899.6 | 145.3 | 6.19× faster |
| Broadcast assignment | 4 × 128 × 32 × 2, stepped float64 | 51,118.5 | 8,251.7 | 6.19× faster |
| expand dims | 1,024 elements | 1,178.8 | 190.2 | 6.20× faster |
| random.uniform | 3 elements | 1,145.0 | 184.7 | 6.20× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| expand dims | 3 elements | 1,188.0 | 191.0 | 6.22× faster |
| amin | 1,024 elements | 1,104.8 | 177.6 | 6.22× faster |
| Output reuse: nansum along axis 1 | 512 × 64, float64, finite/NaN | 30,244.5 | 4,854.5 | 6.23× faster |
| Arguments: var ddof | 512 × 3, float64 | 14,840.0 | 2,380.0 | 6.24× faster |
| Arguments: sort descending | 512 × 3, float64 | 7,015.0 | 1,120.0 | 6.26× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 909.0 | 144.5 | 6.29× faster |
| Arguments: std ddof | 512 × 3, float64 | 15,435.0 | 2,440.0 | 6.33× faster |
| searchsorted | 3 elements | 694.5 | 109.3 | 6.35× faster |
| Output reuse: amin | 512 × 3, float64 | 8,499.8 | 1,337.2 | 6.36× faster |
| argsort | 3 elements, non-monotonic | 887.8 | 139.5 | 6.36× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 378.1 | 59.4 | 6.37× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,810.0 | 440.0 | 6.39× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,340.0 | 835.0 | 6.40× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,877.7 | 918.8 | 6.40× faster |
| Arguments: var correction | 512 × 3, float64 | 14,825.0 | 2,315.0 | 6.40× faster |
| Arguments: std correction | 512 × 3, float64 | 15,250.0 | 2,380.0 | 6.41× faster |
| Arguments: var dtype | 512 × 3, float64 | 14,680.0 | 2,290.0 | 6.41× faster |
| Arguments: std dtype | 512 × 3, float64 | 15,200.0 | 2,370.0 | 6.41× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,500.0 | 700.0 | 6.43× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,500.0 | 700.0 | 6.43× faster |
| sort | 64 × 64, bool, strided axis 0 | 25,390.3 | 3,944.5 | 6.44× faster |
| zeros like | 1,024 elements | 979.1 | 151.6 | 6.46× faster |
| outer | 3 elements | 1,113.0 | 171.3 | 6.50× faster |
| ones like | 3 elements | 787.0 | 121.0 | 6.50× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,360.0 | 1,130.0 | 6.51× faster |
| Strided predicates: isposinf | 256 × 128, float64, fully reversed | 13,030.7 | 1,997.1 | 6.52× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,940.0 | 450.0 | 6.53× faster |
| Array protocol: contains | 1,024 int64 elements | 1,420.3 | 215.9 | 6.58× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,219.1 | 489.1 | 6.58× faster |
| Arguments: unique options | 512 elements | 17,010.0 | 2,570.0 | 6.62× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 15,760.0 | 2,380.0 | 6.62× faster |
| ones | 3 elements | 602.5 | 90.4 | 6.66× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,340.0 | 200.0 | 6.70× faster |
| Arguments: argsort descending | 512 × 3, float64 | 7,440.0 | 1,110.0 | 6.70× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,285.5 | 488.7 | 6.72× faster |
| Output reuse: nanmax across rows | 8 × 33, float64 | 1,655.5 | 246.0 | 6.73× faster |
| diagflat | 3 elements | 2,365.7 | 350.7 | 6.75× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 7,450.0 | 1,100.0 | 6.77× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,500.0 | 1,100.0 | 6.82× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,653.3 | 241.8 | 6.84× faster |
| linspace: dtype=int64 | 8 samples | 3,630.0 | 530.0 | 6.85× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,187.9 | 1,340.6 | 6.85× faster |
| dot | 64 values per vector, stepped bool vectors, no shared true value | 513.0 | 74.5 | 6.89× faster |
| allclose | 1,024 elements | 12,508.7 | 1,815.3 | 6.89× faster |
| Output reuse: nanmin across rows | 8 × 33, float64 | 1,679.0 | 243.3 | 6.90× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,800.0 | 550.0 | 6.91× faster |
| linspace: dtype=float64 | 8 samples | 3,190.0 | 460.0 | 6.93× faster |
| argmax | 3 elements | 818.2 | 117.8 | 6.95× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 7,650.0 | 1,100.0 | 6.95× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 3,145.0 | 450.0 | 6.99× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,281.7 | 183.0 | 7.00× faster |
| tile | 1,024 elements | 2,280.2 | 322.0 | 7.08× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 503.8 | 71.0 | 7.10× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 7,100.0 | 1,000.0 | 7.10× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,293.0 | 321.1 | 7.14× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,800.0 | 390.0 | 7.18× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,715.5 | 238.5 | 7.19× faster |
| round | 3 elements | 725.5 | 100.4 | 7.23× faster |
| isneginf | 3 elements | 826.5 | 114.2 | 7.24× faster |
| cumsum | 3 elements | 1,053.0 | 145.0 | 7.26× faster |
| linspace: dtype=bool | 8 samples | 3,415.0 | 470.0 | 7.27× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,251.0 | 172.0 | 7.27× faster |
| unique with inverse indices | 512 elements, float64, reversed | 12,400.0 | 1,700.0 | 7.29× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,850.0 | 390.0 | 7.31× faster |
| linspace | 1,024 elements | 3,474.5 | 475.3 | 7.31× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 8,050.0 | 1,100.0 | 7.32× faster |
| isposinf | 1,024 elements | 1,485.3 | 202.5 | 7.33× faster |
| argmin | 3 elements | 803.3 | 109.2 | 7.36× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,325.0 | 180.0 | 7.36× faster |
| unique: return index | 8 elements | 3,070.0 | 415.0 | 7.40× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,700.0 | 500.0 | 7.40× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,700.0 | 500.0 | 7.40× faster |
| linspace: retstep=True | 8 samples | 2,970.0 | 400.0 | 7.42× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 7,100.0 | 950.0 | 7.47× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,500.0 | 1,000.0 | 7.50× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,835.3 | 243.3 | 7.54× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,750.0 | 3,410.0 | 7.55× faster |
| Strided predicates: isneginf | 16 × 8, float64, transposed, column-major output | 813.5 | 107.7 | 7.55× faster |
| sum | 1,024 elements | 1,197.0 | 158.4 | 7.56× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,800.0 | 500.0 | 7.60× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,800.0 | 500.0 | 7.60× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,800.0 | 500.0 | 7.60× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,440.0 | 3,610.0 | 7.60× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 25,785.0 | 3,390.0 | 7.61× faster |
| linspace: endpoint=False | 8 samples | 2,750.0 | 360.0 | 7.64× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,276.6 | 427.3 | 7.67× faster |
| Array method: all | 3 elements | 674.8 | 87.9 | 7.68× faster |
| indices | 2 × 2 | 1,721.8 | 223.5 | 7.70× faster |
| Output reuse: sum | 8 × 3, float64 | 1,204.5 | 155.3 | 7.76× faster |
| interp | 128 × 128, strided float64 queries, 128 samples | 503,109.5 | 64,798.0 | 7.76× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,900.0 | 500.0 | 7.80× faster |
| Truth queries: count nonzero | 3 × 6 × 4, float64, stepped last axis, axis 0 | 1,793.0 | 229.8 | 7.80× faster |
| zeros like | 3 elements | 714.4 | 91.5 | 7.81× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,520.0 | 3,370.0 | 7.87× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 504.7 | 64.1 | 7.87× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 504.7 | 64.1 | 7.87× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 26,620.0 | 3,360.0 | 7.92× faster |
| any | 3 elements | 1,201.8 | 151.5 | 7.93× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 509.4 | 64.1 | 7.95× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 510.9 | 64.1 | 7.97× faster |
| Arguments: interp period | 8 elements | 6,129.0 | 762.3 | 8.04× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 8,050.0 | 1,000.0 | 8.05× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 27,470.0 | 3,410.0 | 8.06× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 504.7 | 62.5 | 8.08× faster |
| Order queries: searchsorted | 4,096 float64 values, 32 × 32 queries, strided | 40,221.7 | 4,978.3 | 8.08× faster |
| Output reuse: logical and | 8 × 3, float64 | 832.2 | 103.0 | 8.08× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,505.0 | 3,400.0 | 8.09× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 13,000.0 | 1,600.0 | 8.12× faster |
| Output reuse: amax | 8 × 3, float64 | 1,275.0 | 155.5 | 8.20× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 1,351.6 | 164.8 | 8.20× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 514.1 | 62.5 | 8.23× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 6,600.0 | 800.0 | 8.25× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,600.0 | 800.0 | 8.25× faster |
| Output reuse: prod | 8 × 3, float64 | 1,168.0 | 141.5 | 8.25× faster |
| ptp | 3 elements | 1,368.8 | 165.2 | 8.29× faster |
| Output reuse: logical xor | 8 × 3, float64 | 830.2 | 100.0 | 8.30× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,351.6 | 162.5 | 8.32× faster |
| cumprod | 3 elements | 997.2 | 119.8 | 8.32× faster |
| Output reuse: cumsum | 8 × 12, float64, transposed, axis 0 | 1,491.2 | 178.3 | 8.36× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,700.0 | 800.0 | 8.38× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,700.0 | 800.0 | 8.38× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,700.0 | 800.0 | 8.38× faster |
| interp.periodic | 3 elements | 5,582.0 | 663.2 | 8.42× faster |
| 2D vector squared distance | pre-existing rows | 668.7 | 79.0 | 8.46× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 13,640.0 | 1,610.0 | 8.47× faster |
| dot | 4,096 values per vector, stepped bool vectors, first pair true | 467.7 | 55.0 | 8.50× faster |
| 3D vector squared distance | pre-existing rows | 670.7 | 78.7 | 8.52× faster |
| dot | 64 values per vector, stepped bool vectors, first pair true | 470.7 | 55.0 | 8.56× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,201.5 | 140.0 | 8.58× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 29,250.0 | 3,375.0 | 8.67× faster |
| Truth queries: any | 3 × 6 × 4, float64, stepped last axis, all zeros | 1,246.0 | 143.5 | 8.68× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,395.0 | 390.0 | 8.71× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 1,554.7 | 178.5 | 8.71× faster |
| prod | 3 elements | 978.8 | 112.2 | 8.72× faster |
| interp.unordered | 1,024 elements | 44,717.2 | 5,122.8 | 8.73× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 1,562.1 | 178.9 | 8.73× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,264.0 | 144.0 | 8.78× faster |
| Output reuse: cumprod | 8 × 12, float64, packed, axis 0 | 1,466.0 | 166.5 | 8.80× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,200.0 | 700.0 | 8.86× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,100.0 | 800.0 | 8.88× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,100.0 | 800.0 | 8.88× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,150.0 | 800.0 | 8.94× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,150.0 | 800.0 | 8.94× faster |
| Output reuse: logical or | 8 × 3, float64 | 838.2 | 93.7 | 8.95× faster |
| var | 1,024 elements | 5,583.5 | 621.0 | 8.99× faster |
| any | 1,024 elements | 1,387.5 | 154.3 | 8.99× faster |
| Output reuse: amin | 8 × 3, float64 | 1,288.5 | 143.0 | 9.01× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,295.0 | 143.3 | 9.04× faster |
| std | 1,024 elements | 5,952.7 | 653.5 | 9.11× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 10,500.0 | 1,150.0 | 9.13× faster |
| Output reuse: round | 8 × 3, float64 | 665.2 | 72.5 | 9.18× faster |
| cross | 1,024 × 3 | 16,681.5 | 1,815.1 | 9.19× faster |
| Output reuse: all | 8 × 3, float64 | 1,194.8 | 129.7 | 9.21× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 10,230.0 | 1,110.0 | 9.22× faster |
| squared length | 16,384 values, stepped bool | 5,107.0 | 553.5 | 9.23× faster |
| mean | 1,024 elements | 1,880.3 | 203.5 | 9.24× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 10,170.1 | 1,100.0 | 9.25× faster |
| Strided predicates: isneginf | 8 × 16, float64, fully reversed | 1,148.8 | 124.0 | 9.26× faster |
| isposinf | 3 elements | 1,059.0 | 114.3 | 9.27× faster |
| squared distance | 3 elements | 699.0 | 75.0 | 9.32× faster |
| Strided predicates: isposinf | 16 × 8, float64, transposed, column-major output | 1,064.5 | 114.0 | 9.34× faster |
| Output reuse: any | 8 × 3, float64 | 1,224.2 | 130.8 | 9.36× faster |
| 3D vector distance | pre-existing rows | 1,089.6 | 114.4 | 9.52× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,485.0 | 260.0 | 9.56× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,570.8 | 164.3 | 9.56× faster |
| 2D vector length (norm) | pre-existing rows | 789.0 | 82.4 | 9.58× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,618.7 | 168.5 | 9.61× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,371.0 | 142.5 | 9.62× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,776.3 | 184.0 | 9.65× faster |
| clip | 3 elements | 1,374.7 | 141.6 | 9.71× faster |
| roll | 1,024 elements | 4,633.5 | 477.0 | 9.71× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,755.0 | 180.0 | 9.75× faster |
| 3D vector length (norm) | pre-existing rows | 784.8 | 79.6 | 9.86× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,480.0 | 250.0 | 9.92× faster |
| Order queries: argmin | 8 × 16 float64, reversed | 1,220.0 | 122.7 | 9.94× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 7,050.0 | 700.0 | 10.07× faster |
| linalg.norm | 3 elements | 814.5 | 79.7 | 10.22× faster |
| sum | 3 elements | 971.5 | 94.9 | 10.24× faster |
| 2D vector distance | pre-existing rows | 1,100.3 | 106.3 | 10.35× faster |
| 2D roll | 8 × 12, shifts (1, -1) | 5,850.0 | 563.0 | 10.39× faster |
| amin | 3 elements | 1,001.1 | 96.2 | 10.41× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,250.0 | 600.0 | 10.42× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,016.8 | 193.0 | 10.45× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,622.3 | 155.0 | 10.47× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 19,751.0 | 1,885.0 | 10.48× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 7,350.0 | 700.0 | 10.50× faster |
| amax | 3 elements | 989.2 | 94.0 | 10.52× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,025.8 | 192.2 | 10.54× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,949.3 | 183.5 | 10.62× faster |
| distance | 3 elements | 1,125.6 | 105.5 | 10.67× faster |
| Truth queries: argwhere | 3 × 6 × 4, float64, reversed batches, stepped last axis | 2,482.3 | 231.3 | 10.73× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 8,690.0 | 800.0 | 10.86× faster |
| Output reuse: isneginf | 8 × 3, float64 | 776.3 | 71.0 | 10.93× faster |
| Output reuse: take | 8 × 3, float64 | 1,041.7 | 94.7 | 11.00× faster |
| Output reuse: cumsum | 8 × 12, float64, reversed, flattened | 1,779.8 | 160.3 | 11.10× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 6,700.0 | 600.0 | 11.17× faster |
| Output reuse: any | 512 × 3, float64 | 4,874.0 | 436.0 | 11.18× faster |
| 2D vector normalization | pre-existing rows | 1,266.2 | 113.1 | 11.20× faster |
| sort | 1,024 elements, non-monotonic, repeated | 18,792.7 | 1,670.0 | 11.25× faster |
| unique with inverse indices | 8 elements, int64, reversed | 6,800.0 | 600.0 | 11.33× faster |
| Strided predicates: isposinf | 8 × 16, float64, fully reversed | 1,474.8 | 129.5 | 11.39× faster |
| determinant | 3 × 3 | 1,556.4 | 136.0 | 11.44× faster |
| fabs | 1,024 elements | 2,169.5 | 186.5 | 11.63× faster |
| Truth queries: count nonzero | 8 × 12, float64, packed, axis 0 | 1,751.3 | 149.7 | 11.70× faster |
| random.randint | 3 elements | 2,776.7 | 235.0 | 11.82× faster |
| linalg.det | 3 × 3 | 1,564.0 | 132.3 | 11.82× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,166.8 | 98.5 | 11.85× faster |
| linspace: array endpoints, axis=1 | 512 samples | 12,490.0 | 1,050.0 | 11.90× faster |
| mean | 3 elements | 1,665.3 | 139.8 | 11.91× faster |
| Output reuse: cumsum | 512 × 32, float64, transposed, axis 0 | 92,600.2 | 7,687.3 | 12.05× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 2,230.0 | 185.0 | 12.05× faster |
| nansum | 1,024 elements, finite/NaN | 4,416.8 | 357.3 | 12.36× faster |
| unique with inverse indices | 8 elements, float64, reversed | 7,450.0 | 600.0 | 12.42× faster |
| Strided predicates: contains | 4 × 8 × 4, float64, absent value, reversed batches, stepped last axis | 1,393.5 | 112.2 | 12.42× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 7,500.0 | 600.0 | 12.50× faster |
| all | 3 elements | 1,270.8 | 101.0 | 12.58× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,078.5 | 160.9 | 12.92× faster |
| unique: multidimensional rows | 128 × 8 × 4, strided int64, all options | 112,161.0 | 8,617.7 | 13.02× faster |
| 2D tile | 2 × 3, reps (2, 2) | 2,154.5 | 165.0 | 13.06× faster |
| 3D vector normalization | pre-existing rows | 1,255.2 | 95.5 | 13.14× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,770.7 | 134.7 | 13.15× faster |
| Strided predicates: isfinite | 4 × 32 × 32, int64, reversed batches, stepped last axis | 1,961.5 | 148.5 | 13.21× faster |
| linspace | 3 elements | 2,622.8 | 198.1 | 13.24× faster |
| Output reuse: clip | 8 × 3, float64 | 1,340.5 | 101.0 | 13.27× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 28,265.0 | 2,100.0 | 13.46× faster |
| tile | 3 elements | 1,972.8 | 146.2 | 13.49× faster |
| argwhere | 3 elements | 1,647.8 | 120.2 | 13.71× faster |
| Output reuse: mean | 8 × 3, float64 | 2,169.8 | 156.0 | 13.91× faster |
| normalize | 3 elements | 1,313.0 | 94.2 | 13.94× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 29,050.0 | 2,075.0 | 14.00× faster |
| Output reuse: isposinf | 8 × 3, float64 | 974.0 | 69.5 | 14.01× faster |
| unique: return counts | 8 elements | 5,280.0 | 375.0 | 14.08× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,278.1 | 161.7 | 14.09× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,274.6 | 160.2 | 14.20× faster |
| sum | 128 values, packed bool | 1,322.8 | 91.2 | 14.50× faster |
| roll | 3 elements | 4,325.5 | 294.5 | 14.69× faster |
| Output reuse: cumprod | 512 × 32, float64, packed, axis 0 | 56,065.5 | 3,808.3 | 14.72× faster |
| Output reuse: var | 8 × 3, float64 | 5,186.3 | 351.7 | 14.75× faster |
| random.seed | seed value | 1,390.2 | 94.0 | 14.79× faster |
| Output reuse: all | 512 × 3, float64 | 5,833.8 | 393.0 | 14.84× faster |
| nanmax | 3 elements, finite/NaN | 1,681.2 | 112.7 | 14.92× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 30,795.0 | 2,060.0 | 14.95× faster |
| Output reuse: std | 8 × 3, float64 | 5,347.5 | 350.8 | 15.24× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 32,210.0 | 2,100.0 | 15.34× faster |
| unique: return index, return counts, return inverse | 8 elements | 9,090.0 | 590.0 | 15.41× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,888.8 | 511.0 | 15.44× faster |
| nanmin | 3 elements, finite/NaN | 1,713.2 | 110.3 | 15.53× faster |
| linspace: array endpoints, axis=1 | 8 samples | 8,560.0 | 545.0 | 15.71× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,225.5 | 203.0 | 15.89× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 28,865.0 | 1,750.0 | 16.49× faster |
| mean method: out | 512 × 4 × 3, float64 | 27,400.0 | 1,660.0 | 16.51× faster |
| Array protocol: contains | 3 int64 elements | 1,143.3 | 68.8 | 16.62× faster |
| Output reuse: logical or | 512 × 3, float64 | 1,727.3 | 103.7 | 16.66× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 27,880.0 | 1,630.0 | 17.10× faster |
| Output reuse: nansum along axis 1 | 8 × 33, float64, finite/NaN | 3,024.5 | 175.8 | 17.20× faster |
| mean function: out | 512 × 4 × 3, float64 | 27,895.0 | 1,620.0 | 17.22× faster |
| Output reuse: sin | 4 × 512 × 8, stepped int64 input and float64 output | 230,360.3 | 13,294.0 | 17.33× faster |
| Arguments: unique equal nan | 8 elements | 5,407.8 | 309.3 | 17.48× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,637.8 | 147.7 | 17.86× faster |
| Arguments: unique options | 8 elements | 9,137.8 | 504.0 | 18.13× faster |
| sum method: out | 512 × 4 × 3, float64 | 25,735.0 | 1,395.0 | 18.45× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 25,880.0 | 1,400.0 | 18.49× faster |
| Arguments: var ddof | 8 × 3, float64 | 6,064.8 | 326.3 | 18.59× faster |
| Arguments: var correction | 8 × 3, float64 | 5,593.5 | 296.5 | 18.87× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 26,685.0 | 1,360.0 | 19.62× faster |
| Output reuse: ptp | 512 × 3, float64 | 16,294.7 | 818.5 | 19.91× faster |
| unique | 1,024 elements | 8,488.5 | 425.6 | 19.94× faster |
| Arguments: std ddof | 8 × 3, float64 | 6,025.8 | 302.0 | 19.95× faster |
| sum function: out | 512 × 4 × 3, float64 | 27,320.0 | 1,360.0 | 20.09× faster |
| Typed indices: take | 32 indices, reversed float64 vector, Boolean indices | 3,761.7 | 185.5 | 20.28× faster |
| nansum | 3 elements, finite/NaN | 2,308.8 | 113.5 | 20.34× faster |
| allclose | 16 × 16, strided float64, broadcast column | 12,380.0 | 600.7 | 20.61× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,525.3 | 266.7 | 20.72× faster |
| Arguments: std correction | 8 × 3, float64 | 5,893.0 | 277.0 | 21.27× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,868.8 | 275.5 | 21.30× faster |
| unique: return counts | 512 elements | 7,425.0 | 340.0 | 21.84× faster |
| Typed indices: take | 32 indices, reversed float64 vector, stepped int64 indices | 4,032.5 | 182.5 | 22.10× faster |
| isclose | 16 × 16, strided float64, broadcast column | 11,276.8 | 469.0 | 24.04× faster |
| isclose | 16 × 16, strided int64, broadcast column | 11,404.5 | 469.8 | 24.28× faster |
| Typed indices: take | 1,024 indices, 65,536-element reversed float64 vector | 22,345.5 | 883.7 | 25.29× faster |
| unique | 3 elements | 5,100.0 | 186.4 | 27.36× faster |
| sum | 16,384 values, packed bool | 7,940.2 | 252.8 | 31.41× faster |
| unique: axis=0, return counts | 512 × 2 | 136,710.0 | 4,300.0 | 31.79× faster |
| std | 3 elements | 5,058.5 | 157.8 | 32.06× faster |
| unique: axis=0, return index | 8 × 2 | 16,690.0 | 510.0 | 32.73× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 156,120.0 | 4,750.0 | 32.87× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 22,620.0 | 670.0 | 33.76× faster |
| isclose | 3 elements | 8,411.7 | 248.5 | 33.85× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 189,905.0 | 5,610.0 | 33.85× faster |
| unique: axis=0, return index | 512 × 2 | 139,640.1 | 3,870.0 | 36.08× faster |
| unique: axis=0, return counts | 8 × 2 | 18,660.0 | 500.0 | 37.32× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 21,329.8 | 566.2 | 37.67× faster |
| var | 3 elements | 4,720.0 | 121.5 | 38.85× faster |
| unique: multidimensional rows | 8 × 8 × 4, strided int64, all options | 74,959.5 | 1,829.7 | 40.97× faster |
| allclose | 3 elements | 10,031.7 | 153.5 | 65.35× faster |
| cross | 3 elements | 11,289.0 | 94.0 | 120.10× faster |
| Array protocol: repr | 3 int64 elements | 13,771.0 | 111.9 | 123.07× faster |
| 3D vector cross product | pre-existing rows | 11,821.0 | 93.6 | 126.29× faster |
| Typed indices: take | 32 indices, 65,536-element reversed float64 vector | 22,582.7 | 158.5 | 142.48× faster |
| coplanar | 4 points | 13,682.2 | 63.5 | 215.47× faster |
| coplanar | 1,024 points | 706,859.0 | 1,024.7 | 689.82× faster |
| get vector math | Python setting | — | 54.7 | — |
| set vector math | Python setting | — | 59.4 | — |
| vector math | Python setting | — | 1,024.4 | — |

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
