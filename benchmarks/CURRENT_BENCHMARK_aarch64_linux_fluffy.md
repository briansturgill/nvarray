# nvarray full benchmark (aarch64, linux)

**Run started** 2026-12-17 20:04 MST on **fluffy**

Transcendental math: **scalar default**

**4585 benchmark measurements** · **2291 NumPy comparisons**

nvarray faster than NumPy: **2283/2291**
Output reuse at or above 2.0× NumPy: **216/272**
Median nvarray vs NumPy: **3.17× faster** · Average nvarray vs NumPy: **4.85× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Column-major output rows time allocation. Output reuse rows supply a preallocated `out` and time the whole public call, including any intermediate allocations.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.
**Below 2.0×** marks an output reuse row below its speed target.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Column-major output: absolute **NumPy wins** | 128 × 256, float64, transposed | 5,968.5 | 8,661.3 | 1.45× slower |
| Output reuse: sinh **Below 2.0×** | 512 × 3, float64 | 9,816.5 | 10,183.3 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 69.3 | 71.2 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 69.5 | 71.0 | 1.02× slower |
| asarray **NumPy wins** | 1,024 elements | 69.5 | 70.8 | 1.02× slower |
| asarray **NumPy wins** | 3 elements | 70.0 | 71.0 | 1.01× slower |
| Output reuse: arcsinh **Below 2.0×** | 512 × 3, float64 | 10,584.0 | 10,617.0 | 1.00× slower |
| Array protocol: len | 3 int64 elements | 53.5 | 53.5 | same speed |
| Array protocol: len | 1,024 int64 elements | 53.5 | 53.4 | 1.00× faster |
| Output reuse: sin **Below 2.0×** | 512 × 3, float64 | 5,825.5 | 5,769.0 | 1.01× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 11,400.0 | 11,250.0 | 1.01× faster |
| Output reuse: arccos **Below 2.0×** | 512 × 3, float64 | 6,405.3 | 6,305.5 | 1.02× faster |
| Output reuse: arctan **Below 2.0×** | 512 × 3, float64 | 5,169.5 | 5,081.8 | 1.02× faster |
| arctan2 | 1,024 elements | 8,452.5 | 8,285.1 | 1.02× faster |
| Output reuse: log10 **Below 2.0×** | 512 × 3, float64 | 7,569.8 | 7,415.3 | 1.02× faster |
| Output reuse: expm1 **Below 2.0×** | 512 × 3, float64 | 5,835.3 | 5,713.8 | 1.02× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 9,500.0 | 9,300.0 | 1.02× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 10,850.0 | 1.02× faster |
| sinh | 1,024 elements | 6,792.8 | 6,609.5 | 1.03× faster |
| Output reuse: cos **Below 2.0×** | 512 × 3, float64 | 5,494.3 | 5,335.8 | 1.03× faster |
| Output reuse: arcsin **Below 2.0×** | 512 × 3, float64 | 6,222.8 | 6,038.8 | 1.03× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 13,000.0 | 12,600.0 | 1.03× faster |
| Output reuse: arctan2 **Below 2.0×** | 512 × 3, float64 | 11,590.5 | 11,228.3 | 1.03× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 13,600.0 | 13,150.0 | 1.03× faster |
| log10 | 1,024 elements | 5,320.0 | 5,132.8 | 1.04× faster |
| arcsinh | 1,024 elements | 7,301.5 | 7,030.3 | 1.04× faster |
| log1p | 1,024 elements | 5,013.0 | 4,822.0 | 1.04× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 13,100.0 | 12,600.0 | 1.04× faster |
| Array method: tolist | 3 elements | 135.1 | 129.9 | 1.04× faster |
| Output reuse: log1p **Below 2.0×** | 512 × 3, float64 | 7,411.3 | 7,125.5 | 1.04× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 88,472.6 | 84,985.6 | 1.04× faster |
| arcsin | 1,024 elements | 4,338.3 | 4,166.8 | 1.04× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 12,400.0 | 11,900.0 | 1.04× faster |
| Output reuse: tan **Below 2.0×** | 512 × 3, float64 | 5,781.3 | 5,545.0 | 1.04× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 9,700.0 | 9,300.0 | 1.04× faster |
| Array method: tobytes | 1,024 elements | 220.7 | 210.8 | 1.05× faster |
| Arguments: array copy | 8 × 3, float64 | 111.0 | 105.5 | 1.05× faster |
| Array method: tolist | 1,024 elements | 16,292.5 | 15,444.0 | 1.05× faster |
| cos | 1,024 elements | 4,273.9 | 4,050.6 | 1.06× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 77,415.7 | 73,360.2 | 1.06× faster |
| arccos | 1,024 elements | 4,567.9 | 4,323.1 | 1.06× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,700.0 | 12,000.0 | 1.06× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 11,700.0 | 11,000.0 | 1.06× faster |
| arctan | 1,024 elements | 3,655.0 | 3,429.0 | 1.07× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 11,950.0 | 11,200.0 | 1.07× faster |
| Arguments: asarray copy | 8 × 3, float64 | 111.5 | 104.5 | 1.07× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 14,100.0 | 13,200.0 | 1.07× faster |
| tan | 1,024 elements | 4,443.4 | 4,154.1 | 1.07× faster |
| Arguments: array copy | 512 × 3, float64 | 140.0 | 130.0 | 1.08× faster |
| expm1 | 1,024 elements | 4,018.0 | 3,720.0 | 1.08× faster |
| sin | 1,024 elements | 4,024.4 | 3,697.1 | 1.09× faster |
| sin out | 512 elements | 2,250.0 | 2,055.0 | 1.09× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 1,000.0 | 1.10× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 1,000.0 | 1.10× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 900.0 | 1.11× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 900.0 | 1.11× faster |
| Array method: tolist.rows | 3 × 3 float64 | 241.2 | 215.3 | 1.12× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 73,830.7 | 65,796.3 | 1.12× faster |
| Array method: tobytes | 3 elements | 97.3 | 86.7 | 1.12× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 58,966.5 | 52,529.5 | 1.12× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 900.0 | 800.0 | 1.12× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 900.0 | 800.0 | 1.12× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 800.0 | 700.0 | 1.14× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 800.0 | 700.0 | 1.14× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 800.0 | 700.0 | 1.14× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 800.0 | 700.0 | 1.14× faster |
| power | 1,024 elements | 7,170.0 | 6,265.6 | 1.14× faster |
| Array method: transpose | 1,024 elements | 194.0 | 168.2 | 1.15× faster |
| Arguments: asarray copy | 512 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| pow | 1,024 elements | 6,863.5 | 5,894.7 | 1.16× faster |
| Array method: reshape | 1,024 elements | 168.2 | 144.2 | 1.17× faster |
| Output reuse: power **Below 2.0×** | 512 × 3, float64 | 10,708.8 | 9,171.3 | 1.17× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,230.4 | 1,038.6 | 1.18× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 139.5 | 117.5 | 1.19× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 10,500.0 | 8,800.0 | 1.19× faster |
| Output reuse: log2 **Below 2.0×** | 512 × 3, float64 | 5,245.8 | 4,364.0 | 1.20× faster |
| Array method: transpose | 3 elements | 211.0 | 174.7 | 1.21× faster |
| Arguments: astype copy | 8 × 3, float64 | 127.0 | 105.0 | 1.21× faster |
| Array method: ravel | 1,024 elements | 113.9 | 93.5 | 1.22× faster |
| log2 | 1,024 elements | 3,681.8 | 3,014.3 | 1.22× faster |
| Array protocol: reversed | 3 int64 elements | 276.6 | 224.9 | 1.23× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 800.0 | 650.0 | 1.23× faster |
| Arguments: astype copy | 512 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| Output reuse: log **Below 2.0×** | 512 × 3, float64 | 5,273.5 | 4,274.3 | 1.23× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 10,500.0 | 8,500.0 | 1.24× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| Array method: ravel | 3 elements | 119.8 | 94.1 | 1.27× faster |
| Output reuse: arcsinh **Below 2.0×** | 8 × 3, float64 | 372.3 | 290.0 | 1.28× faster |
| Column-major output: add | 128 × 256, float64, transposed | 8,638.5 | 6,671.0 | 1.29× faster |
| Output reuse: sinh **Below 2.0×** | 8 × 3, float64 | 366.2 | 282.0 | 1.30× faster |
| log | 1,024 elements | 3,923.8 | 3,018.5 | 1.30× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,300.0 | 1,000.0 | 1.30× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,300.0 | 1,000.0 | 1.30× faster |
| Output reuse: bitwise and **Below 2.0×** | 128 × 256, int64, column-major input and output | 9,174.5 | 7,044.2 | 1.30× faster |
| Output reuse: exp **Below 2.0×** | 512 × 3, float64 | 4,601.0 | 3,509.8 | 1.31× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,389.2 | 1,053.8 | 1.32× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,200.0 | 900.0 | 1.33× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,200.0 | 899.9 | 1.33× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 9,350.0 | 7,000.0 | 1.34× faster |
| Array method: reshape | 3 elements | 170.7 | 126.5 | 1.35× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 9,500.0 | 7,000.0 | 1.36× faster |
| zeros | 1,024 elements | 216.0 | 158.7 | 1.36× faster |
| Output reuse: sqrt **Below 2.0×** | 512 × 3, float64 | 732.5 | 538.0 | 1.36× faster |
| Output reuse: log10 **Below 2.0×** | 8 × 3, float64 | 324.0 | 237.5 | 1.36× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 800.0 | 1.38× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,100.0 | 800.0 | 1.38× faster |
| exp | 1,024 elements | 3,218.3 | 2,290.8 | 1.40× faster |
| Output reuse: log1p **Below 2.0×** | 8 × 3, float64 | 302.5 | 214.5 | 1.41× faster |
| Output reuse: sin **Below 2.0×** | 4 × 4 × 8, stepped int64 input and float64 output | 1,180.8 | 835.5 | 1.41× faster |
| empty | 1,024 elements | 151.4 | 106.9 | 1.42× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,000.0 | 700.0 | 1.43× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,000.0 | 700.0 | 1.43× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,000.0 | 700.0 | 1.43× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,000.0 | 700.0 | 1.43× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,000.0 | 700.0 | 1.43× faster |
| in-place power | 3 elements | 500.0 | 350.0 | 1.43× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,150.0 | 800.0 | 1.44× faster |
| Output reuse: arcsin **Below 2.0×** | 8 × 3, float64 | 289.3 | 199.3 | 1.45× faster |
| Output reuse: expm1 **Below 2.0×** | 8 × 3, float64 | 292.3 | 201.0 | 1.45× faster |
| Output reuse: arctan **Below 2.0×** | 8 × 3, float64 | 274.0 | 182.0 | 1.51× faster |
| float64 | scalar 1,024 | 123.0 | 81.0 | 1.52× faster |
| float64 | scalar 3 | 122.5 | 80.5 | 1.52× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| sqrt | 1,024 elements | 639.5 | 401.7 | 1.59× faster |
| Output reuse: arccos **Below 2.0×** | 8 × 3, float64 | 306.0 | 191.5 | 1.60× faster |
| empty | 3 elements | 130.7 | 81.6 | 1.60× faster |
| Output reuse: tan **Below 2.0×** | 8 × 3, float64 | 293.3 | 182.0 | 1.61× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 11,500.0 | 7,100.0 | 1.62× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 11,700.0 | 7,200.0 | 1.62× faster |
| Output reuse: log **Below 2.0×** | 8 × 3, float64 | 279.7 | 171.0 | 1.64× faster |
| nvarray | 3 elements | 136.8 | 83.6 | 1.64× faster |
| Output reuse: log2 **Below 2.0×** | 8 × 3, float64 | 279.5 | 170.5 | 1.64× faster |
| Output reuse: sqrt **Below 2.0×** | 16 × 8, float64, column-major input and output | 335.7 | 204.5 | 1.64× faster |
| Column-major output: divide | 128 × 256, float64, transposed | 8,577.3 | 5,203.3 | 1.65× faster |
| zeros | 3 elements | 136.7 | 82.9 | 1.65× faster |
| sqrt out | 512 elements | 480.0 | 290.0 | 1.66× faster |
| arcsinh | 3 elements | 269.0 | 162.5 | 1.66× faster |
| log10 | 3 elements | 243.7 | 147.0 | 1.66× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| Output reuse: sin **Below 2.0×** | 8 × 3, float64 | 290.3 | 174.0 | 1.67× faster |
| sinh | 3 elements | 267.8 | 160.5 | 1.67× faster |
| expm1 | 3 elements | 243.0 | 145.5 | 1.67× faster |
| Output reuse: square **Below 2.0×** | 128 × 256, float64, column-major input and output | 5,992.5 | 3,572.2 | 1.68× faster |
| nvarray | 1,024 elements | 234.2 | 138.7 | 1.69× faster |
| iterable | 1,024 elements | 119.0 | 70.3 | 1.69× faster |
| arctan | 3 elements | 254.0 | 149.0 | 1.70× faster |
| log1p | 3 elements | 246.7 | 144.5 | 1.71× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,960.9 | 5,243.7 | 1.71× faster |
| iterable | 3 elements | 119.0 | 69.5 | 1.71× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 9,062.9 | 5,274.2 | 1.72× faster |
| arcsin | 3 elements | 261.0 | 151.7 | 1.72× faster |
| sin out | 8 elements | 310.0 | 180.0 | 1.72× faster |
| exp | 3 elements | 241.5 | 139.8 | 1.73× faster |
| Output reuse: square **Below 2.0×** | 16 × 8, float64, column-major input and output | 322.0 | 186.0 | 1.73× faster |
| Output reuse: exp **Below 2.0×** | 8 × 3, float64 | 269.5 | 155.0 | 1.74× faster |
| Array method: copy | 3 elements | 173.6 | 99.7 | 1.74× faster |
| log | 3 elements | 254.0 | 145.5 | 1.75× faster |
| Output reuse: cos **Below 2.0×** | 8 × 3, float64 | 298.8 | 171.0 | 1.75× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 9,180.1 | 5,246.5 | 1.75× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,400.0 | 800.0 | 1.75× faster |
| Array method: flatten | 3 elements | 179.1 | 101.9 | 1.76× faster |
| Column-major output: sqrt | 16 × 8, float64, transposed | 351.3 | 199.5 | 1.76× faster |
| log2 | 3 elements | 242.8 | 137.0 | 1.77× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,600.0 | 900.0 | 1.78× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,778.5 | 4,928.9 | 1.78× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,396.5 | 5,256.6 | 1.79× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 8,873.0 | 4,957.4 | 1.79× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 500.0 | 1.80× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 900.0 | 500.0 | 1.80× faster |
| Column-major output: negative | 128 × 256, float64, transposed | 6,050.3 | 3,350.0 | 1.81× faster |
| Column-major output: divide | 16 × 8, float64, transposed | 349.3 | 193.0 | 1.81× faster |
| Column-major output: equal | 16 × 8, float64, transposed | 357.8 | 197.3 | 1.81× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 9,208.2 | 5,062.9 | 1.82× faster |
| Output reuse: absolute **Below 2.0×** | 16 × 8, float64, column-major input and output | 316.0 | 173.2 | 1.82× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,024.2 | 559.4 | 1.83× faster |
| Output reuse: add **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,734.5 | 4,749.5 | 1.84× faster |
| Output reuse: negative **Below 2.0×** | 16 × 8, float64, column-major input and output | 324.7 | 176.3 | 1.84× faster |
| Column-major output: less equal | 16 × 8, float64, transposed | 361.0 | 195.7 | 1.84× faster |
| Column-major output: greater | 16 × 8, float64, transposed | 351.0 | 190.0 | 1.85× faster |
| Column-major output: greater equal | 16 × 8, float64, transposed | 344.3 | 186.0 | 1.85× faster |
| Column-major output: bitwise or | 16 × 8, int64, transposed | 354.5 | 191.3 | 1.85× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 390.0 | 210.0 | 1.86× faster |
| Output reuse: absolute **Below 2.0×** | 128 × 256, float64, column-major input and output | 5,977.5 | 3,212.5 | 1.86× faster |
| Column-major output: bitwise and | 16 × 8, int64, transposed | 356.0 | 190.5 | 1.87× faster |
| Output reuse: invert **Below 2.0×** | 16 × 8, int64, column-major input and output | 328.0 | 175.3 | 1.87× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,500.0 | 800.0 | 1.88× faster |
| Column-major output: multiply | 16 × 8, float64, transposed | 349.7 | 186.5 | 1.88× faster |
| Column-major output: not equal | 16 × 8, float64, transposed | 349.5 | 186.2 | 1.88× faster |
| Output reuse: negative **Below 2.0×** | 128 × 256, float64, column-major input and output | 6,096.0 | 3,246.2 | 1.88× faster |
| Output reuse: bitwise or **Below 2.0×** | 16 × 8, int64, column-major input and output | 359.2 | 191.0 | 1.88× faster |
| Column-major output: add | 16 × 8, float64, transposed | 354.5 | 188.5 | 1.88× faster |
| Column-major output: square | 16 × 8, float64, transposed | 343.2 | 182.3 | 1.88× faster |
| Output reuse: floor **Below 2.0×** | 128 × 256, float64, column-major input and output | 5,679.7 | 3,014.7 | 1.88× faster |
| Column-major output: subtract | 16 × 8, float64, transposed | 349.8 | 185.5 | 1.89× faster |
| Column-major output: less | 16 × 8, float64, transposed | 356.0 | 188.7 | 1.89× faster |
| Output reuse: add **Below 2.0×** | 16 × 8, int64, column-major input and output | 361.8 | 191.5 | 1.89× faster |
| concatenate | 1,024 elements | 793.8 | 419.2 | 1.89× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,022.3 | 539.8 | 1.89× faster |
| frombuffer.writable | 1,024 elements | 202.0 | 106.5 | 1.90× faster |
| Output reuse: divide **Below 2.0×** | 16 × 8, float64, column-major input and output | 345.5 | 182.0 | 1.90× faster |
| Output reuse: add **Below 2.0×** | 16 × 8, float64, column-major input and output | 346.0 | 182.0 | 1.90× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,860.2 | 1,503.6 | 1.90× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 862.0 | 452.5 | 1.90× faster |
| Output reuse: floor **Below 2.0×** | 16 × 8, float64, column-major input and output | 334.0 | 175.3 | 1.91× faster |
| frombuffer.writable | 3 elements | 203.0 | 106.5 | 1.91× faster |
| arctan2 | 3 elements | 262.6 | 136.7 | 1.92× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 9,241.8 | 4,795.3 | 1.93× faster |
| Overlapping slice assignment | 8 × 31, stepped int64 | 421.0 | 218.3 | 1.93× faster |
| Column-major output: add | 16 × 8, int64, transposed | 364.0 | 188.7 | 1.93× faster |
| Column-major output: floor | 16 × 8, float64, transposed | 343.8 | 178.2 | 1.93× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,322.6 | 4,828.9 | 1.93× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,625.4 | 841.4 | 1.93× faster |
| Column-major output: bitwise xor | 16 × 8, int64, transposed | 364.8 | 188.7 | 1.93× faster |
| sqrt out | 8 elements | 290.0 | 150.0 | 1.93× faster |
| where(condition): 1d | 8 elements | 310.0 | 160.0 | 1.94× faster |
| Array method: flatten | 1,024 elements | 364.7 | 187.9 | 1.94× faster |
| Output reuse: bitwise and **Below 2.0×** | 16 × 8, int64, column-major input and output | 356.7 | 183.5 | 1.94× faster |
| Column-major output: invert | 16 × 8, int64, transposed | 328.8 | 169.0 | 1.95× faster |
| Output reuse: bitwise xor **Below 2.0×** | 16 × 8, int64, column-major input and output | 368.7 | 189.5 | 1.95× faster |
| Column-major output: negative | 16 × 8, float64, transposed | 347.3 | 178.5 | 1.95× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,880.1 | 5,076.2 | 1.95× faster |
| Column-major output: absolute | 16 × 8, float64, transposed | 332.5 | 170.5 | 1.95× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 1,635.9 | 837.5 | 1.95× faster |
| Output reuse: isfinite **Below 2.0×** | 512 × 3, float64 | 368.3 | 188.5 | 1.95× faster |
| Output reuse: subtract **Below 2.0×** | 16 × 8, float64, column-major input and output | 343.7 | 175.7 | 1.96× faster |
| radians | 3 elements | 214.5 | 109.6 | 1.96× faster |
| concatenate | 3 elements | 432.3 | 220.5 | 1.96× faster |
| deg2rad | 3 elements | 214.2 | 109.2 | 1.96× faster |
| Column-major output: invert | 128 × 256, int64, transposed | 5,804.8 | 2,958.3 | 1.96× faster |
| tan | 3 elements | 218.6 | 111.1 | 1.97× faster |
| Column-major output: logical or | 16 × 8, float64, transposed | 393.2 | 199.8 | 1.97× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,705.1 | 866.4 | 1.97× faster |
| Output reuse: arctan2 **Below 2.0×** | 8 × 3, float64 | 548.3 | 278.3 | 1.97× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 495.0 | 251.0 | 1.97× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 14,800.0 | 7,500.0 | 1.97× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 906.5 | 458.8 | 1.98× faster |
| Output reuse: trunc **Below 2.0×** | 512 × 3, float64 | 395.8 | 200.3 | 1.98× faster |
| Array method: copy | 1,024 elements | 364.0 | 184.2 | 1.98× faster |
| Output reuse: divmod **Below 2.0×** | 8 × 3, float64 | 712.0 | 359.5 | 1.98× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 520.2 | 262.5 | 1.98× faster |
| sin | 3 elements | 220.6 | 111.3 | 1.98× faster |
| squeeze | 1 × 16 × 64 | 257.2 | 129.7 | 1.98× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 2,384.4 | 1,201.6 | 1.98× faster |
| degrees | 3 elements | 216.4 | 109.0 | 1.99× faster |
| cos | 3 elements | 218.1 | 109.8 | 1.99× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 15,100.0 | 7,600.0 | 1.99× faster |
| empty like | 3 elements | 218.2 | 109.8 | 1.99× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 1,902.7 | 955.9 | 1.99× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 1,706.3 | 857.0 | 1.99× faster |
| arccos | 3 elements | 220.4 | 110.4 | 2.00× faster |
| Output reuse: logical not **Below 2.0×** | 16 × 8, float64, column-major input and output | 355.2 | 177.8 | 2.00× faster |
| 2D repeat, axis 0 | 48 × 64, count 2 | 1,622.0 | 811.8 | 2.00× faster |
| in-place power | 1,024 elements | 999.9 | 500.0 | 2.00× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 550.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,000.0 | 500.0 | 2.00× faster |
| in-place floor divide | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place mod | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise and | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise xor | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place right shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 640.0 | 320.0 | 2.00× faster |
| Array method: astype | 3 elements | 222.3 | 111.1 | 2.00× faster |
| Output reuse: logical or | 16 × 8, float64, column-major input and output | 416.3 | 207.3 | 2.01× faster |
| isinf | 1,024 elements | 410.8 | 204.0 | 2.01× faster |
| Output reuse: equal | 16 × 8, float64, column-major input and output | 344.5 | 171.0 | 2.01× faster |
| integer floor divide | 3 elements, int64 | 251.7 | 124.7 | 2.02× faster |
| rad2deg | 3 elements | 219.8 | 108.8 | 2.02× faster |
| Strided predicates: signbit | 4 × 32 × 32, int64, reversed batches, stepped last axis | 2,333.0 | 1,154.2 | 2.02× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 663.3 | 328.1 | 2.02× faster |
| integer remainder | 3 elements, int64 | 245.9 | 121.4 | 2.03× faster |
| Column-major output: logical and | 16 × 8, float64, transposed | 398.3 | 196.5 | 2.03× faster |
| Output reuse: square | 512 × 3, float64 | 396.0 | 195.0 | 2.03× faster |
| Output reuse: less | 16 × 8, float64, column-major input and output | 346.8 | 170.5 | 2.03× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,850.0 | 1,400.0 | 2.04× faster |
| Output reuse: power | 8 × 3, float64 | 528.8 | 259.5 | 2.04× faster |
| Column-major output: logical not | 16 × 8, float64, transposed | 370.0 | 181.5 | 2.04× faster |
| Output reuse: greater equal | 16 × 8, float64, column-major input and output | 366.0 | 179.5 | 2.04× faster |
| Arguments: bincount weights | 8 elements | 357.0 | 175.0 | 2.04× faster |
| fmin | 1,024 elements | 488.7 | 239.5 | 2.04× faster |
| Output reuse: floor | 512 × 3, float64 | 393.3 | 192.5 | 2.04× faster |
| fmax | 1,024 elements | 487.0 | 238.3 | 2.04× faster |
| operator.divmod | 3 elements | 581.3 | 284.0 | 2.05× faster |
| Strided predicates: isnan | 4 × 32 × 32, float64, reversed batches, stepped last axis | 2,366.7 | 1,155.7 | 2.05× faster |
| divide | 1,024 elements | 506.7 | 247.4 | 2.05× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 693.0 | 338.3 | 2.05× faster |
| integer multiply | 1,024 elements, int64 | 669.3 | 326.6 | 2.05× faster |
| Output reuse: multiply | 16 × 8, float64, column-major input and output | 362.8 | 177.0 | 2.05× faster |
| Output reuse: abs | 512 × 3, float64 | 395.3 | 192.8 | 2.05× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 647.3 | 315.6 | 2.05× faster |
| Output reuse: less equal | 16 × 8, float64, column-major input and output | 350.2 | 170.7 | 2.05× faster |
| Output reuse: logical and | 128 × 256, float64, column-major input and output | 15,959.8 | 7,774.3 | 2.05× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 385.0 | 187.3 | 2.06× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 645.7 | 313.3 | 2.06× faster |
| Arguments: tobytes order | 8 × 3, float64 | 259.7 | 126.0 | 2.06× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,300.0 | 1,600.0 | 2.06× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,300.0 | 1,600.0 | 2.06× faster |
| isnan | 1,024 elements | 411.0 | 199.0 | 2.07× faster |
| Output reuse: greater | 16 × 8, float64, column-major input and output | 371.8 | 180.0 | 2.07× faster |
| signbit | 3 elements | 251.0 | 121.5 | 2.07× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 1,500.0 | 2.07× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 1,500.0 | 2.07× faster |
| Column-major output: logical xor | 16 × 8, float64, transposed | 403.2 | 195.0 | 2.07× faster |
| Output reuse: not equal | 16 × 8, float64, column-major input and output | 351.8 | 170.0 | 2.07× faster |
| Output reuse: ceil | 512 × 3, float64 | 396.2 | 191.3 | 2.07× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,350.0 | 2.07× faster |
| integer subtract | 1,024 elements, int64 | 533.5 | 257.1 | 2.08× faster |
| Column-major output: logical or | 128 × 256, float64, transposed | 15,145.5 | 7,293.5 | 2.08× faster |
| Output reuse: negative | 4 × 512 × 8, reversed float64 input and stepped output | 11,544.8 | 5,547.5 | 2.08× faster |
| Output reuse: logical and | 16 × 8, float64, column-major input and output | 399.2 | 191.8 | 2.08× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,070.7 | 994.5 | 2.08× faster |
| Output reuse: rint | 512 × 3, float64 | 388.5 | 186.5 | 2.08× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,500.0 | 1,200.0 | 2.08× faster |
| integer mod | 3 elements, int64 | 244.1 | 117.1 | 2.08× faster |
| Strided predicates: isnan | 256 × 128, float64, fully reversed | 5,152.7 | 2,471.3 | 2.09× faster |
| Output reuse: divide | 512 × 3, float64 | 636.3 | 305.0 | 2.09× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 728.9 | 348.8 | 2.09× faster |
| integer operator.multiply | 1,024 elements, int64 | 687.2 | 328.7 | 2.09× faster |
| isinf | 3 elements | 255.5 | 122.2 | 2.09× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 382.4 | 2.09× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 661.7 | 316.0 | 2.09× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 365.7 | 174.3 | 2.10× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 796.1 | 378.9 | 2.10× faster |
| ravel multi index | 16 × 16, broadcast, per-axis modes | 2,048.7 | 975.0 | 2.10× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 763.7 | 363.3 | 2.10× faster |
| Arguments: empty like shape | 8 × 3, float64 | 315.5 | 150.0 | 2.10× faster |
| bitwise and | 1,024 elements | 529.6 | 251.7 | 2.10× faster |
| true divide | 1,024 elements | 522.5 | 248.3 | 2.10× faster |
| Output reuse: logical or | 128 × 256, float64, column-major input and output | 15,856.0 | 7,534.0 | 2.10× faster |
| integer negative | 3 elements, int64 | 216.8 | 103.0 | 2.10× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 1,997.3 | 948.0 | 2.11× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 1,982.4 | 939.8 | 2.11× faster |
| bitwise or | 1,024 elements | 534.4 | 253.3 | 2.11× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,105.9 | 997.3 | 2.11× faster |
| square | 3 elements | 253.0 | 119.8 | 2.11× faster |
| column stack | 1,024 elements | 1,874.3 | 887.3 | 2.11× faster |
| Output reuse: sign | 512 × 3, float64 | 894.5 | 423.0 | 2.11× faster |
| Output reuse: fmax | 512 × 3, float64 | 756.0 | 357.3 | 2.12× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 910.0 | 430.0 | 2.12× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 910.0 | 430.0 | 2.12× faster |
| sort | 256 × 64, int64, wide range, strided axis 0 | 336,213.6 | 158,692.1 | 2.12× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,000.0 | 943.7 | 2.12× faster |
| isfinite | 3 elements | 258.3 | 121.8 | 2.12× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 640.2 | 301.5 | 2.12× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,507.5 | 709.5 | 2.12× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 660.2 | 310.5 | 2.13× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 660.9 | 310.6 | 2.13× faster |
| Strided predicates: isnan | 16 × 8, float64, transposed, column-major output | 242.7 | 114.0 | 2.13× faster |
| bitwise not | 3 elements | 217.8 | 102.2 | 2.13× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 877.2 | 411.5 | 2.13× faster |
| fmin.different | 1,024 elements | 462.2 | 216.8 | 2.13× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 11,300.0 | 5,300.0 | 2.13× faster |
| equal | 1,024 elements | 448.5 | 210.1 | 2.13× faster |
| square | 1,024 elements | 450.5 | 211.0 | 2.14× faster |
| isnan | 3 elements | 247.3 | 115.8 | 2.14× faster |
| minimum | 1,024 elements | 483.6 | 226.2 | 2.14× faster |
| integer operator.power | 3 elements, int64 | 274.4 | 128.3 | 2.14× faster |
| Output reuse: degrees | 8 × 3, float64 | 221.8 | 103.7 | 2.14× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 677.0 | 316.4 | 2.14× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 10,700.0 | 5,000.0 | 2.14× faster |
| isscalar | 3 elements | 529.7 | 247.5 | 2.14× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 19,050.0 | 8,900.0 | 2.14× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 1,400.0 | 2.14× faster |
| Output reuse: fmin | 512 × 3, float64 | 764.0 | 356.5 | 2.14× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 668.0 | 311.7 | 2.14× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,025.0 | 944.1 | 2.14× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 481.3 | 224.2 | 2.15× faster |
| operator.xor | 1,024 elements | 543.3 | 252.9 | 2.15× faster |
| Arguments: transpose axes | 512 × 3, float64 | 430.0 | 200.0 | 2.15× faster |
| Strided predicates: isnan | 128 × 256, float64, transposed, column-major output | 3,697.4 | 1,719.0 | 2.15× faster |
| Output reuse: negative | 512 × 3, float64 | 412.0 | 191.3 | 2.15× faster |
| integer equal | 1,024 elements, int64 | 448.7 | 208.2 | 2.16× faster |
| integer operator.subtract | 1,024 elements, int64 | 535.6 | 248.5 | 2.16× faster |
| logical and | 3 elements | 246.4 | 114.2 | 2.16× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,451.7 | 672.0 | 2.16× faster |
| Column-major output: add | 128 × 256, int64, transposed | 8,532.5 | 3,947.5 | 2.16× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 838.3 | 387.5 | 2.16× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 495.5 | 229.0 | 2.16× faster |
| fromiter | 3 elements | 432.8 | 199.8 | 2.17× faster |
| Arguments: empty like shape | 512 × 3, float64 | 390.0 | 180.0 | 2.17× faster |
| trunc | 1,024 elements | 451.3 | 208.2 | 2.17× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 19,300.0 | 8,900.0 | 2.17× faster |
| hypot | 3 elements | 244.3 | 112.6 | 2.17× faster |
| integer minimum | 1,024 elements, int64 | 483.5 | 222.8 | 2.17× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 502.5 | 231.5 | 2.17× faster |
| empty like | 1,024 elements | 249.8 | 115.0 | 2.17× faster |
| Output reuse: negative | 4 × 4 × 8, reversed float64 input and stepped output | 475.3 | 218.8 | 2.17× faster |
| where(condition): 2d | 8 × 2 | 500.0 | 230.0 | 2.17× faster |
| interp | 128 × 128, strided float64 queries, 2 samples | 46,072.3 | 21,186.1 | 2.17× faster |
| integer greater equal | 1,024 elements, int64 | 431.8 | 198.5 | 2.18× faster |
| Column-major output: multiply | 128 × 256, float64, transposed | 8,563.0 | 3,936.3 | 2.18× faster |
| isclose | 128 × 128, strided int64, broadcast column | 46,835.7 | 21,523.2 | 2.18× faster |
| isfinite | 1,024 elements | 401.5 | 184.5 | 2.18× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 797.7 | 366.4 | 2.18× faster |
| integer greater | 1,024 elements, int64 | 455.8 | 209.3 | 2.18× faster |
| Order queries: argmin | 256 × 128 float64, reversed | 21,002.0 | 9,641.5 | 2.18× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 662.1 | 303.9 | 2.18× faster |
| rint | 3 elements | 235.3 | 108.0 | 2.18× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 685.9 | 314.8 | 2.18× faster |
| isscalar | 1,024 elements | 534.2 | 245.0 | 2.18× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 669.5 | 307.0 | 2.18× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 461.5 | 211.5 | 2.18× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 504.5 | 231.0 | 2.18× faster |
| subtract | 1,024 elements | 474.7 | 217.3 | 2.18× faster |
| sum | 4 × 32 × 8 × 8, bool, strided axes (0, 2) | 15,800.5 | 7,226.5 | 2.19× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 480.5 | 219.5 | 2.19× faster |
| array | 3 elements | 218.1 | 99.6 | 2.19× faster |
| add | 1,024 elements | 489.4 | 223.4 | 2.19× faster |
| Column-major output: square | 128 × 256, float64, transposed | 6,027.8 | 2,750.0 | 2.19× faster |
| Output reuse: add | 1,024 elements, packed float64 | 417.3 | 190.3 | 2.19× faster |
| invert | 3 elements | 216.7 | 98.8 | 2.19× faster |
| 2D vector component-wise division | pre-existing rows | 272.1 | 124.0 | 2.19× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 479.5 | 218.5 | 2.19× faster |
| integer maximum | 3 elements, int64 | 238.6 | 108.7 | 2.20× faster |
| sort | 256 × 64, finite float64, strided axis 0 | 445,985.0 | 203,117.3 | 2.20× faster |
| Output reuse: clip | 512 × 3, float64 | 1,694.8 | 770.8 | 2.20× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 1,806.2 | 821.1 | 2.20× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 673.8 | 306.3 | 2.20× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| in-place bitwise and | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| in-place bitwise or | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| in-place left shift | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| in-place right shift | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| Output reuse: logical xor | 16 × 8, float64, column-major input and output | 407.5 | 185.2 | 2.20× faster |
| integer maximum | 1,024 elements, int64 | 500.8 | 227.4 | 2.20× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 672.3 | 304.7 | 2.21× faster |
| Output reuse: less equal | 128 × 256, float64, column-major input and output | 6,284.0 | 2,846.0 | 2.21× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 740.0 | 335.0 | 2.21× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 668.0 | 302.3 | 2.21× faster |
| ndim | 1,024 elements | 168.0 | 76.0 | 2.21× faster |
| size | 3 elements | 209.5 | 94.7 | 2.21× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 1,400.0 | 2.21× faster |
| size | 1,024 elements | 208.3 | 94.0 | 2.22× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,220.0 | 550.0 | 2.22× faster |
| greater | 1,024 elements | 467.3 | 210.6 | 2.22× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 701.2 | 315.6 | 2.22× faster |
| integer minimum | 3 elements, int64 | 243.3 | 109.5 | 2.22× faster |
| bitwise xor | 1,024 elements | 552.5 | 248.1 | 2.23× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 673.4 | 302.3 | 2.23× faster |
| Column-major output: floor | 128 × 256, float64, transposed | 5,763.0 | 2,586.0 | 2.23× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 696.5 | 312.5 | 2.23× faster |
| greater equal | 1,024 elements | 471.1 | 211.3 | 2.23× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 495.0 | 221.8 | 2.23× faster |
| Output reuse: add | 512 × 3, float64 | 568.2 | 254.3 | 2.23× faster |
| where(condition): 1d | 512 elements | 1,140.0 | 510.0 | 2.24× faster |
| less equal | 1,024 elements | 446.4 | 199.7 | 2.24× faster |
| ndim | 3 elements | 168.8 | 75.5 | 2.24× faster |
| integer negative | 1,024 elements, int64 | 434.6 | 194.2 | 2.24× faster |
| Output reuse: greater | 512 × 3, float64 | 533.8 | 238.5 | 2.24× faster |
| Output reuse: vecdot | 8 × 3, float64 | 455.5 | 203.5 | 2.24× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 490.2 | 219.0 | 2.24× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 684.0 | 305.5 | 2.24× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 352.2 | 157.3 | 2.24× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 523.0 | 233.5 | 2.24× faster |
| Output reuse: less equal | 512 × 3, float64 | 531.7 | 237.3 | 2.24× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,300.0 | 580.0 | 2.24× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 686.7 | 306.3 | 2.24× faster |
| integer divmod | 3 elements, int64 | 569.6 | 254.0 | 2.24× faster |
| Arguments: fromiter count | 8 Python integers | 527.0 | 235.0 | 2.24× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 22,249.5 | 9,900.0 | 2.25× faster |
| Output reuse: radians | 8 × 3, float64 | 219.3 | 97.5 | 2.25× faster |
| abs | 1,024 elements | 440.0 | 195.6 | 2.25× faster |
| in-place bitwise or | 3 elements | 899.9 | 400.0 | 2.25× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 20,700.0 | 9,200.0 | 2.25× faster |
| in-place left shift | 3 elements | 900.0 | 400.0 | 2.25× faster |
| Output reuse: greater equal | 512 × 3, float64 | 533.3 | 237.0 | 2.25× faster |
| Output reuse: equal | 512 × 3, float64 | 562.3 | 249.5 | 2.25× faster |
| Strided predicates: signbit | 16 × 8, float64, transposed, column-major output | 233.3 | 103.5 | 2.25× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,254.2 | 1,887.3 | 2.25× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, column-major output | 3,679.0 | 1,630.9 | 2.26× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 335.0 | 148.5 | 2.26× faster |
| rint | 1,024 elements | 424.5 | 188.0 | 2.26× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,310.0 | 580.0 | 2.26× faster |
| less | 1,024 elements | 451.6 | 199.8 | 2.26× faster |
| Column-major output: bitwise and | 128 × 256, int64, transposed | 8,645.5 | 3,823.0 | 2.26× faster |
| Output reuse: positive | 4 × 512 × 8, reversed float64 input and stepped output | 12,456.1 | 5,506.8 | 2.26× faster |
| multiply | 1,024 elements | 514.4 | 227.4 | 2.26× faster |
| trunc | 3 elements | 251.8 | 111.3 | 2.26× faster |
| Column-major output: logical and | 128 × 256, float64, transposed | 15,305.8 | 6,756.5 | 2.27× faster |
| Output reuse: not equal | 128 × 256, float64, column-major input and output | 6,539.3 | 2,885.3 | 2.27× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 704.7 | 310.9 | 2.27× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 549.4 | 242.1 | 2.27× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 656.2 | 289.1 | 2.27× faster |
| signbit | 1,024 elements | 385.3 | 169.7 | 2.27× faster |
| pow | 3 elements | 263.2 | 115.9 | 2.27× faster |
| maximum | 1,024 elements | 489.0 | 215.3 | 2.27× faster |
| Output reuse: less | 512 × 3, float64 | 537.3 | 236.5 | 2.27× faster |
| integer less equal | 1,024 elements, int64 | 452.6 | 199.2 | 2.27× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, column-major output | 255.2 | 112.2 | 2.27× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 471.3 | 207.0 | 2.28× faster |
| linalg.norm | 32 × 64, float64, ord=2.5 | 17,756.8 | 7,794.5 | 2.28× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 691.4 | 303.1 | 2.28× faster |
| Output reuse: nanmax across strided rows | 512 × 64, float64, step 2 | 14,751.7 | 6,465.5 | 2.28× faster |
| maximum | 3 elements | 247.0 | 108.1 | 2.28× faster |
| Output reuse: add | 128 × 256, int64, column-major input and output | 8,948.0 | 3,911.2 | 2.29× faster |
| fabs | 3 elements | 251.7 | 110.0 | 2.29× faster |
| 2D repeat, axis 1 | 8 × 12, count 2 | 1,180.3 | 515.7 | 2.29× faster |
| Output reuse: isinf | 512 × 3, float64 | 383.3 | 167.3 | 2.29× faster |
| Output reuse: multiply | 512 × 3, float64 | 565.0 | 246.5 | 2.29× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 940.0 | 410.0 | 2.29× faster |
| minimum | 3 elements | 245.6 | 107.1 | 2.29× faster |
| power | 3 elements | 264.2 | 115.2 | 2.29× faster |
| Truth queries: nonzero | 3 × 6 × 4, float64, reversed batches, stepped last axis | 1,008.8 | 439.8 | 2.29× faster |
| Array protocol: unpickle | 3 int64 elements | 2,562.8 | 1,116.4 | 2.30× faster |
| argsort | 256 × 64, int64, wide range, strided axis 0 | 378,933.8 | 164,995.6 | 2.30× faster |
| Output reuse: isnan | 512 × 3, float64 | 382.0 | 166.2 | 2.30× faster |
| Array method: astype | 1,024 elements | 491.1 | 213.6 | 2.30× faster |
| Strided predicates: isinf | 16 × 8, float64, transposed, column-major output | 244.0 | 106.0 | 2.30× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 220.2 | 95.6 | 2.30× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 541.8 | 235.2 | 2.30× faster |
| operator.floordiv | 3 elements | 270.4 | 117.3 | 2.31× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 11,300.0 | 4,900.0 | 2.31× faster |
| Output reuse: equal | 128 × 256, float64, column-major input and output | 6,311.8 | 2,735.0 | 2.31× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 721.5 | 312.5 | 2.31× faster |
| Output reuse: subtract | 512 × 3, float64 | 568.0 | 245.8 | 2.31× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 721.1 | 311.7 | 2.31× faster |
| Typed indices: unravel index | 32 indices, strided int64 matrix, C order | 718.5 | 310.5 | 2.31× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, Boolean indices | 4,947.2 | 2,137.2 | 2.31× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 692.6 | 299.2 | 2.31× faster |
| Arguments: astype dtype | 8 × 3, float64 | 225.7 | 97.5 | 2.31× faster |
| Output reuse: nanmin across strided rows | 512 × 64, float64, step 2 | 15,745.5 | 6,799.5 | 2.32× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 530.5 | 229.0 | 2.32× faster |
| Output reuse: invert | 128 × 256, int64, column-major input and output | 6,031.0 | 2,602.7 | 2.32× faster |
| sign | 1,024 elements | 776.1 | 334.5 | 2.32× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 709.4 | 305.5 | 2.32× faster |
| copysign | 1,024 elements | 738.0 | 317.8 | 2.32× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 734.8 | 316.4 | 2.32× faster |
| bitwise invert | 3 elements | 224.6 | 96.7 | 2.32× faster |
| Column-major output: bitwise xor | 128 × 256, int64, transposed | 8,518.3 | 3,666.0 | 2.32× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 689.9 | 296.9 | 2.32× faster |
| reshape | 1,024 elements | 550.8 | 236.8 | 2.33× faster |
| result type | 1,024 elements | 165.2 | 71.0 | 2.33× faster |
| clip | 64 × 64, int64, broadcast array bounds | 7,602.0 | 3,267.2 | 2.33× faster |
| Output reuse: positive | 4 × 4 × 8, reversed float64 input and stepped output | 505.0 | 217.0 | 2.33× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 701.9 | 301.6 | 2.33× faster |
| 2D repeat, axis 1 | 8 × 12, reversed bool, variable counts | 942.3 | 404.7 | 2.33× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,155.9 | 925.0 | 2.33× faster |
| 2D repeat, axis 1 | 64 × 48, reversed bool, variable counts | 7,173.3 | 3,077.5 | 2.33× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 546.9 | 234.4 | 2.33× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,200.0 | 2.33× faster |
| negative | 1,024 elements | 423.3 | 181.4 | 2.33× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 737.1 | 315.6 | 2.34× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 719.5 | 307.8 | 2.34× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 548.0 | 234.4 | 2.34× faster |
| logical not | 3 elements | 224.1 | 95.8 | 2.34× faster |
| result type | 3 elements | 165.9 | 70.9 | 2.34× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 703.9 | 300.8 | 2.34× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,330.0 | 995.0 | 2.34× faster |
| integer less | 1,024 elements, int64 | 469.1 | 200.2 | 2.34× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 562.4 | 240.0 | 2.34× faster |
| integer abs | 3 elements, int64 | 221.7 | 94.6 | 2.34× faster |
| Typed indices: unravel index | 1,024 indices, strided int64 matrix, C order | 3,715.5 | 1,585.2 | 2.34× faster |
| Strided predicates: isinf | 128 × 256, float64, transposed, column-major output | 3,820.6 | 1,628.1 | 2.35× faster |
| integer operator.greater | 1,024 elements, int64 | 480.2 | 204.6 | 2.35× faster |
| copysign | 3 elements | 261.0 | 111.2 | 2.35× faster |
| integer not equal | 1,024 elements, int64 | 493.0 | 210.0 | 2.35× faster |
| Column-major output: not equal | 128 × 256, float64, transposed | 6,412.3 | 2,730.5 | 2.35× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 583.6 | 248.4 | 2.35× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,151.9 | 1,341.4 | 2.35× faster |
| floor | 1,024 elements | 419.2 | 178.4 | 2.35× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 747.7 | 318.0 | 2.35× faster |
| Arguments: astype dtype | 512 × 3, float64 | 635.0 | 270.0 | 2.35× faster |
| Output reuse: bitwise xor | 128 × 256, int64, column-major input and output | 8,985.0 | 3,815.7 | 2.35× faster |
| 2D tile | 48 × 64, reps (2, 3) | 6,068.5 | 2,573.8 | 2.36× faster |
| integer absolute | 3 elements, int64 | 224.3 | 95.1 | 2.36× faster |
| column stack | 3 elements | 1,246.0 | 527.7 | 2.36× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 367.2 | 155.5 | 2.36× faster |
| atleast 1d | 3 elements | 220.8 | 93.5 | 2.36× faster |
| integer operator.less equal | 1,024 elements, int64 | 460.0 | 194.7 | 2.36× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 541.8 | 229.3 | 2.36× faster |
| Output reuse: floor divide | 8 × 3, float64 | 433.7 | 183.5 | 2.36× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,159.4 | 913.3 | 2.36× faster |
| nanmax | 1,024 elements, finite/NaN | 1,801.8 | 762.0 | 2.36× faster |
| Output reuse: concatenate | 8 × 3, float64 | 472.0 | 199.5 | 2.37× faster |
| add | 3 elements | 242.2 | 102.3 | 2.37× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 740.2 | 312.5 | 2.37× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,900.0 | 4,600.0 | 2.37× faster |
| Output reuse: greater | 128 × 256, float64, column-major input and output | 6,708.3 | 2,830.5 | 2.37× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 564.8 | 238.3 | 2.37× faster |
| atleast 1d | 1,024 elements | 219.8 | 92.7 | 2.37× faster |
| sign | 3 elements | 232.9 | 98.2 | 2.37× faster |
| Strided predicates: signbit | 128 × 256, float64, transposed, column-major output | 3,717.2 | 1,567.2 | 2.37× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 356.0 | 150.0 | 2.37× faster |
| absolute | 1,024 elements | 433.4 | 182.6 | 2.37× faster |
| integer operator.greater equal | 1,024 elements, int64 | 458.1 | 193.0 | 2.37× faster |
| not equal | 1,024 elements | 482.1 | 203.0 | 2.37× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 11,400.0 | 4,800.0 | 2.38× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 719.9 | 303.1 | 2.38× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 718.0 | 302.3 | 2.38× faster |
| positive | 3 elements | 218.3 | 91.8 | 2.38× faster |
| interp | 16 × 16, strided float64 queries, 128 samples | 3,460.0 | 1,453.8 | 2.38× faster |
| integer positive | 3 elements, int64 | 225.2 | 94.6 | 2.38× faster |
| left shift | 1,024 elements | 570.9 | 239.8 | 2.38× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,962.7 | 2,504.0 | 2.38× faster |
| atleast 2d | 3 elements | 405.5 | 170.2 | 2.38× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 620.3 | 260.2 | 2.38× faster |
| integer operator.negative | 1,024 elements, int64 | 432.8 | 181.3 | 2.39× faster |
| Output reuse: invert | 4 × 4 × 8, reversed int64 input and stepped output | 509.5 | 213.3 | 2.39× faster |
| Array method: max | 1,024 elements | 504.5 | 211.1 | 2.39× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,400.0 | 4,349.5 | 2.39× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 579.3 | 242.2 | 2.39× faster |
| integer operator.less | 1,024 elements, int64 | 464.7 | 194.2 | 2.39× faster |
| Arguments: transpose axes | 8 × 3, float64 | 408.0 | 170.5 | 2.39× faster |
| Output reuse: sqrt | 4 × 4 × 8, stepped int64 input and float64 output | 581.3 | 242.8 | 2.39× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 748.8 | 312.5 | 2.40× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 552.7 | 230.5 | 2.40× faster |
| Output reuse: signbit | 512 × 3, float64 | 343.0 | 143.0 | 2.40× faster |
| Output reuse: less | 128 × 256, float64, column-major input and output | 6,396.8 | 2,666.3 | 2.40× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| in-place bitwise xor | 1,024 elements | 1,200.0 | 500.0 | 2.40× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 675.0 | 281.2 | 2.40× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 761.7 | 316.4 | 2.41× faster |
| Strided predicates: contains | 4 × 32 × 32, float64, absent value, reversed batches, stepped last axis | 3,360.0 | 1,394.0 | 2.41× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,301.2 | 954.7 | 2.41× faster |
| Arguments: tobytes order | 512 × 3, float64 | 820.0 | 340.0 | 2.41× faster |
| argsort | 256 × 64, finite float64, strided axis 0 | 498,267.4 | 206,597.0 | 2.41× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 544.9 | 225.8 | 2.41× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,050.0 | 435.0 | 2.41× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,423.0 | 1,003.5 | 2.41× faster |
| ceil | 1,024 elements | 417.7 | 172.9 | 2.42× faster |
| squared length | 16,384 values, packed bool | 816.5 | 337.8 | 2.42× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 5,871.2 | 2,427.0 | 2.42× faster |
| Output reuse: invert | 4 × 512 × 8, reversed int64 input and stepped output | 14,030.6 | 5,798.0 | 2.42× faster |
| frombuffer | 3 elements | 236.0 | 97.5 | 2.42× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 758.6 | 313.3 | 2.42× faster |
| unravel index | 3 elements | 530.0 | 218.8 | 2.42× faster |
| fmin | 3 elements | 269.5 | 111.2 | 2.42× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 356.2 | 146.9 | 2.42× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 705.5 | 290.6 | 2.43× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,414.8 | 994.5 | 2.43× faster |
| Typed indices: repeat | 1,024 indices, int64 vector, strided int64 counts | 3,471.0 | 1,429.0 | 2.43× faster |
| divmod | 1,024 elements | 5,249.5 | 2,160.0 | 2.43× faster |
| integer operator.not equal | 1,024 elements, int64 | 491.7 | 202.3 | 2.43× faster |
| 2D vector absolute value | pre-existing rows | 229.6 | 94.4 | 2.43× faster |
| abs | 3 elements | 219.4 | 90.2 | 2.43× faster |
| count nonzero | 16,384 values, packed bool | 817.5 | 336.0 | 2.43× faster |
| atleast 2d | 1,024 elements | 415.3 | 170.5 | 2.44× faster |
| fmax | 3 elements | 269.3 | 110.5 | 2.44× faster |
| sum | 4 × 32 × 8 × 8, int64, strided axes (0, 2) | 14,486.1 | 5,943.0 | 2.44× faster |
| frombuffer | 1,024 elements | 238.2 | 97.7 | 2.44× faster |
| integer operator.equal | 1,024 elements, int64 | 488.4 | 200.2 | 2.44× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,050.0 | 430.0 | 2.44× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 563.3 | 230.5 | 2.44× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 735.2 | 300.8 | 2.44× faster |
| Column-major output: subtract | 128 × 256, float64, transposed | 8,606.5 | 3,518.5 | 2.45× faster |
| right shift | 1,024 elements | 606.2 | 247.8 | 2.45× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 590.6 | 241.4 | 2.45× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 736.3 | 300.8 | 2.45× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 612.1 | 250.0 | 2.45× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,307.0 | 942.2 | 2.45× faster |
| integer operator.remainder | 3 elements, int64 | 273.7 | 111.6 | 2.45× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,310.5 | 941.8 | 2.45× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,700.0 | 1,100.0 | 2.45× faster |
| logical and | 1,024 elements | 824.6 | 335.8 | 2.46× faster |
| operator.left shift | 1,024 elements | 591.2 | 240.5 | 2.46× faster |
| 3D vector absolute value | pre-existing rows | 232.7 | 94.6 | 2.46× faster |
| Column-major output: less equal | 128 × 256, float64, transposed | 6,642.5 | 2,697.5 | 2.46× faster |
| bincount | 3 elements | 260.7 | 105.7 | 2.47× faster |
| Column-major output: sqrt | 128 × 256, float64, transposed | 11,294.0 | 4,569.5 | 2.47× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,510.0 | 610.0 | 2.48× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 392.3 | 158.3 | 2.48× faster |
| sqrt | 3 elements | 222.3 | 89.7 | 2.48× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,968.4 | 1,197.7 | 2.48× faster |
| Output reuse: nanmax along axis 0 | 512 × 64, float64, finite/NaN | 11,040.0 | 4,449.7 | 2.48× faster |
| linalg.norm | 24 × 18, float64, ord='nuc' | 23,083.1 | 9,303.6 | 2.48× faster |
| Array method: min | 1,024 elements | 542.5 | 218.1 | 2.49× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 7,100.0 | 2,850.0 | 2.49× faster |
| Output reuse: nanmin along axis 0 | 512 × 64, float64, finite/NaN | 11,074.7 | 4,437.7 | 2.50× faster |
| searchsorted | 1,024 elements | 9,454.3 | 3,787.5 | 2.50× faster |
| integer add | 1,024 elements, int64 | 539.1 | 215.7 | 2.50× faster |
| around.decimals | 3 elements | 1,654.0 | 661.7 | 2.50× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 386.7 | 154.7 | 2.50× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,000.0 | 400.0 | 2.50× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 548.0 | 219.1 | 2.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 681.2 | 272.3 | 2.50× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 399.5 | 159.5 | 2.50× faster |
| Output reuse: sqrt | 128 × 256, float64, column-major input and output | 11,266.0 | 4,491.5 | 2.51× faster |
| logical or | 1,024 elements | 824.3 | 328.5 | 2.51× faster |
| negative | 3 elements | 227.4 | 90.6 | 2.51× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 541.4 | 215.6 | 2.51× faster |
| Output reuse: divmod | 512 × 3, float64 | 7,469.8 | 2,972.3 | 2.51× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 622.7 | 247.7 | 2.51× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 749.2 | 298.0 | 2.51× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 573.0 | 227.7 | 2.52× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 625.4 | 248.0 | 2.52× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 546.9 | 216.8 | 2.52× faster |
| true divide | 3 elements | 238.5 | 94.5 | 2.52× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,100.0 | 4,000.0 | 2.52× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 647.7 | 256.3 | 2.53× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 696.1 | 275.4 | 2.53× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 652.3 | 257.8 | 2.53× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 615.2 | 243.0 | 2.53× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 2,553.5 | 1,008.2 | 2.53× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 618.0 | 243.8 | 2.53× faster |
| round.decimals | 3 elements | 1,639.5 | 646.7 | 2.54× faster |
| nanmin | 1,024 elements, finite/NaN | 1,829.2 | 721.5 | 2.54× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 651.6 | 257.0 | 2.54× faster |
| sum | 4 × 4 × 8 × 8, bool, strided axes (0, 2) | 3,295.3 | 1,299.3 | 2.54× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 544.9 | 214.8 | 2.54× faster |
| Output reuse: remainder | 8 × 3, float64 | 422.5 | 166.5 | 2.54× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,300.0 | 1,300.0 | 2.54× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 622.7 | 245.3 | 2.54× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 1,747.3 | 688.3 | 2.54× faster |
| around.decimals | 1,024 elements | 2,317.0 | 912.5 | 2.54× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 686.7 | 270.3 | 2.54× faster |
| integer operator.negative | 3 elements, int64 | 235.3 | 92.6 | 2.54× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,368.8 | 932.0 | 2.54× faster |
| integer floor divide | 1,024 elements, int64 | 1,231.5 | 484.5 | 2.54× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,538.3 | 998.4 | 2.54× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,419.1 | 950.8 | 2.54× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,256.2 | 1,279.7 | 2.54× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,100.0 | 2.55× faster |
| Output reuse: invert | 4 × 4 × 8, reversed bool input and stepped output | 508.0 | 199.5 | 2.55× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 619.1 | 243.0 | 2.55× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 748.4 | 293.7 | 2.55× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,417.6 | 948.4 | 2.55× faster |
| absolute | 3 elements | 229.7 | 90.1 | 2.55× faster |
| integer operator.add | 1,024 elements, int64 | 534.0 | 209.4 | 2.55× faster |
| sum | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 15,756.6 | 6,174.8 | 2.55× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 739.5 | 289.8 | 2.55× faster |
| unravel index | 1,024 elements | 1,904.7 | 745.5 | 2.55× faster |
| operator.right shift | 1,024 elements | 626.4 | 244.9 | 2.56× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 605.5 | 236.7 | 2.56× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,000.0 | 4,300.0 | 2.56× faster |
| normalize | 1,024 elements | 2,075.2 | 810.5 | 2.56× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 608.2 | 237.5 | 2.56× faster |
| copy | 1,024 elements | 512.5 | 199.8 | 2.57× faster |
| integer abs | 1,024 elements, int64 | 501.8 | 195.6 | 2.57× faster |
| Output reuse: not equal | 512 × 3, float64 | 608.8 | 237.3 | 2.57× faster |
| Output reuse: logical not | 8 × 3, float64 | 224.5 | 87.5 | 2.57× faster |
| diagonal | 1 × 3 | 530.5 | 206.7 | 2.57× faster |
| ceil | 3 elements | 228.7 | 89.1 | 2.57× faster |
| operator.divmod | 1,024 elements | 1,980.9 | 771.4 | 2.57× faster |
| Output reuse: vecdot | 512 × 3, float64 | 2,657.0 | 1,033.8 | 2.57× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 639.5 | 248.8 | 2.57× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 616.4 | 239.8 | 2.57× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,361.3 | 918.4 | 2.57× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,302.7 | 895.3 | 2.57× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,435.9 | 946.9 | 2.57× faster |
| logical xor | 3 elements | 255.2 | 99.2 | 2.57× faster |
| Column-major output: equal | 128 × 256, float64, transposed | 6,506.0 | 2,527.5 | 2.57× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,200.0 | 4,350.0 | 2.57× faster |
| greater equal | 3 elements | 248.1 | 96.3 | 2.58× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,600.0 | 4,500.0 | 2.58× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 610.9 | 236.7 | 2.58× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 647.3 | 250.8 | 2.58× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 678.1 | 262.5 | 2.58× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 1,200.0 | 2.58× faster |
| Output reuse: greater equal | 128 × 256, float64, column-major input and output | 6,507.3 | 2,518.5 | 2.58× faster |
| bool | scalar 1,024 | 183.5 | 71.0 | 2.58× faster |
| Typed indices: take | 32 indices, int64 matrix, reversed 3D int64 indices | 888.3 | 343.7 | 2.58× faster |
| reshape | 3 elements | 555.8 | 215.0 | 2.59× faster |
| Output reuse: minimum | 512 × 3, float64 | 804.3 | 311.0 | 2.59× faster |
| Output reuse: maximum | 512 × 3, float64 | 807.0 | 311.8 | 2.59× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 619.1 | 239.1 | 2.59× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,309.0 | 891.4 | 2.59× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,400.0 | 4,400.0 | 2.59× faster |
| integer not equal | 3 elements, int64 | 240.7 | 92.9 | 2.59× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 615.6 | 237.5 | 2.59× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 675.8 | 260.5 | 2.59× faster |
| diag | 3 elements | 791.0 | 304.7 | 2.60× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,650.0 | 4,100.0 | 2.60× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,065.0 | 410.0 | 2.60× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,300.0 | 500.0 | 2.60× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,300.0 | 500.0 | 2.60× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 2,990.0 | 1,150.0 | 2.60× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 622.7 | 239.1 | 2.60× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 694.5 | 266.4 | 2.61× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,700.0 | 4,100.0 | 2.61× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,375.0 | 910.0 | 2.61× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 564.8 | 216.4 | 2.61× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,400.0 | 3,600.0 | 2.61× faster |
| integer absolute | 1,024 elements, int64 | 488.0 | 186.8 | 2.61× faster |
| Output reuse: divide | 128 × 256, float64, column-major input and output | 8,644.5 | 3,308.8 | 2.61× faster |
| divide | 3 elements | 237.3 | 90.8 | 2.61× faster |
| Output reuse: subtract | 128 × 256, float64, column-major input and output | 8,753.0 | 3,346.3 | 2.62× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 588.7 | 225.0 | 2.62× faster |
| Output reuse: absolute | 4 × 4 × 8, reversed int64 input and stepped output | 522.8 | 199.8 | 2.62× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 650.0 | 248.4 | 2.62× faster |
| bitwise not | 1,024 elements | 505.9 | 193.3 | 2.62× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,335.9 | 892.2 | 2.62× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 601.6 | 229.7 | 2.62× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 616.4 | 235.2 | 2.62× faster |
| subtract | 3 elements | 242.7 | 92.6 | 2.62× faster |
| integer divmod | 1,024 elements, int64 | 1,956.7 | 746.2 | 2.62× faster |
| Row scatter | 64 × 48 × 8, int64 to float64, reversed row indices | 6,219.2 | 2,371.3 | 2.62× faster |
| shape | 1,024 elements | 191.5 | 73.0 | 2.62× faster |
| diag | 32 elements | 1,087.0 | 414.0 | 2.63× faster |
| Output reuse: multiply | 128 × 256, float64, column-major input and output | 8,879.8 | 3,381.8 | 2.63× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 10,900.0 | 4,150.0 | 2.63× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,850.0 | 3,750.0 | 2.63× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,378.9 | 905.5 | 2.63× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,235.2 | 850.8 | 2.63× faster |
| logical or | 3 elements | 256.7 | 97.7 | 2.63× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 570.7 | 217.2 | 2.63× faster |
| integer operator.absolute | 3 elements, int64 | 234.5 | 89.2 | 2.63× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 12,950.0 | 4,920.1 | 2.63× faster |
| bool | scalar 3 | 187.0 | 71.0 | 2.63× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 574.2 | 218.0 | 2.63× faster |
| transpose | 16 × 64 | 332.0 | 126.0 | 2.63× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 2,475.8 | 938.3 | 2.64× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,500.0 | 3,600.0 | 2.64× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 651.6 | 246.9 | 2.64× faster |
| integer equal | 3 elements, int64 | 242.8 | 92.0 | 2.64× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,300.0 | 3,900.0 | 2.64× faster |
| bitwise and | 3 elements | 245.2 | 92.8 | 2.64× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 580.1 | 219.5 | 2.64× faster |
| Output reuse: absolute | 4 × 512 × 8, reversed int64 input and stepped output | 14,907.8 | 5,634.8 | 2.65× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,271.9 | 858.6 | 2.65× faster |
| floor | 3 elements | 230.8 | 87.2 | 2.65× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 645.3 | 243.8 | 2.65× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,800.0 | 3,700.0 | 2.65× faster |
| Strided predicates: isnan | 4 × 8 × 4, float64, reversed batches, stepped last axis | 502.0 | 189.5 | 2.65× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 13,705.0 | 5,170.0 | 2.65× faster |
| greater | 3 elements | 247.9 | 93.5 | 2.65× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,327.3 | 877.7 | 2.65× faster |
| Output reuse: floor divide | 512 × 3, float64 | 7,154.8 | 2,697.3 | 2.65× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,507.4 | 944.9 | 2.65× faster |
| round.decimals | 1,024 elements | 2,361.0 | 889.7 | 2.65× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,900.0 | 2,600.0 | 2.65× faster |
| arange | 3 elements | 279.0 | 105.1 | 2.65× faster |
| shape | 3 elements | 193.0 | 72.7 | 2.65× faster |
| Array protocol: pickle | 3 int64 elements | 3,863.2 | 1,454.9 | 2.66× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 628.9 | 236.7 | 2.66× faster |
| integer greater | 3 elements, int64 | 242.6 | 91.3 | 2.66× faster |
| integer operator.positive | 3 elements, int64 | 232.8 | 87.6 | 2.66× faster |
| Column-major output: greater equal | 128 × 256, float64, transposed | 6,399.0 | 2,407.8 | 2.66× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,261.7 | 850.8 | 2.66× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,384.4 | 896.1 | 2.66× faster |
| Column-major output: less | 128 × 256, float64, transposed | 6,687.3 | 2,513.0 | 2.66× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 646.9 | 243.0 | 2.66× faster |
| integer greater equal | 3 elements, int64 | 246.9 | 92.7 | 2.66× faster |
| integer less equal | 3 elements, int64 | 240.1 | 90.1 | 2.66× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,050.0 | 2.67× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,200.0 | 4,200.0 | 2.67× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,400.0 | 3,900.0 | 2.67× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 2,388.7 | 895.3 | 2.67× faster |
| integer operator.invert | 3 elements, int64 | 247.6 | 92.7 | 2.67× faster |
| diagonal | 32 × 32 | 535.7 | 200.5 | 2.67× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 13,950.0 | 5,220.1 | 2.67× faster |
| Output reuse: bitwise or | 128 × 256, int64, column-major input and output | 8,925.2 | 3,339.5 | 2.67× faster |
| multiply | 3 elements | 245.5 | 91.8 | 2.67× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,298.0 | 858.2 | 2.68× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,250.0 | 4,200.0 | 2.68× faster |
| where(condition): 2d | 512 × 2 | 4,155.0 | 1,550.0 | 2.68× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,800.0 | 4,400.0 | 2.68× faster |
| Typed indices: take | 1,024 indices, transposed int64 matrix, wrap mode | 103,881.9 | 38,734.9 | 2.68× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,100.0 | 1,900.0 | 2.68× faster |
| integer pow | 3 elements, int64 | 241.6 | 90.0 | 2.68× faster |
| bitwise or | 3 elements | 245.4 | 91.4 | 2.68× faster |
| 3D vector unary plus | pre-existing rows | 248.9 | 92.7 | 2.69× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,396.5 | 891.4 | 2.69× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 420.3 | 156.3 | 2.69× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,500.0 | 1,300.0 | 2.69× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,500.0 | 1,300.0 | 2.69× faster |
| integer add | 3 elements, int64 | 242.6 | 90.1 | 2.69× faster |
| Output reuse: square | 8 × 3, float64 | 206.0 | 76.5 | 2.69× faster |
| nonzero | 3 elements | 431.8 | 160.3 | 2.69× faster |
| Output reuse: sqrt | 8 × 3, float64 | 200.7 | 74.5 | 2.69× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,347.7 | 871.1 | 2.70× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 642.6 | 238.3 | 2.70× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,600.0 | 4,300.0 | 2.70× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 443.4 | 164.1 | 2.70× faster |
| Column-major output: bitwise or | 128 × 256, int64, transposed | 8,577.3 | 3,172.8 | 2.70× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 570.3 | 210.9 | 2.70× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,900.0 | 4,400.0 | 2.70× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 1,780.5 | 658.2 | 2.71× faster |
| Output reuse: add | 32,768 elements, packed float64 | 8,822.1 | 3,259.5 | 2.71× faster |
| integer less | 3 elements, int64 | 252.9 | 93.4 | 2.71× faster |
| transpose | 1 × 3 | 338.5 | 125.0 | 2.71× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 650.0 | 239.8 | 2.71× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 12,200.0 | 4,500.0 | 2.71× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 290.2 | 106.8 | 2.72× faster |
| not equal | 3 elements | 248.4 | 91.4 | 2.72× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 686.3 | 252.3 | 2.72× faster |
| 2D vector unary plus | pre-existing rows | 250.4 | 92.0 | 2.72× faster |
| integer positive | 1,024 elements, int64 | 492.7 | 181.0 | 2.72× faster |
| Column-major output: greater | 128 × 256, float64, transposed | 6,370.5 | 2,338.8 | 2.72× faster |
| integer subtract | 3 elements, int64 | 244.2 | 89.6 | 2.73× faster |
| equal | 3 elements | 248.5 | 90.8 | 2.74× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,386.7 | 871.1 | 2.74× faster |
| Array method: min | 3 elements | 371.3 | 135.5 | 2.74× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 689.5 | 251.6 | 2.74× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,015.0 | 370.0 | 2.74× faster |
| bincount | 64 × 64, flattened, stepped float64 weights | 8,159.2 | 2,971.7 | 2.75× faster |
| Output reuse: sign | 8 × 3, float64 | 217.0 | 79.0 | 2.75× faster |
| invert | 1,024 elements | 510.0 | 185.5 | 2.75× faster |
| Arguments: reshape copy | 8 × 3, float64 | 734.7 | 267.0 | 2.75× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 428.1 | 155.5 | 2.75× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 656.2 | 238.3 | 2.75× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 975.0 | 353.9 | 2.76× faster |
| Array method: prod | 3 elements | 469.8 | 170.5 | 2.76× faster |
| full | 1,024 elements | 849.8 | 307.8 | 2.76× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,413.7 | 873.8 | 2.76× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 702.7 | 254.3 | 2.76× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 11,900.0 | 4,300.0 | 2.77× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 687.5 | 248.4 | 2.77× faster |
| Array method: max | 3 elements | 357.7 | 129.2 | 2.77× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,600.0 | 1,300.0 | 2.77× faster |
| operator.floordiv | 1,024 elements | 1,335.5 | 482.2 | 2.77× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 690.6 | 249.2 | 2.77× faster |
| integer operator.absolute | 1,024 elements, int64 | 507.9 | 183.2 | 2.77× faster |
| Output reuse: invert | 512 × 3, int64 | 507.0 | 182.7 | 2.78× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 674.2 | 242.6 | 2.78× faster |
| eye | 2 × 2 | 800.5 | 288.0 | 2.78× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,140.0 | 410.0 | 2.78× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,140.0 | 410.0 | 2.78× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,140.0 | 410.0 | 2.78× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 694.5 | 249.6 | 2.78× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 664.1 | 238.3 | 2.79× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 2,487.5 | 891.4 | 2.79× faster |
| integer power | 3 elements, int64 | 250.9 | 89.9 | 2.79× faster |
| less equal | 3 elements | 249.7 | 89.3 | 2.80× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,000.0 | 2.80× faster |
| bitwise xor | 3 elements | 256.5 | 91.6 | 2.80× faster |
| Array method: all | 1,024 elements | 808.2 | 288.4 | 2.80× faster |
| 3D vector negation | pre-existing rows | 252.1 | 89.9 | 2.80× faster |
| Arguments: unique equal nan | 512 elements | 7,210.1 | 2,570.0 | 2.81× faster |
| eye | 32 × 32 | 1,087.5 | 387.5 | 2.81× faster |
| Strided predicates: isfinite | 256 × 128, float64, fully reversed | 5,014.0 | 1,786.1 | 2.81× faster |
| bitwise invert | 1,024 elements | 547.5 | 195.0 | 2.81× faster |
| floor divide | 3 elements | 265.4 | 94.5 | 2.81× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 630.1 | 224.2 | 2.81× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,230.0 | 437.5 | 2.81× faster |
| Typed indices: take | 1,024 indices, int64 matrix, reversed 3D int64 indices | 2,276.5 | 808.8 | 2.81× faster |
| 2D vector negation | pre-existing rows | 252.8 | 89.8 | 2.82× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 2,518.4 | 894.5 | 2.82× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 706.7 | 251.0 | 2.82× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 707.0 | 251.0 | 2.82× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 1,100.0 | 2.82× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 1,100.0 | 2.82× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 718.0 | 254.7 | 2.82× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,700.0 | 4,500.0 | 2.82× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,405.5 | 852.3 | 2.82× faster |
| integer operator.invert | 1,024 elements, int64 | 505.4 | 178.9 | 2.83× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 662.5 | 234.4 | 2.83× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 658.2 | 232.8 | 2.83× faster |
| integer operator.positive | 1,024 elements, int64 | 504.0 | 178.1 | 2.83× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 711.5 | 251.3 | 2.83× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,100.0 | 1,800.0 | 2.83× faster |
| Output reuse: sum | 512 × 3, float64 | 4,669.3 | 1,647.8 | 2.83× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 657.8 | 232.0 | 2.84× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 378.9 | 133.6 | 2.84× faster |
| vector norm: ord=0, axis=0 | 512 elements | 1,980.5 | 698.0 | 2.84× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,415.6 | 851.2 | 2.84× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 652.3 | 229.7 | 2.84× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 950.0 | 2.84× faster |
| outer | 1,024 elements | 6,838.5 | 2,406.0 | 2.84× faster |
| mean | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 17,678.6 | 6,219.8 | 2.84× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,527.8 | 1,241.0 | 2.84× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,950.0 | 4,200.0 | 2.85× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,250.0 | 4,300.0 | 2.85× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,548.0 | 894.1 | 2.85× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,585.2 | 905.1 | 2.86× faster |
| count nonzero | 3 elements | 234.8 | 82.2 | 2.86× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,548.8 | 891.8 | 2.86× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 382.0 | 133.6 | 2.86× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 668.0 | 233.6 | 2.86× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,576.2 | 900.4 | 2.86× faster |
| Output reuse: nanmax across strided rows | 512 × 64, float64, step -1 | 14,926.2 | 5,216.5 | 2.86× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,300.0 | 2,200.0 | 2.86× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,600.0 | 4,400.0 | 2.86× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,600.0 | 4,400.0 | 2.86× faster |
| integer operator.less | 3 elements, int64 | 262.7 | 91.7 | 2.86× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,900.0 | 4,500.0 | 2.87× faster |
| full like | 3 elements | 665.5 | 231.8 | 2.87× faster |
| Output reuse: signbit | 8 × 3, float64 | 203.3 | 70.8 | 2.87× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,350.0 | 4,300.0 | 2.87× faster |
| fmin.different | 3 elements | 247.0 | 86.0 | 2.87× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,563.7 | 892.6 | 2.87× faster |
| integer operator.greater | 3 elements, int64 | 263.4 | 91.7 | 2.87× faster |
| integer operator.equal | 3 elements, int64 | 265.8 | 92.5 | 2.87× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,457.0 | 855.0 | 2.87× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,250.0 | 4,250.0 | 2.88× faster |
| mod | 3 elements | 253.1 | 87.8 | 2.88× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 668.4 | 231.6 | 2.89× faster |
| Output reuse: invert | 8 × 3, int64 | 205.0 | 71.0 | 2.89× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 13,000.0 | 4,500.0 | 2.89× faster |
| integer multiply | 3 elements, int64 | 246.1 | 85.1 | 2.89× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 16,500.0 | 5,700.0 | 2.89× faster |
| Output reuse: isnan | 8 × 3, float64 | 210.2 | 72.5 | 2.90× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 1,000.0 | 2.90× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,600.0 | 4,000.0 | 2.90× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 13,350.0 | 4,600.0 | 2.90× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 660.2 | 227.3 | 2.90× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,200.0 | 1,100.0 | 2.91× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 16,300.0 | 5,600.0 | 2.91× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 734.7 | 252.0 | 2.92× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,567.6 | 880.5 | 2.92× faster |
| integer operator.less equal | 3 elements, int64 | 263.7 | 90.4 | 2.92× faster |
| ones | 1,024 elements | 842.2 | 288.7 | 2.92× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 13,150.0 | 4,500.0 | 2.92× faster |
| Output reuse: abs | 8 × 3, float64 | 209.0 | 71.5 | 2.92× faster |
| Output reuse: isinf | 8 × 3, float64 | 210.5 | 72.0 | 2.92× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 689.8 | 235.9 | 2.92× faster |
| vstack | 1,024 elements | 1,795.0 | 612.5 | 2.93× faster |
| floor divide | 1,024 elements | 4,978.1 | 1,698.6 | 2.93× faster |
| flip | 3 elements | 365.0 | 124.5 | 2.93× faster |
| Output reuse: floor | 8 × 3, float64 | 209.7 | 71.5 | 2.93× faster |
| less | 3 elements | 265.0 | 90.3 | 2.93× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 673.0 | 229.3 | 2.94× faster |
| Output reuse: isfinite | 8 × 3, float64 | 209.3 | 71.3 | 2.94× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 720.3 | 245.3 | 2.94× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,350.0 | 800.0 | 2.94× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 697.7 | 237.5 | 2.94× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,500.0 | 850.0 | 2.94× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,500.0 | 850.0 | 2.94× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,596.9 | 882.8 | 2.94× faster |
| remainder | 3 elements | 270.7 | 92.0 | 2.94× faster |
| Output reuse: nanmax along axis 0 | 8 × 33, float64, finite/NaN | 1,644.2 | 558.5 | 2.94× faster |
| left shift | 3 elements | 247.6 | 84.1 | 2.94× faster |
| variable-count repeat | 512 elements, int64, reversed | 10,600.5 | 3,600.0 | 2.94× faster |
| Output reuse: copysign | 512 × 3, float64 | 983.2 | 333.8 | 2.95× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,090.0 | 370.0 | 2.95× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 950.0 | 2.95× faster |
| squeeze | 1 × 3 | 255.2 | 86.5 | 2.95× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,100.0 | 4,100.0 | 2.95× faster |
| sort | 3 elements, non-monotonic | 587.0 | 198.8 | 2.95× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,550.0 | 4,250.0 | 2.95× faster |
| random.rand | 1,024 elements | 3,737.0 | 1,265.5 | 2.95× faster |
| Output reuse: rint | 8 × 3, float64 | 201.7 | 68.3 | 2.95× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,510.2 | 850.0 | 2.95× faster |
| Output reuse: negative | 8 × 3, float64 | 209.2 | 70.8 | 2.95× faster |
| full like | 1,024 elements | 963.8 | 325.8 | 2.96× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,338.8 | 452.3 | 2.96× faster |
| right shift | 3 elements | 249.6 | 84.2 | 2.96× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 3,913.5 | 1,318.3 | 2.97× faster |
| Strided predicates: isnan | 8 × 16, float64, fully reversed | 391.5 | 131.7 | 2.97× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 1,808.6 | 607.4 | 2.98× faster |
| Order queries: searchsorted | 64 float64 values, 4 × 4 queries, strided | 890.7 | 299.0 | 2.98× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 691.4 | 232.0 | 2.98× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,750.0 | 3,600.0 | 2.99× faster |
| copy | 3 elements | 322.5 | 108.0 | 2.99× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,183.6 | 731.2 | 2.99× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 672.3 | 225.0 | 2.99× faster |
| flip | 1,024 elements | 368.3 | 123.2 | 2.99× faster |
| random.rand | 3 elements | 438.0 | 146.5 | 2.99× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,696.5 | 901.2 | 2.99× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,800.0 | 1,600.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,400.0 | 800.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,600.0 | 1,200.0 | 3.00× faster |
| in-place floor divide | 1,024 elements | 1,800.0 | 600.0 | 3.00× faster |
| Strided predicates: isinf | 256 × 128, float64, fully reversed | 5,316.5 | 1,771.8 | 3.00× faster |
| Output reuse: logical xor | 128 × 256, float64, column-major input and output | 19,118.7 | 6,370.2 | 3.00× faster |
| Output reuse: ceil | 8 × 3, float64 | 207.7 | 69.2 | 3.00× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,546.5 | 848.4 | 3.00× faster |
| Array method: any | 3 elements | 766.5 | 255.2 | 3.00× faster |
| interp.periodic | 1,024 elements | 26,198.2 | 8,684.2 | 3.02× faster |
| random.randint | 1,024 elements | 8,755.3 | 2,894.0 | 3.03× faster |
| Strided predicates: isfinite | 8 × 16, float64, fully reversed | 402.0 | 132.7 | 3.03× faster |
| Arguments: bincount weights | 512 elements | 970.0 | 320.0 | 3.03× faster |
| Slice assignment | 64 × 48 × 8, int64 to float64, reversed middle axis | 12,488.1 | 4,119.6 | 3.03× faster |
| 3D vector component-wise multiplication | pre-existing rows | 282.3 | 93.1 | 3.03× faster |
| Output reuse: trunc | 8 × 3, float64 | 209.3 | 69.0 | 3.03× faster |
| fliplr | 1,024 elements | 300.2 | 98.8 | 3.04× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 376.5 | 123.7 | 3.04× faster |
| fliplr | 3 elements | 301.5 | 99.0 | 3.05× faster |
| integer operator.not equal | 3 elements, int64 | 267.1 | 87.7 | 3.05× faster |
| Column-major output: logical xor | 128 × 256, float64, transposed | 19,191.5 | 6,298.8 | 3.05× faster |
| 2D vector component-wise multiplication | pre-existing rows | 282.9 | 92.8 | 3.05× faster |
| 3D vector addition | pre-existing rows | 285.7 | 93.7 | 3.05× faster |
| 2D vector addition | pre-existing rows | 281.3 | 92.2 | 3.05× faster |
| 3D vector subtraction | pre-existing rows | 282.1 | 92.4 | 3.05× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 952.3 | 311.7 | 3.06× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,700.0 | 3,500.0 | 3.06× faster |
| 2D vector subtraction | pre-existing rows | 280.3 | 91.6 | 3.06× faster |
| int64 | scalar 3 | 215.0 | 70.2 | 3.06× faster |
| Strided predicates: signbit | 256 × 128, float64, fully reversed | 4,963.2 | 1,619.6 | 3.06× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,600.0 | 1,500.0 | 3.07× faster |
| sum | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 3,309.0 | 1,078.8 | 3.07× faster |
| Arguments: interp period | 512 elements | 9,795.0 | 3,190.0 | 3.07× faster |
| Output reuse: positive | 8 × 3, float64 | 210.5 | 68.5 | 3.07× faster |
| int64 | scalar 1,024 | 215.2 | 70.0 | 3.07× faster |
| Truth queries: count nonzero | 8 × 32 × 32, float64, stepped last axis, axis 0 | 8,141.3 | 2,647.0 | 3.08× faster |
| integer operator.greater equal | 3 elements, int64 | 270.5 | 87.6 | 3.09× faster |
| intp | scalar 1,024 | 215.5 | 69.7 | 3.09× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 1,000.0 | 3.10× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 1,000.0 | 3.10× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,900.0 | 1,900.0 | 3.11× faster |
| interp | 16 × 16, strided float64 queries, 2 samples | 1,457.3 | 469.2 | 3.11× faster |
| Strided predicates: signbit | 8 × 16, float64, fully reversed | 379.2 | 122.0 | 3.11× faster |
| Strided predicates: isinf | 8 × 16, float64, fully reversed | 397.0 | 127.7 | 3.11× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 899.9 | 3.11× faster |
| sum | 4 × 4 × 8 × 8, int64, strided axes (0, 2) | 3,084.3 | 991.0 | 3.11× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,850.0 | 2,200.0 | 3.11× faster |
| variable-count repeat | 512 elements, float64, reversed | 10,600.0 | 3,400.0 | 3.12× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 3,900.0 | 1,250.0 | 3.12× faster |
| intp | scalar 3 | 217.5 | 69.7 | 3.12× faster |
| Output reuse: nanmin across strided rows | 512 × 64, float64, step -1 | 16,067.5 | 5,146.5 | 3.12× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,500.0 | 800.0 | 3.12× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,500.0 | 800.0 | 3.12× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,500.0 | 800.0 | 3.12× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,500.0 | 800.0 | 3.12× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,500.0 | 800.0 | 3.12× faster |
| 3D vector component-wise division | pre-existing rows | 272.9 | 87.3 | 3.13× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 420.3 | 134.4 | 3.13× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,240.0 | 395.0 | 3.14× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,193.0 | 698.5 | 3.14× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 700.0 | 3.14× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,200.0 | 700.0 | 3.14× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 13,200.0 | 4,200.0 | 3.14× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,600.1 | 2,100.0 | 3.14× faster |
| Output reuse: hypot | 8 × 3, float64 | 431.3 | 137.0 | 3.15× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 1,809.4 | 574.2 | 3.15× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,600.0 | 4,950.0 | 3.15× faster |
| trace | 32 × 32 | 802.5 | 254.0 | 3.16× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,800.0 | 5,000.0 | 3.16× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,344.5 | 425.1 | 3.16× faster |
| frombuffer.offset | 1,024 elements | 452.0 | 142.8 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,800.0 | 1,200.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| Arguments: fromiter count | 512 Python integers | 6,970.0 | 2,200.0 | 3.17× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 2,060.0 | 650.0 | 3.17× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 2,841.0 | 893.4 | 3.18× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,300.0 | 4,800.0 | 3.19× faster |
| Output reuse: fmax | 8 × 3, float64 | 346.3 | 108.5 | 3.19× faster |
| fromiter | 1,024 elements | 13,450.3 | 4,204.0 | 3.20× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 16,000.0 | 5,000.0 | 3.20× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,400.0 | 2,000.0 | 3.20× faster |
| Output reuse: fabs | 8 × 3, float64 | 221.0 | 69.0 | 3.20× faster |
| count nonzero | 1,024 elements | 535.3 | 166.5 | 3.22× faster |
| Arguments: take clip | 512 × 3, float64 | 1,930.0 | 600.0 | 3.22× faster |
| Order queries: argmax | 256 × 128 float64, axis 1 | 11,926.0 | 3,701.8 | 3.22× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 900.0 | 3.22× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 900.0 | 3.22× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 900.0 | 3.22× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 900.0 | 3.22× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 900.0 | 3.22× faster |
| Output reuse: fmin | 8 × 3, float64 | 345.5 | 107.2 | 3.22× faster |
| Array protocol: repr | 1,024 int64 elements | 17,519.0 | 5,435.2 | 3.22× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 7,100.0 | 2,200.0 | 3.23× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 1,919.9 | 594.5 | 3.23× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,200.0 | 1,300.0 | 3.23× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,100.0 | 650.0 | 3.23× faster |
| random.uniform | 1,024 elements | 4,732.0 | 1,464.3 | 3.23× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,200.0 | 4,700.0 | 3.23× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 1,944.5 | 600.0 | 3.24× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,950.0 | 600.0 | 3.25× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 800.0 | 3.25× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 800.0 | 3.25× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,600.0 | 800.0 | 3.25× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 800.0 | 3.25× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 688.3 | 211.7 | 3.25× faster |
| squared length | 128 values, stepped bool | 223.0 | 68.5 | 3.26× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,129.7 | 653.9 | 3.26× faster |
| integer operator.add | 3 elements, int64 | 264.3 | 81.1 | 3.26× faster |
| integer operator.power | 1,024 elements, int64 | 1,632.7 | 500.9 | 3.26× faster |
| Array protocol: iter | 3 int64 elements | 470.6 | 144.1 | 3.27× faster |
| integer operator.multiply | 3 elements, int64 | 265.8 | 81.3 | 3.27× faster |
| array equiv | 1,024 elements | 1,432.0 | 438.0 | 3.27× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,700.0 | 4,800.0 | 3.27× faster |
| integer operator.bitwise or | 3 elements, int64 | 278.5 | 85.1 | 3.27× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 1,880.5 | 574.6 | 3.27× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 1,100.0 | 3.27× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 7,200.0 | 2,200.0 | 3.27× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,200.0 | 2,200.0 | 3.27× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,944.5 | 899.6 | 3.27× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 683.2 | 208.6 | 3.28× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 2,699.2 | 823.8 | 3.28× faster |
| Truth queries: any | 8 × 32 × 32, float64, stepped last axis, all zeros | 5,022.3 | 1,532.5 | 3.28× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,950.0 | 900.0 | 3.28× faster |
| integer operator.bitwise and | 3 elements, int64 | 267.7 | 81.6 | 3.28× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 688.7 | 209.4 | 3.29× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 643.4 | 195.3 | 3.29× faster |
| array equal | 1,024 elements | 1,185.0 | 359.5 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| logical xor | 1,024 elements | 925.7 | 280.5 | 3.30× faster |
| trace | 1 × 3 | 801.0 | 242.7 | 3.30× faster |
| arange | 1,024 elements | 650.5 | 196.9 | 3.30× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,956.2 | 893.7 | 3.31× faster |
| broadcast arrays | 1,024 elements | 962.0 | 290.8 | 3.31× faster |
| integer power | 1,024 elements, int64 | 1,542.6 | 466.1 | 3.31× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,821.5 | 852.3 | 3.31× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,650.0 | 800.0 | 3.31× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,821.5 | 851.6 | 3.31× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 16,250.0 | 4,900.0 | 3.32× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 673.8 | 203.1 | 3.32× faster |
| operator.xor | 3 elements | 273.5 | 82.4 | 3.32× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,981.6 | 897.7 | 3.32× faster |
| integer pow | 1,024 elements, int64 | 1,548.9 | 466.0 | 3.32× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,930.0 | 580.0 | 3.33× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 1,927.7 | 579.3 | 3.33× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,821.5 | 847.3 | 3.33× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,000.0 | 4,500.0 | 3.33× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,300.0 | 690.0 | 3.33× faster |
| frombuffer.offset | 3 elements | 480.0 | 144.0 | 3.33× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,838.7 | 850.8 | 3.34× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 7,350.0 | 2,200.0 | 3.34× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,276.2 | 681.2 | 3.34× faster |
| Strided predicates: signbit | 4 × 8 × 4, int64, reversed batches, stepped last axis | 560.5 | 167.7 | 3.34× faster |
| integer operator.subtract | 3 elements, int64 | 267.8 | 80.0 | 3.35× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,910.0 | 570.0 | 3.35× faster |
| Overlapping slice assignment | 128 × 31, stepped int64 | 3,103.5 | 926.0 | 3.35× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,969.9 | 884.8 | 3.36× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,999.6 | 891.8 | 3.36× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,995.7 | 890.6 | 3.36× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,986.7 | 887.5 | 3.37× faster |
| Output reuse: add | 8 × 3, float64 | 349.5 | 103.8 | 3.37× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,147.3 | 340.7 | 3.37× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,400.0 | 1,900.0 | 3.37× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,400.0 | 1,900.0 | 3.37× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,190.0 | 650.0 | 3.37× faster |
| matmul | 3 elements | 456.5 | 135.4 | 3.37× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, stepped int64 indices | 5,126.2 | 1,520.2 | 3.37× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,404.8 | 416.5 | 3.37× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 909.5 | 269.5 | 3.37× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,229.7 | 957.0 | 3.37× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 800.0 | 3.38× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,700.0 | 799.9 | 3.38× faster |
| Output reuse: copysign | 8 × 3, float64 | 338.7 | 100.3 | 3.38× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,132.4 | 924.2 | 3.39× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,376.2 | 699.2 | 3.40× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,700.0 | 500.0 | 3.40× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,700.0 | 500.0 | 3.40× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,700.0 | 500.0 | 3.40× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,800.0 | 2,000.0 | 3.40× faster |
| vstack | 3 elements | 1,323.5 | 389.0 | 3.40× faster |
| cumprod | 1,024 elements | 4,460.2 | 1,309.8 | 3.41× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,500.0 | 2,200.0 | 3.41× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 850.0 | 3.41× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,050.0 | 600.0 | 3.42× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,100.0 | 1,200.0 | 3.42× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,050.0 | 600.0 | 3.42× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,050.0 | 600.0 | 3.42× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,050.0 | 600.0 | 3.42× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,050.0 | 600.0 | 3.42× faster |
| operator.left shift | 3 elements | 282.1 | 82.5 | 3.42× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,500.0 | 1,900.0 | 3.42× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,500.0 | 1,900.0 | 3.42× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,061.7 | 894.9 | 3.42× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,395.7 | 700.0 | 3.42× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,276.9 | 664.8 | 3.42× faster |
| linspace: dtype=float64 | 512 samples | 3,530.0 | 1,030.0 | 3.43× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,000.0 | 1,750.0 | 3.43× faster |
| vecdot | 3 elements | 420.5 | 122.3 | 3.44× faster |
| flatnonzero | 3 elements | 798.0 | 232.0 | 3.44× faster |
| broadcast arrays | 3 elements | 967.0 | 281.0 | 3.44× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 1,922.7 | 558.6 | 3.44× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 900.0 | 3.44× faster |
| diff | 1,024 elements | 1,733.3 | 502.5 | 3.45× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,450.0 | 1,000.0 | 3.45× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,900.0 | 2,000.0 | 3.45× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,435.0 | 705.0 | 3.45× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 550.0 | 3.45× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 550.0 | 3.45× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 550.0 | 3.45× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 550.0 | 3.45× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 550.0 | 3.45× faster |
| array equiv | 3 elements | 1,117.0 | 323.0 | 3.46× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 548.8 | 158.6 | 3.46× faster |
| operator.right shift | 3 elements | 281.8 | 81.3 | 3.47× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 576.2 | 166.0 | 3.47× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 550.8 | 158.6 | 3.47× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,300.0 | 2,100.0 | 3.48× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,650.0 | 2,200.0 | 3.48× faster |
| integer mod | 1,024 elements, int64 | 1,672.2 | 480.4 | 3.48× faster |
| argsort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 4,659.5 | 1,334.7 | 3.49× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,349.5 | 2,100.0 | 3.50× faster |
| diff | 3 elements | 1,437.8 | 410.8 | 3.50× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 800.0 | 3.50× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 800.0 | 3.50× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 800.0 | 3.50× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,750.0 | 500.0 | 3.50× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 800.0 | 3.50× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,559.8 | 730.5 | 3.50× faster |
| Output reuse: multiply | 8 × 3, float64 | 340.0 | 97.0 | 3.51× faster |
| inner | 4,096 values per vector, 8 × 8 Boolean inner products | 845.3 | 241.0 | 3.51× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 575.8 | 164.1 | 3.51× faster |
| positive | 1,024 elements | 656.5 | 186.9 | 3.51× faster |
| Output reuse: remainder | 512 × 3, float64 | 7,332.5 | 2,087.3 | 3.51× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,500.0 | 1,850.0 | 3.51× faster |
| Array method: prod | 1,024 elements | 1,791.0 | 508.8 | 3.52× faster |
| bincount | 16 × 16, flattened, stepped float64 weights | 970.8 | 275.7 | 3.52× faster |
| argsort | 16 × 64, int64, wide range, strided axis 0 | 4,922.2 | 1,397.7 | 3.52× faster |
| Output reuse: nanmin across rows | 512 × 64, float64 | 11,765.2 | 3,339.5 | 3.52× faster |
| clip | 16 × 16, int64, broadcast array bounds | 2,069.0 | 587.2 | 3.52× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 7,050.0 | 2,000.0 | 3.52× faster |
| Output reuse: subtract | 8 × 3, float64 | 339.5 | 96.3 | 3.53× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 554.3 | 157.0 | 3.53× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 552.3 | 156.2 | 3.54× faster |
| isclose | 128 × 128, strided float64, broadcast column | 47,351.9 | 13,364.2 | 3.54× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,900.0 | 1,100.0 | 3.55× faster |
| identity | 32 × 32 | 1,469.8 | 414.2 | 3.55× faster |
| count nonzero | 128 values, packed bool | 195.3 | 55.0 | 3.55× faster |
| Output reuse: nanmax across rows | 512 × 64, float64 | 11,936.5 | 3,357.5 | 3.56× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,400.0 | 1,800.0 | 3.56× faster |
| Output reuse: divide | 8 × 3, float64 | 331.0 | 93.0 | 3.56× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,066.4 | 580.5 | 3.56× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,300.0 | 2,050.0 | 3.56× faster |
| Output reuse: sqrt | 4 × 512 × 8, stepped int64 input and float64 output | 11,438.0 | 3,203.7 | 3.57× faster |
| Array method: sum | 1,024 elements | 550.7 | 154.1 | 3.57× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,800.0 | 1,900.0 | 3.58× faster |
| integer remainder | 1,024 elements, int64 | 1,748.8 | 488.5 | 3.58× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,300.0 | 1,200.0 | 3.58× faster |
| logical not | 1,024 elements | 722.1 | 201.5 | 3.58× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,699.7 | 474.2 | 3.58× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, row-major output | 484.0 | 135.0 | 3.59× faster |
| Output reuse: mean | 512 × 3, float64 | 5,869.8 | 1,634.5 | 3.59× faster |
| allclose | 128 × 128, strided float64, broadcast column | 48,464.2 | 13,469.2 | 3.60× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 500.0 | 3.60× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,800.0 | 500.0 | 3.60× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,800.0 | 500.0 | 3.60× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 500.0 | 3.60× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,800.0 | 500.0 | 3.60× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,800.0 | 500.0 | 3.60× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,850.0 | 1,900.0 | 3.61× faster |
| Output reuse: invert | 4 × 512 × 8, reversed bool input and stepped output | 10,886.3 | 3,019.5 | 3.61× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,250.0 | 900.0 | 3.61× faster |
| argmax | 1,024 elements | 1,107.8 | 306.5 | 3.61× faster |
| take | 1,024 elements | 1,369.0 | 378.5 | 3.62× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,150.0 | 1,700.0 | 3.62× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 2,843.4 | 785.2 | 3.62× faster |
| mod | 1,024 elements | 4,968.8 | 1,370.1 | 3.63× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,549.5 | 427.0 | 3.63× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 721.5 | 198.8 | 3.63× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,900.0 | 1,900.0 | 3.63× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,330.8 | 366.3 | 3.63× faster |
| squared length | 128 values, packed bool | 196.5 | 54.0 | 3.64× faster |
| 2D vector addition | indexed row, tuple as left operand | 512.1 | 140.7 | 3.64× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,541.8 | 698.3 | 3.64× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 850.0 | 3.65× faster |
| 2D vector addition | indexed row, tuple as right operand | 511.8 | 140.1 | 3.65× faster |
| inner | 64 values per vector, 8 × 8 Boolean inner products | 871.0 | 238.2 | 3.66× faster |
| Output reuse: right shift | 512 × 3, int64 | 707.5 | 193.0 | 3.67× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,200.0 | 600.0 | 3.67× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,200.0 | 600.0 | 3.67× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,200.0 | 600.0 | 3.67× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,300.0 | 900.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,300.0 | 900.0 | 3.67× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,300.0 | 900.0 | 3.67× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 600.0 | 3.67× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 600.0 | 3.67× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,200.0 | 600.0 | 3.67× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,600.0 | 1,800.0 | 3.67× faster |
| in-place mod | 1,024 elements | 2,200.0 | 600.0 | 3.67× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 2,868.8 | 780.1 | 3.68× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 727.3 | 197.7 | 3.68× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,250.0 | 610.0 | 3.69× faster |
| integer operator.matmul | 3 elements, int64 | 472.7 | 128.1 | 3.69× faster |
| Output reuse: left shift | 512 × 3, int64 | 706.0 | 191.3 | 3.69× faster |
| 2D repeat, axis 0 | 8 × 12, count 2 | 704.8 | 190.5 | 3.70× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,000.0 | 270.0 | 3.70× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 493.0 | 133.1 | 3.70× faster |
| 3D vector addition | indexed row, tuple as right operand | 519.7 | 140.1 | 3.71× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 700.0 | 3.71× faster |
| Arguments: index range | 512 × 3, float64 | 17,125.0 | 4,610.0 | 3.71× faster |
| Output reuse: logical not | 512 × 3, float64 | 923.8 | 248.5 | 3.72× faster |
| identity | 2 × 2 | 1,166.5 | 313.5 | 3.72× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,080.0 | 290.0 | 3.72× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,160.0 | 580.0 | 3.72× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,100.0 | 1,100.0 | 3.73× faster |
| dot | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 176,874.3 | 47,384.0 | 3.73× faster |
| ravel multi index | 3 elements | 652.3 | 174.7 | 3.73× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,925.0 | 515.0 | 3.74× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,630.5 | 703.1 | 3.74× faster |
| ix  | 3 elements | 1,662.4 | 443.9 | 3.74× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,750.0 | 1,000.0 | 3.75× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,250.0 | 600.0 | 3.75× faster |
| array equal | 3 elements | 921.8 | 245.5 | 3.75× faster |
| Output reuse: nanmax | 512 × 3, float64 | 9,520.8 | 2,535.3 | 3.76× faster |
| ravel multi index | 64 × 64, broadcast, per-axis modes | 22,315.7 | 5,941.5 | 3.76× faster |
| Output reuse: positive | 512 × 3, float64 | 757.3 | 201.0 | 3.77× faster |
| Output reuse: hypot | 512 × 3, float64 | 5,227.0 | 1,386.5 | 3.77× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,219.1 | 853.1 | 3.77× faster |
| Arguments: clip bounds | 512 × 3, float64 | 1,850.0 | 490.0 | 3.78× faster |
| 2D repeat, axis 1 | 48 × 64, count 2 | 4,746.0 | 1,257.0 | 3.78× faster |
| divmod | 3 elements | 556.3 | 147.3 | 3.78× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,400.0 | 900.0 | 3.78× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,400.0 | 900.0 | 3.78× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,400.0 | 900.0 | 3.78× faster |
| stack | 1,024 elements | 1,849.3 | 488.7 | 3.78× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 930.7 | 245.8 | 3.79× faster |
| Output reuse: minimum | 8 × 3, float64 | 364.8 | 96.3 | 3.79× faster |
| remainder | 1,024 elements | 5,193.8 | 1,369.2 | 3.79× faster |
| ix  | 1,024 elements | 1,764.2 | 464.6 | 3.80× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,800.0 | 1,000.0 | 3.80× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| inner | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 180,022.1 | 47,308.5 | 3.81× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,710.0 | 1,500.0 | 3.81× faster |
| linspace: dtype=int64 | 512 samples | 4,229.9 | 1,110.0 | 3.81× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 509.9 | 133.8 | 3.81× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,100.0 | 1,600.0 | 3.81× faster |
| rollaxis | 16 × 64 | 545.5 | 143.0 | 3.81× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 1,728.1 | 452.7 | 3.82× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 550.0 | 3.82× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 509.2 | 133.2 | 3.82× faster |
| Output reuse: maximum | 8 × 3, float64 | 369.0 | 96.5 | 3.82× faster |
| Array method: any | 1,024 elements | 935.7 | 244.7 | 3.82× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 511.2 | 133.6 | 3.83× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 2,575.8 | 673.1 | 3.83× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 499.8 | 130.6 | 3.83× faster |
| Strided predicates: isfinite | 4 × 8 × 4, int64, reversed batches, stepped last axis | 483.0 | 126.2 | 3.83× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 544.1 | 142.0 | 3.83× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,600.0 | 1,200.0 | 3.83× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,300.0 | 600.0 | 3.83× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 2,585.9 | 673.8 | 3.84× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,476.0 | 384.3 | 3.84× faster |
| rollaxis | 1 × 3 | 552.2 | 143.7 | 3.84× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,000.0 | 1,300.0 | 3.85× faster |
| Output reuse: logical not | 128 × 256, float64, column-major input and output | 13,476.0 | 3,503.7 | 3.85× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 517.7 | 134.2 | 3.86× faster |
| linspace: retstep=True | 512 samples | 3,280.0 | 850.0 | 3.86× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 422.8 | 109.1 | 3.88× faster |
| where | 1,024 elements | 1,101.3 | 284.1 | 3.88× faster |
| 3D vector addition | indexed row, tuple as left operand | 523.8 | 135.0 | 3.88× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,500.0 | 900.0 | 3.89× faster |
| where | 3 elements | 484.9 | 124.6 | 3.89× faster |
| dot | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 26,330.2 | 6,755.7 | 3.90× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,900.0 | 1,000.0 | 3.90× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,950.0 | 500.0 | 3.90× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 526.9 | 135.0 | 3.90× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,257.0 | 578.1 | 3.90× faster |
| Output reuse: nanmin along axis 0 | 8 × 33, float64, finite/NaN | 1,719.7 | 440.2 | 3.91× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,700.0 | 1,200.0 | 3.92× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 622.3 | 158.6 | 3.92× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 1,729.7 | 440.6 | 3.93× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 526.9 | 134.2 | 3.93× faster |
| linalg.norm | 1,024 elements | 1,240.8 | 315.5 | 3.93× faster |
| Array method: sum | 3 elements | 357.2 | 90.8 | 3.93× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 621.1 | 157.8 | 3.94× faster |
| Truth queries: count nonzero | 512 × 64, float64, packed, axis 0 | 17,352.3 | 4,398.8 | 3.94× faster |
| dot | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 23,439.0 | 5,940.2 | 3.95× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 625.0 | 158.2 | 3.95× faster |
| Arguments: searchsorted right | 512 elements | 830.0 | 210.0 | 3.95× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 527.4 | 133.4 | 3.95× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 518.2 | 131.0 | 3.96× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,187.1 | 805.1 | 3.96× faster |
| 2D vector addition | existing row, tuple as left operand | 428.0 | 108.1 | 3.96× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 628.5 | 158.6 | 3.96× faster |
| ones like | 1,024 elements | 1,193.5 | 300.8 | 3.97× faster |
| Order queries: searchsorted | 4,096 int64 values, 32 × 32 queries, strided | 10,481.0 | 2,639.0 | 3.97× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 724.2 | 182.0 | 3.98× faster |
| linspace: dtype=bool | 512 samples | 3,900.0 | 980.0 | 3.98× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 628.5 | 157.8 | 3.98× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,600.0 | 900.0 | 4.00× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,600.0 | 900.0 | 4.00× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,600.0 | 900.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,600.0 | 900.0 | 4.00× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,600.0 | 900.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 900.0 | 4.00× faster |
| Column-major output: logical not | 128 × 256, float64, transposed | 14,150.3 | 3,533.0 | 4.01× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,622.3 | 654.7 | 4.01× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 543.2 | 135.6 | 4.01× faster |
| Broadcast assignment | 4 × 8 × 32 × 2, stepped float64 | 3,269.0 | 814.5 | 4.01× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 434.0 | 107.6 | 4.03× faster |
| Order queries: searchsorted | 64 int64 values, 4 × 4 queries, strided | 874.8 | 216.8 | 4.04× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,059.8 | 510.2 | 4.04× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,850.0 | 1,200.0 | 4.04× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 637.9 | 157.8 | 4.04× faster |
| matmul | 1,024 elements | 888.5 | 219.6 | 4.05× faster |
| integer true divide | 3 elements, int64 | 523.2 | 129.2 | 4.05× faster |
| Arguments: take clip | 8 × 3, float64 | 802.0 | 198.0 | 4.05× faster |
| inner | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 23,242.7 | 5,734.7 | 4.05× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 740.2 | 182.3 | 4.06× faster |
| integer divide | 3 elements, int64 | 523.9 | 129.0 | 4.06× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,250.0 | 800.0 | 4.06× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 733.6 | 180.5 | 4.06× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,620.0 | 890.0 | 4.07× faster |
| linalg.norm | 8 × 6, float64, ord='nuc' | 10,917.6 | 2,683.5 | 4.07× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 434.0 | 106.6 | 4.07× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 739.8 | 181.6 | 4.07× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,100.0 | 1,250.0 | 4.08× faster |
| 3D vector subtraction | existing row, tuple as right operand | 448.9 | 110.0 | 4.08× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,900.0 | 1,200.0 | 4.08× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,450.0 | 600.0 | 4.08× faster |
| Output reuse: sum Boolean rows | 512 × 64, bool | 12,285.0 | 3,003.8 | 4.09× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 763.7 | 186.7 | 4.09× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 744.5 | 182.0 | 4.09× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 741.8 | 180.5 | 4.11× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,700.0 | 900.0 | 4.11× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 728.9 | 177.3 | 4.11× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 746.9 | 181.3 | 4.12× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 630.9 | 153.1 | 4.12× faster |
| squared distance | 1,024 elements | 1,376.3 | 333.9 | 4.12× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 631.3 | 153.1 | 4.12× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 839.3 | 203.5 | 4.12× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 800.0 | 4.12× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,300.0 | 800.0 | 4.12× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,300.0 | 800.0 | 4.12× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,300.0 | 800.0 | 4.12× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,300.0 | 800.0 | 4.12× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 746.1 | 180.5 | 4.13× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,071.1 | 500.8 | 4.14× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 452.6 | 109.4 | 4.14× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,130.1 | 1,720.0 | 4.15× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 1,746.1 | 421.1 | 4.15× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 635.5 | 153.1 | 4.15× faster |
| hstack | 1,024 elements | 1,424.4 | 343.0 | 4.15× faster |
| zeros like: dtype=bool | 8 elements | 790.0 | 190.0 | 4.16× faster |
| 2D vector addition | existing row, tuple as right operand | 427.9 | 102.9 | 4.16× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,500.0 | 600.0 | 4.17× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,500.0 | 600.0 | 4.17× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,750.0 | 900.0 | 4.17× faster |
| repeat | 1,024 elements | 1,911.3 | 458.2 | 4.17× faster |
| Order queries: argmax | 8 × 16 float64, axis 1 | 908.8 | 217.7 | 4.17× faster |
| Output reuse: cumsum | 512 × 32, float64, reversed, flattened | 61,923.9 | 14,768.3 | 4.19× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,478.9 | 1,067.6 | 4.20× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,457.0 | 1,062.1 | 4.20× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,100.0 | 500.0 | 4.20× faster |
| broadcast shapes | 3 elements | 905.5 | 215.5 | 4.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 706.2 | 168.0 | 4.20× faster |
| operator.matmul | 3 elements | 458.5 | 109.0 | 4.21× faster |
| interp.unordered | 3 elements | 572.2 | 136.0 | 4.21× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,050.0 | 1,200.0 | 4.21× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,620.0 | 860.0 | 4.21× faster |
| Arguments: ones like shape | 8 × 3, float64 | 855.8 | 203.2 | 4.21× faster |
| broadcast shapes | 1,024 elements | 922.5 | 218.8 | 4.22× faster |
| mean | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 4,619.3 | 1,095.5 | 4.22× faster |
| full | 3 elements | 521.8 | 123.7 | 4.22× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 185.2 | 43.8 | 4.23× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,600.0 | 850.0 | 4.24× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 773.4 | 182.4 | 4.24× faster |
| 2D vector subtraction | existing row, tuple as right operand | 436.7 | 102.8 | 4.25× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 400.0 | 4.25× faster |
| array | 1,024 elements | 18,951.0 | 4,453.7 | 4.26× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 714.5 | 167.6 | 4.26× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,378.1 | 557.0 | 4.27× faster |
| interp | 3 elements | 573.8 | 134.3 | 4.27× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,700.0 | 1,100.0 | 4.27× faster |
| 3D vector addition | existing row, tuple as left operand | 445.3 | 104.2 | 4.27× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 778.1 | 182.0 | 4.28× faster |
| Arguments: full like shape | 8 × 3, float64 | 845.0 | 197.5 | 4.28× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 187.5 | 43.7 | 4.29× faster |
| Array protocol: reversed | 1,024 int64 elements | 22,724.6 | 5,296.3 | 4.29× faster |
| 2D vector subtraction | existing row, tuple as left operand | 445.5 | 103.8 | 4.29× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 737.9 | 171.9 | 4.29× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 448.6 | 104.5 | 4.29× faster |
| sort | 16 × 64, bool, strided axis 0 | 13,342.2 | 3,105.2 | 4.30× faster |
| 3D vector addition | existing row, tuple as right operand | 445.7 | 103.6 | 4.30× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 444.9 | 103.4 | 4.30× faster |
| cumsum | 1,024 elements | 4,424.5 | 1,028.0 | 4.30× faster |
| Arguments: take wrap | 8 × 3, float64 | 817.5 | 189.0 | 4.33× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 189.1 | 43.7 | 4.33× faster |
| sort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 4,974.0 | 1,148.5 | 4.33× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 182.8 | 42.2 | 4.33× faster |
| argsort | 16 × 64, finite float64, strided axis 0 | 6,469.7 | 1,492.5 | 4.33× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,145.8 | 263.7 | 4.35× faster |
| meshgrid | two 32-element vectors | 8,098.2 | 1,860.5 | 4.35× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,050.0 | 700.0 | 4.36× faster |
| vecdot | 4,096 values per vector, stepped bool vectors, first pair true | 379.0 | 86.8 | 4.37× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 191.4 | 43.8 | 4.37× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,063.0 | 243.2 | 4.37× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,420.0 | 1,240.0 | 4.37× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 758.2 | 173.4 | 4.37× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,500.0 | 800.0 | 4.38× faster |
| deg2rad | 1,024 elements | 1,231.4 | 281.1 | 4.38× faster |
| 2D vector cross product | pre-existing rows | 350.9 | 80.1 | 4.38× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 760.9 | 173.4 | 4.39× faster |
| Output reuse: equal | 8 × 3, float64 | 346.7 | 79.0 | 4.39× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,103.5 | 706.2 | 4.39× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 454.4 | 103.3 | 4.40× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,200.0 | 500.0 | 4.40× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,200.0 | 500.0 | 4.40× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,200.0 | 500.0 | 4.40× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,569.0 | 356.5 | 4.40× faster |
| vecdot | 1,024 elements | 885.7 | 201.2 | 4.40× faster |
| dot | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 212,118.1 | 48,096.2 | 4.41× faster |
| indices | 32 × 32 | 2,427.2 | 550.3 | 4.41× faster |
| Output reuse: greater | 8 × 3, float64 | 355.2 | 80.5 | 4.41× faster |
| Output reuse: amax | 512 × 3, float64 | 8,975.8 | 2,033.8 | 4.41× faster |
| Slice assignment | 4 × 4 × 8, int64 to float64, reversed middle axis | 303.3 | 68.7 | 4.41× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,300.0 | 1,200.0 | 4.42× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| rad2deg | 1,024 elements | 1,236.3 | 279.0 | 4.43× faster |
| radians | 1,024 elements | 1,233.5 | 278.3 | 4.43× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,100.0 | 1,150.0 | 4.43× faster |
| 3D vector subtraction | existing row, tuple as left operand | 463.9 | 104.6 | 4.43× faster |
| unique: multidimensional input | 128 × 8 × 4, strided int64, all options | 108,747.9 | 24,519.7 | 4.44× faster |
| vecdot | 64 values per vector, stepped bool vectors, first pair true | 382.2 | 86.0 | 4.44× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 457.6 | 102.9 | 4.45× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,900.0 | 1,100.0 | 4.45× faster |
| degrees | 1,024 elements | 1,245.7 | 279.5 | 4.46× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,740.0 | 390.0 | 4.46× faster |
| Output reuse: greater equal | 8 × 3, float64 | 353.0 | 79.0 | 4.47× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 26,374.9 | 5,900.0 | 4.47× faster |
| integer operator.true divide | 3 elements, int64 | 538.8 | 120.4 | 4.48× faster |
| Output reuse: not equal | 8 × 3, float64 | 370.8 | 82.7 | 4.48× faster |
| Output reuse: less | 8 × 3, float64 | 354.3 | 79.0 | 4.48× faster |
| Array protocol: iter | 1,024 int64 elements | 22,180.6 | 4,938.2 | 4.49× faster |
| Output reuse: less equal | 8 × 3, float64 | 354.3 | 78.8 | 4.50× faster |
| repeat | 3 elements | 641.0 | 142.5 | 4.50× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,150.0 | 700.0 | 4.50× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,400.0 | 1,200.0 | 4.50× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,250.0 | 500.0 | 4.50× faster |
| Arguments: searchsorted right | 8 elements | 729.0 | 162.0 | 4.50× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,410.0 | 980.0 | 4.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,272.7 | 725.8 | 4.51× faster |
| integer true divide | 1,024 elements, int64 | 1,365.2 | 302.5 | 4.51× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 11,813.7 | 2,615.2 | 4.52× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,840.0 | 620.0 | 4.58× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,250.0 | 490.0 | 4.59× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,600.0 | 1,000.0 | 4.60× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 500.0 | 4.60× faster |
| inner | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 26,220.5 | 5,693.0 | 4.61× faster |
| zeros like: dtype=int | 8 elements | 830.0 | 180.0 | 4.61× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 27,105.0 | 5,864.9 | 4.62× faster |
| Output reuse: prod | 512 × 3, float64 | 4,286.5 | 927.5 | 4.62× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,700.0 | 800.0 | 4.62× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,700.0 | 799.9 | 4.63× faster |
| argsort | 16 × 64, bool, strided axis 0 | 13,499.5 | 2,918.0 | 4.63× faster |
| sort | 16 × 64, int64, wide range, strided axis 0 | 5,032.2 | 1,085.2 | 4.64× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,180.0 | 470.0 | 4.64× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 12,234.4 | 2,634.0 | 4.64× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 11,490.2 | 2,470.7 | 4.65× faster |
| operator.matmul | 1,024 elements | 917.0 | 197.0 | 4.65× faster |
| around | 1,024 elements | 1,002.7 | 215.3 | 4.66× faster |
| all | 1,024 elements | 1,384.5 | 297.1 | 4.66× faster |
| linspace: endpoint=False | 512 samples | 2,890.0 | 620.0 | 4.66× faster |
| sort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 46,930.2 | 10,059.2 | 4.67× faster |
| Output reuse: round | 512 × 3, float64 | 881.8 | 188.3 | 4.68× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,752.0 | 801.0 | 4.68× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,155.0 | 460.0 | 4.68× faster |
| argsort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 53,871.2 | 11,494.5 | 4.69× faster |
| integer divide | 1,024 elements, int64 | 1,339.3 | 285.3 | 4.69× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,200.8 | 681.2 | 4.70× faster |
| clip | 1,024 elements | 1,707.7 | 362.3 | 4.71× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,867.6 | 819.9 | 4.72× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,770.0 | 375.0 | 4.72× faster |
| zeros like: dtype=bool | 512 elements | 850.0 | 180.0 | 4.72× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,613.0 | 341.5 | 4.72× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,310.9 | 700.8 | 4.72× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 3,975.4 | 841.0 | 4.73× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,369.4 | 289.6 | 4.73× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 29,120.0 | 6,140.0 | 4.74× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,800.0 | 800.0 | 4.75× faster |
| zeros like: dtype=float | 8 elements | 810.0 | 170.0 | 4.76× faster |
| hypot | 1,024 elements | 4,497.8 | 943.9 | 4.77× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,250.0 | 1,100.0 | 4.77× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 3,812.9 | 798.8 | 4.77× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,700.0 | 1,400.0 | 4.79× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,407.2 | 294.0 | 4.79× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,771.5 | 786.7 | 4.79× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 11,944.5 | 2,482.4 | 4.81× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,300.0 | 1,100.0 | 4.82× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 196.9 | 40.6 | 4.85× faster |
| Output reuse: radians | 512 × 3, float64 | 1,611.3 | 332.2 | 4.85× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,140.0 | 440.0 | 4.86× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,770.0 | 980.0 | 4.87× faster |
| Typed indices: repeat | 32 indices, int64 vector, strided int64 counts | 711.5 | 146.0 | 4.87× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,547.7 | 522.7 | 4.87× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, row-major output | 25,625.1 | 5,240.7 | 4.89× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 2,907.4 | 594.5 | 4.89× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step -1 | 1,754.0 | 358.5 | 4.89× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,210.9 | 451.6 | 4.90× faster |
| argsort | 64 × 64, bool, strided axis 0 | 26,524.2 | 5,414.0 | 4.90× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,367.2 | 482.0 | 4.91× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 30,424.9 | 6,190.0 | 4.92× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 889.5 | 180.5 | 4.93× faster |
| Output reuse: stack | 8 × 3, float64 | 1,687.8 | 342.0 | 4.94× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,950.0 | 800.0 | 4.94× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,010.5 | 812.1 | 4.94× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,073.8 | 621.1 | 4.95× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,071.9 | 1,022.3 | 4.96× faster |
| stack | 3 elements | 1,322.3 | 266.0 | 4.97× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 903.1 | 181.3 | 4.98× faster |
| Truth queries: nonzero | 8 × 32 × 32, float64, reversed batches, stepped last axis | 34,401.8 | 6,899.5 | 4.99× faster |
| moveaxis | 1 × 3 | 2,143.8 | 429.8 | 4.99× faster |
| argwhere | 1,024 elements | 3,672.4 | 736.1 | 4.99× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 3,638.3 | 729.0 | 4.99× faster |
| broadcast to | 1,024 elements | 1,636.3 | 327.5 | 5.00× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,500.0 | 500.0 | 5.00× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,500.0 | 700.0 | 5.00× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 5,500.0 | 1,100.0 | 5.00× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,418.0 | 483.2 | 5.00× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step 2 | 1,790.3 | 357.5 | 5.01× faster |
| distance | 1,024 elements | 1,851.0 | 369.6 | 5.01× faster |
| ptp | 1,024 elements | 1,706.5 | 340.7 | 5.01× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 3,650.5 | 728.8 | 5.01× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,280.5 | 654.7 | 5.01× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 353.3 | 70.5 | 5.01× faster |
| Strided predicates: isneginf | 128 × 256, float64, transposed, column-major output | 9,368.6 | 1,869.0 | 5.01× faster |
| unique with inverse indices | 512 elements, int64, reversed | 11,800.0 | 2,350.0 | 5.02× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,710.0 | 340.0 | 5.03× faster |
| round | 1,024 elements | 915.6 | 182.0 | 5.03× faster |
| Row scatter | 4 × 4 × 8, int64 to float64, reversed row indices | 724.8 | 144.0 | 5.03× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 3,025.0 | 600.0 | 5.04× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 11,600.5 | 2,300.0 | 5.04× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,039.5 | 997.7 | 5.05× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 402.8 | 79.5 | 5.07× faster |
| unique: multidimensional input | 8 × 8 × 4, strided int64, all options | 13,400.5 | 2,639.7 | 5.08× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,531.6 | 498.4 | 5.08× faster |
| moveaxis | 16 × 64 | 2,177.5 | 428.5 | 5.08× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 5,600.0 | 1,100.0 | 5.09× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,885.0 | 370.0 | 5.09× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 402.5 | 79.0 | 5.09× faster |
| inner | 1,024 elements | 935.5 | 183.0 | 5.11× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 4,023.4 | 785.9 | 5.12× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,831.5 | 943.0 | 5.12× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,195.5 | 428.5 | 5.12× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 760.6 | 148.4 | 5.13× faster |
| inner | 3 elements | 478.3 | 93.2 | 5.13× faster |
| Output reuse: argmin | 8 × 3, float64 | 748.0 | 145.7 | 5.13× faster |
| broadcast to | 3 elements | 1,712.3 | 333.5 | 5.13× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 410.0 | 79.8 | 5.14× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step 2 | 1,725.3 | 335.7 | 5.14× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,600.0 | 700.0 | 5.14× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,600.0 | 700.0 | 5.14× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 700.0 | 5.14× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,080.0 | 210.0 | 5.14× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,099.2 | 602.0 | 5.15× faster |
| unique: return index | 512 elements | 9,075.0 | 1,760.0 | 5.16× faster |
| interp | 1,024 elements | 3,333.0 | 646.0 | 5.16× faster |
| Output reuse: argmax | 8 × 3, float64 | 751.5 | 145.5 | 5.16× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,200.0 | 1,200.0 | 5.17× faster |
| 3D vector dot product | pre-existing rows | 381.9 | 73.9 | 5.17× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,330.0 | 450.0 | 5.18× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 770.3 | 148.4 | 5.19× faster |
| bincount | 1,024 elements | 1,295.7 | 249.5 | 5.19× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,870.0 | 360.0 | 5.19× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 316.4 | 60.9 | 5.20× faster |
| 2D vector dot product | pre-existing rows | 379.6 | 73.0 | 5.20× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 317.2 | 60.9 | 5.21× faster |
| zeros like: dtype=float | 512 elements | 990.0 | 190.0 | 5.21× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,412.9 | 271.1 | 5.21× faster |
| Output reuse: nansum | 512 × 3, float64 | 7,153.3 | 1,368.0 | 5.23× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,727.5 | 903.8 | 5.23× faster |
| zeros like: dtype=int | 512 elements | 1,000.0 | 190.0 | 5.26× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,002.0 | 570.3 | 5.26× faster |
| Arguments: prod dtype | 512 × 3, float64 | 6,750.0 | 1,280.0 | 5.27× faster |
| inner | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 209,377.3 | 39,645.2 | 5.28× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,955.0 | 370.0 | 5.28× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,700.0 | 700.0 | 5.29× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,700.0 | 700.0 | 5.29× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,700.0 | 700.0 | 5.29× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,700.0 | 700.0 | 5.29× faster |
| linalg.det | 32 × 32 | 6,291.9 | 1,190.0 | 5.29× faster |
| determinant | 32 × 32 | 6,275.0 | 1,186.5 | 5.29× faster |
| prod | 1,024 elements | 2,285.0 | 429.3 | 5.32× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,311.5 | 810.0 | 5.32× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,815.0 | 340.0 | 5.34× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,318.8 | 996.1 | 5.34× faster |
| linalg.norm | 4 × 8, float64, ord=2.5 | 2,910.3 | 544.8 | 5.34× faster |
| Array method: mean | 1,024 elements | 1,687.0 | 315.3 | 5.35× faster |
| dot | 3 elements | 396.4 | 73.9 | 5.36× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,300.0 | 800.0 | 5.38× faster |
| Output reuse: right shift | 8 × 3, int64 | 405.3 | 75.0 | 5.40× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 2,509.0 | 464.1 | 5.41× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,110.0 | 390.0 | 5.41× faster |
| Output reuse: left shift | 8 × 3, int64 | 406.5 | 75.0 | 5.42× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,800.0 | 700.0 | 5.43× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,955.0 | 360.0 | 5.43× faster |
| Strided predicates: isposinf | 128 × 256, float64, transposed, column-major output | 10,073.2 | 1,854.0 | 5.43× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 760.2 | 139.8 | 5.44× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,900.0 | 900.0 | 5.44× faster |
| nonzero | 1,024 elements | 2,451.0 | 450.0 | 5.45× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,677.0 | 307.0 | 5.46× faster |
| array split | 1,024 elements | 4,672.8 | 853.5 | 5.47× faster |
| Arguments: index range | 8 × 3, float64 | 1,480.8 | 270.3 | 5.48× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,400.0 | 800.0 | 5.50× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,499.8 | 1,722.3 | 5.52× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,548.3 | 643.0 | 5.52× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,317.6 | 238.3 | 5.53× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,100.0 | 1,100.0 | 5.55× faster |
| Strided predicates: isposinf | 256 × 128, float64, fully reversed | 13,028.4 | 2,349.3 | 5.55× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 856.3 | 154.3 | 5.55× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,277.3 | 410.2 | 5.55× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,938.5 | 889.5 | 5.55× faster |
| dot | 1,024 elements | 876.4 | 157.8 | 5.55× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 2,664.5 | 478.9 | 5.56× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,476.2 | 264.8 | 5.57× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,157.0 | 565.6 | 5.58× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,322.7 | 236.7 | 5.59× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,110.2 | 555.5 | 5.60× faster |
| flatnonzero | 1,024 elements | 2,864.8 | 511.5 | 5.60× faster |
| squared length | 1,024 elements | 876.6 | 156.5 | 5.60× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 2,521.1 | 448.8 | 5.62× faster |
| Typed indices: take | 32 indices, transposed int64 matrix, wrap mode | 6,730.2 | 1,195.0 | 5.63× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,689.2 | 298.5 | 5.66× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,100.0 | 900.0 | 5.67× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,382.4 | 243.7 | 5.67× faster |
| Arguments: array split axis | 512 × 3, float64 | 4,010.0 | 705.0 | 5.69× faster |
| 3D vector squared length | pre-existing rows | 411.8 | 72.3 | 5.70× faster |
| Truth queries: argwhere | 8 × 32 × 32, float64, reversed batches, stepped last axis | 36,814.3 | 6,451.0 | 5.71× faster |
| Strided predicates: isneginf | 256 × 128, float64, fully reversed | 11,915.1 | 2,085.9 | 5.71× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,000.0 | 700.0 | 5.71× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,000.0 | 700.0 | 5.71× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 340.6 | 59.4 | 5.73× faster |
| Output reuse: sum Boolean rows | 8 × 64, bool | 1,683.8 | 293.5 | 5.74× faster |
| unique: return index, return counts, return inverse | 512 elements | 16,815.0 | 2,920.0 | 5.76× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 9,099.6 | 1,579.7 | 5.76× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,951.7 | 686.0 | 5.76× faster |
| split | 1,024 elements | 5,328.5 | 923.3 | 5.77× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 343.7 | 59.4 | 5.79× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,490.0 | 430.0 | 5.79× faster |
| array split | 3 elements | 4,105.0 | 708.8 | 5.79× faster |
| diagflat | 32 elements | 2,808.8 | 484.3 | 5.80× faster |
| 2D vector squared length | pre-existing rows | 414.4 | 71.4 | 5.80× faster |
| isneginf | 1,024 elements | 1,255.5 | 216.3 | 5.80× faster |
| 2D roll | 48 × 64, shifts (1, -1) | 6,729.3 | 1,159.0 | 5.81× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,481.3 | 255.1 | 5.81× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 911.7 | 157.0 | 5.81× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 345.3 | 59.4 | 5.81× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,448.8 | 249.2 | 5.81× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,400.8 | 240.6 | 5.82× faster |
| ravel multi index | 1,024 elements | 3,790.0 | 650.5 | 5.83× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,450.0 | 420.0 | 5.83× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 2,530.9 | 430.9 | 5.87× faster |
| take | 3 elements | 684.5 | 116.0 | 5.90× faster |
| meshgrid | two 3-element vectors | 7,310.2 | 1,236.5 | 5.91× faster |
| isclose | 1,024 elements | 10,969.3 | 1,846.3 | 5.94× faster |
| squared length | 3 elements | 432.1 | 72.5 | 5.96× faster |
| amin | 1,024 elements | 1,097.1 | 183.9 | 5.97× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step -1 | 2,037.2 | 341.2 | 5.97× faster |
| around | 3 elements | 760.5 | 127.3 | 5.97× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 925.0 | 154.7 | 5.98× faster |
| split | 3 elements | 4,689.3 | 784.0 | 5.98× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,705.5 | 618.3 | 5.99× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 928.1 | 154.7 | 6.00× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 500.0 | 6.00× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,080.0 | 180.0 | 6.00× faster |
| Array method: mean | 3 elements | 1,468.7 | 243.3 | 6.04× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,505.9 | 414.8 | 6.04× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 896.9 | 148.4 | 6.04× faster |
| random.uniform | 3 elements | 1,130.3 | 187.0 | 6.04× faster |
| Output reuse: std | 512 × 3, float64 | 15,089.8 | 2,482.8 | 6.08× faster |
| searchsorted | 3 elements | 666.2 | 109.5 | 6.08× faster |
| Output reuse: nansum along axis 1 | 512 × 64, float64, finite/NaN | 29,758.7 | 4,874.2 | 6.11× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,385.0 | 390.0 | 6.12× faster |
| Output reuse: take | 512 × 3, float64 | 2,195.5 | 357.8 | 6.14× faster |
| zeros like | 1,024 elements | 940.8 | 152.1 | 6.19× faster |
| Output reuse: var | 512 × 3, float64 | 14,607.0 | 2,361.0 | 6.19× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,280.0 | 530.0 | 6.19× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,677.7 | 912.9 | 6.22× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 921.9 | 147.7 | 6.24× faster |
| dot | 4,096 values per vector, stepped bool vectors, no shared true value | 7,296.0 | 1,168.5 | 6.24× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 351.6 | 56.3 | 6.25× faster |
| Arguments: var ddof | 512 × 3, float64 | 14,605.0 | 2,335.0 | 6.25× faster |
| ones | 3 elements | 570.0 | 91.1 | 6.26× faster |
| expand dims | 3 elements | 1,266.3 | 202.2 | 6.26× faster |
| expand dims | 1,024 elements | 1,263.8 | 201.7 | 6.27× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,960.2 | 471.5 | 6.28× faster |
| Output reuse: stack | 512 × 3, float64 | 5,616.5 | 894.5 | 6.28× faster |
| Arguments: sort descending | 512 × 3, float64 | 6,980.0 | 1,110.0 | 6.29× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 927.7 | 146.9 | 6.32× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,269.5 | 517.2 | 6.32× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,278.5 | 202.2 | 6.32× faster |
| Arguments: var correction | 512 × 3, float64 | 14,535.0 | 2,295.0 | 6.33× faster |
| Arguments: std ddof | 512 × 3, float64 | 15,260.0 | 2,405.1 | 6.34× faster |
| amax | 1,024 elements | 1,106.2 | 174.3 | 6.35× faster |
| Output reuse: amin | 512 × 3, float64 | 8,531.3 | 1,343.5 | 6.35× faster |
| sort | 16 × 64, finite float64, strided axis 0 | 8,220.5 | 1,294.2 | 6.35× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,860.0 | 450.0 | 6.36× faster |
| Arguments: var dtype | 512 × 3, float64 | 14,490.0 | 2,275.0 | 6.37× faster |
| Arguments: std correction | 512 × 3, float64 | 15,135.1 | 2,370.0 | 6.39× faster |
| outer | 3 elements | 1,152.0 | 180.2 | 6.39× faster |
| hstack | 3 elements | 923.2 | 144.0 | 6.41× faster |
| Broadcast assignment | 4 × 128 × 32 × 2, stepped float64 | 52,873.7 | 8,240.2 | 6.42× faster |
| argmin | 1,024 elements | 1,113.5 | 173.3 | 6.43× faster |
| Array protocol: contains | 1,024 int64 elements | 1,316.6 | 204.8 | 6.43× faster |
| Arguments: std dtype | 512 × 3, float64 | 15,090.0 | 2,345.0 | 6.43× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,475.0 | 840.0 | 6.52× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,280.0 | 195.0 | 6.56× faster |
| sort | 64 × 64, bool, strided axis 0 | 24,942.0 | 3,799.7 | 6.56× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,340.0 | 1,115.0 | 6.58× faster |
| ones like | 3 elements | 830.0 | 126.0 | 6.59× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,210.2 | 183.0 | 6.61× faster |
| Output reuse: logical and | 512 × 3, float64 | 1,962.0 | 296.5 | 6.62× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,000.0 | 600.0 | 6.67× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 15,510.1 | 2,325.0 | 6.67× faster |
| argsort | 3 elements, non-monotonic | 923.5 | 138.0 | 6.69× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,639.7 | 394.0 | 6.70× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,700.0 | 550.0 | 6.73× faster |
| diagflat | 3 elements | 2,517.0 | 373.3 | 6.74× faster |
| Output reuse: nanmax across rows | 8 × 33, float64 | 1,644.5 | 241.5 | 6.81× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,750.0 | 550.0 | 6.82× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 493.5 | 72.3 | 6.83× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,850.0 | 1,000.0 | 6.85× faster |
| dot | 64 values per vector, stepped bool vectors, no shared true value | 490.5 | 71.5 | 6.86× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,454.7 | 211.7 | 6.87× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,148.4 | 1,329.7 | 6.88× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,900.0 | 1,000.0 | 6.90× faster |
| Array method: all | 3 elements | 611.7 | 88.6 | 6.90× faster |
| Output reuse: nanmin across rows | 8 × 33, float64 | 1,685.2 | 244.0 | 6.91× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,684.0 | 242.0 | 6.96× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,447.6 | 493.0 | 6.99× faster |
| Arguments: unique options | 512 elements | 17,810.0 | 2,530.0 | 7.04× faster |
| linspace | 1,024 elements | 3,286.7 | 465.4 | 7.06× faster |
| unique: return index | 8 elements | 2,760.0 | 390.0 | 7.08× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,398.4 | 338.7 | 7.08× faster |
| isneginf | 3 elements | 871.0 | 122.3 | 7.12× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 7,150.0 | 1,000.0 | 7.15× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,720.0 | 380.0 | 7.16× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 3,010.0 | 420.0 | 7.17× faster |
| argmax | 3 elements | 941.8 | 131.3 | 7.17× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 3,015.0 | 420.0 | 7.18× faster |
| Arguments: argsort descending | 512 × 3, float64 | 7,985.0 | 1,110.0 | 7.19× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,295.0 | 180.0 | 7.19× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 7,200.0 | 1,000.0 | 7.20× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,200.0 | 1,000.0 | 7.20× faster |
| linspace: dtype=int64 | 8 samples | 3,470.0 | 480.0 | 7.23× faster |
| allclose | 1,024 elements | 12,050.8 | 1,654.0 | 7.29× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,300.0 | 1,000.0 | 7.30× faster |
| linspace: dtype=float64 | 8 samples | 3,070.0 | 420.0 | 7.31× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,700.0 | 500.0 | 7.40× faster |
| isposinf | 1,024 elements | 1,586.8 | 214.0 | 7.41× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,895.0 | 390.0 | 7.42× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,414.5 | 458.6 | 7.45× faster |
| cumsum | 3 elements | 1,067.0 | 143.2 | 7.45× faster |
| tile | 1,024 elements | 2,542.5 | 341.0 | 7.46× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,749.5 | 500.0 | 7.50× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,500.0 | 1,000.0 | 7.50× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,122.7 | 414.8 | 7.53× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,736.3 | 230.5 | 7.53× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,550.0 | 1,000.0 | 7.55× faster |
| argmin | 3 elements | 814.5 | 107.7 | 7.56× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 5,300.0 | 700.0 | 7.57× faster |
| linspace: retstep=True | 8 samples | 2,650.0 | 350.0 | 7.57× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,690.0 | 3,390.0 | 7.58× faster |
| round | 3 elements | 697.1 | 91.9 | 7.59× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,250.0 | 164.3 | 7.61× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,849.5 | 243.0 | 7.61× faster |
| sum | 1,024 elements | 1,193.2 | 156.6 | 7.62× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 25,699.9 | 3,370.0 | 7.63× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,012.7 | 132.5 | 7.64× faster |
| Truth queries: count nonzero | 3 × 6 × 4, float64, stepped last axis, axis 0 | 1,767.0 | 230.8 | 7.66× faster |
| unique with inverse indices | 512 elements, float64, reversed | 12,650.0 | 1,650.0 | 7.67× faster |
| Output reuse: sum | 8 × 3, float64 | 1,201.2 | 155.3 | 7.73× faster |
| linspace: dtype=bool | 8 samples | 3,375.0 | 435.0 | 7.76× faster |
| interp | 128 × 128, strided float64 queries, 128 samples | 501,473.8 | 64,304.1 | 7.80× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,900.0 | 500.0 | 7.80× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,900.0 | 500.0 | 7.80× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 476.6 | 60.9 | 7.83× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 478.1 | 60.9 | 7.85× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 5,500.0 | 700.0 | 7.86× faster |
| Strided predicates: isneginf | 16 × 8, float64, transposed, column-major output | 818.2 | 104.0 | 7.87× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,505.0 | 3,359.9 | 7.89× faster |
| indices | 2 × 2 | 1,701.5 | 215.5 | 7.90× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,049.9 | 3,410.0 | 7.93× faster |
| linspace: endpoint=False | 8 samples | 2,460.0 | 310.0 | 7.94× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 12,700.0 | 1,600.0 | 7.94× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 26,560.0 | 3,340.0 | 7.95× faster |
| zeros like | 3 elements | 679.5 | 85.4 | 7.96× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,000.0 | 500.0 | 8.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 488.3 | 60.9 | 8.02× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 27,240.0 | 3,390.0 | 8.04× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 489.9 | 60.9 | 8.04× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 28,955.0 | 3,565.0 | 8.12× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,500.0 | 799.9 | 8.13× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 482.8 | 59.4 | 8.13× faster |
| Output reuse: amax | 8 × 3, float64 | 1,342.5 | 165.0 | 8.14× faster |
| Arguments: interp period | 8 elements | 5,847.0 | 717.0 | 8.15× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,278.5 | 156.3 | 8.18× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 487.5 | 59.4 | 8.21× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 29,104.9 | 3,540.0 | 8.22× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,200.0 | 750.0 | 8.27× faster |
| Output reuse: prod | 8 × 3, float64 | 1,164.0 | 140.5 | 8.28× faster |
| any | 3 elements | 1,271.0 | 153.3 | 8.29× faster |
| cumprod | 3 elements | 939.7 | 112.9 | 8.32× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 13,424.9 | 1,610.0 | 8.34× faster |
| interp.periodic | 3 elements | 5,942.2 | 707.5 | 8.40× faster |
| dot | 64 values per vector, stepped bool vectors, first pair true | 441.0 | 52.5 | 8.40× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,900.0 | 700.0 | 8.43× faster |
| Order queries: searchsorted | 4,096 float64 values, 32 × 32 queries, strided | 42,805.1 | 5,041.5 | 8.49× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,800.0 | 800.0 | 8.50× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,287.0 | 151.3 | 8.51× faster |
| ptp | 3 elements | 1,406.8 | 165.3 | 8.51× faster |
| interp.unordered | 1,024 elements | 42,805.7 | 5,023.0 | 8.52× faster |
| squared length | 16,384 values, stepped bool | 5,108.5 | 597.8 | 8.55× faster |
| dot | 4,096 values per vector, stepped bool vectors, first pair true | 446.0 | 52.0 | 8.58× faster |
| Output reuse: cumsum | 8 × 12, float64, transposed, axis 0 | 1,533.3 | 178.7 | 8.58× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,900.0 | 800.0 | 8.62× faster |
| Output reuse: logical and | 8 × 3, float64 | 870.5 | 100.5 | 8.66× faster |
| squared distance | 3 elements | 655.4 | 75.4 | 8.69× faster |
| 3D vector squared distance | pre-existing rows | 648.9 | 74.5 | 8.71× faster |
| Output reuse: logical xor | 8 × 3, float64 | 846.2 | 97.0 | 8.72× faster |
| isposinf | 3 elements | 1,085.8 | 124.3 | 8.74× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,000.0 | 800.0 | 8.75× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 7,000.0 | 800.0 | 8.75× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 1,431.6 | 162.5 | 8.81× faster |
| 2D vector squared distance | pre-existing rows | 655.5 | 74.1 | 8.85× faster |
| var | 1,024 elements | 5,658.5 | 637.3 | 8.88× faster |
| prod | 3 elements | 974.0 | 109.2 | 8.92× faster |
| Output reuse: cumprod | 8 × 12, float64, packed, axis 0 | 1,489.0 | 166.5 | 8.94× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,320.0 | 370.0 | 8.97× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 6,300.0 | 700.0 | 9.00× faster |
| cross | 1,024 × 3 | 16,798.5 | 1,860.3 | 9.03× faster |
| Output reuse: amin | 8 × 3, float64 | 1,285.3 | 142.3 | 9.03× faster |
| Output reuse: any | 8 × 3, float64 | 1,282.2 | 140.7 | 9.11× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,300.0 | 800.0 | 9.12× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,300.0 | 800.0 | 9.12× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 10,870.0 | 1,190.1 | 9.13× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,400.0 | 700.0 | 9.14× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,400.0 | 700.0 | 9.14× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,400.0 | 700.0 | 9.14× faster |
| Truth queries: any | 3 × 6 × 4, float64, stepped last axis, all zeros | 1,263.8 | 137.3 | 9.20× faster |
| Output reuse: round | 8 × 3, float64 | 663.0 | 72.0 | 9.21× faster |
| Output reuse: all | 8 × 3, float64 | 1,282.3 | 139.2 | 9.21× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,660.0 | 180.0 | 9.22× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,383.8 | 149.7 | 9.24× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 10,090.1 | 1,090.0 | 9.26× faster |
| Strided predicates: isneginf | 8 × 16, float64, fully reversed | 1,153.3 | 124.5 | 9.26× faster |
| std | 1,024 elements | 6,069.2 | 653.8 | 9.28× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 1,629.7 | 175.0 | 9.31× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,335.0 | 250.0 | 9.34× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 1,634.8 | 175.0 | 9.34× faster |
| mean | 1,024 elements | 1,916.0 | 205.0 | 9.35× faster |
| any | 1,024 elements | 1,475.0 | 157.8 | 9.35× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,340.0 | 250.0 | 9.36× faster |
| Output reuse: logical or | 8 × 3, float64 | 863.0 | 91.8 | 9.40× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,552.0 | 164.8 | 9.42× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,317.2 | 139.3 | 9.46× faster |
| clip | 3 elements | 1,312.0 | 137.6 | 9.53× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,700.0 | 700.0 | 9.57× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 10,915.0 | 1,140.0 | 9.57× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,761.5 | 183.0 | 9.63× faster |
| Strided predicates: isposinf | 16 × 8, float64, transposed, column-major output | 1,024.0 | 105.0 | 9.75× faster |
| amin | 3 elements | 909.4 | 93.1 | 9.77× faster |
| roll | 1,024 elements | 4,618.0 | 471.5 | 9.79× faster |
| 3D vector length (norm) | pre-existing rows | 811.5 | 82.8 | 9.80× faster |
| amax | 3 elements | 967.8 | 98.5 | 9.83× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,660.3 | 164.3 | 10.11× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,100.0 | 600.0 | 10.17× faster |
| linalg.norm | 3 elements | 800.4 | 78.4 | 10.21× faster |
| sum | 3 elements | 957.8 | 93.6 | 10.23× faster |
| Order queries: argmin | 8 × 16 float64, reversed | 1,219.0 | 118.8 | 10.26× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,884.5 | 183.5 | 10.27× faster |
| 2D vector length (norm) | pre-existing rows | 811.7 | 79.0 | 10.27× faster |
| 2D vector distance | pre-existing rows | 1,131.8 | 108.7 | 10.41× faster |
| Truth queries: argwhere | 3 × 6 × 4, float64, reversed batches, stepped last axis | 2,615.3 | 248.5 | 10.52× faster |
| 2D roll | 8 × 12, shifts (1, -1) | 5,884.5 | 557.3 | 10.56× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 19,919.0 | 1,872.7 | 10.64× faster |
| distance | 3 elements | 1,105.5 | 103.9 | 10.64× faster |
| 3D vector distance | pre-existing rows | 1,116.1 | 104.2 | 10.71× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,738.0 | 162.2 | 10.72× faster |
| Strided predicates: isposinf | 8 × 16, float64, fully reversed | 1,412.0 | 131.5 | 10.74× faster |
| Output reuse: isneginf | 8 × 3, float64 | 754.8 | 69.7 | 10.83× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 6,500.0 | 600.0 | 10.83× faster |
| Output reuse: cumsum | 8 × 12, float64, reversed, flattened | 1,752.0 | 160.8 | 10.90× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 2,005.0 | 180.0 | 11.14× faster |
| Output reuse: take | 8 × 3, float64 | 1,179.3 | 105.7 | 11.16× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,159.4 | 193.0 | 11.19× faster |
| unique with inverse indices | 8 elements, int64, reversed | 6,200.0 | 550.0 | 11.27× faster |
| Output reuse: any | 512 × 3, float64 | 5,182.0 | 459.5 | 11.28× faster |
| all | 3 elements | 1,134.2 | 100.3 | 11.31× faster |
| sort | 1,024 elements, non-monotonic, repeated | 19,092.5 | 1,687.5 | 11.31× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,046.1 | 180.5 | 11.34× faster |
| Truth queries: count nonzero | 8 × 12, float64, packed, axis 0 | 1,669.8 | 147.0 | 11.36× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 8,420.0 | 740.0 | 11.38× faster |
| unique: multidimensional rows | 128 × 8 × 4, strided int64, all options | 112,366.9 | 9,695.7 | 11.59× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,217.5 | 104.0 | 11.71× faster |
| random.randint | 3 elements | 2,802.8 | 238.8 | 11.74× faster |
| fabs | 1,024 elements | 2,310.3 | 196.0 | 11.79× faster |
| unique with inverse indices | 8 elements, float64, reversed | 7,100.0 | 600.0 | 11.83× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 7,200.0 | 600.0 | 12.00× faster |
| mean | 3 elements | 1,795.8 | 148.5 | 12.09× faster |
| Output reuse: cumsum | 512 × 32, float64, transposed, axis 0 | 95,039.5 | 7,703.3 | 12.34× faster |
| nansum | 1,024 elements, finite/NaN | 4,474.8 | 357.5 | 12.52× faster |
| linspace: array endpoints, axis=1 | 512 samples | 12,915.0 | 1,010.0 | 12.79× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,075.8 | 161.7 | 12.84× faster |
| Output reuse: all | 512 × 3, float64 | 5,400.0 | 418.7 | 12.90× faster |
| Strided predicates: contains | 4 × 8 × 4, float64, absent value, reversed batches, stepped last axis | 1,416.5 | 109.5 | 12.94× faster |
| determinant | 3 × 3 | 1,525.2 | 117.8 | 12.95× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,874.3 | 143.2 | 13.09× faster |
| linalg.det | 3 × 3 | 1,540.5 | 117.5 | 13.11× faster |
| Output reuse: clip | 8 × 3, float64 | 1,335.8 | 101.7 | 13.13× faster |
| 2D tile | 2 × 3, reps (2, 2) | 2,175.0 | 165.0 | 13.18× faster |
| Strided predicates: isfinite | 4 × 32 × 32, int64, reversed batches, stepped last axis | 2,086.8 | 157.3 | 13.27× faster |
| argwhere | 3 elements | 1,560.3 | 115.9 | 13.46× faster |
| linspace | 3 elements | 2,462.3 | 182.3 | 13.51× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 28,219.9 | 2,075.0 | 13.60× faster |
| normalize | 3 elements | 1,201.0 | 87.4 | 13.74× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,260.9 | 163.7 | 13.81× faster |
| Output reuse: isposinf | 8 × 3, float64 | 960.3 | 69.5 | 13.82× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,383.2 | 171.1 | 13.93× faster |
| 2D vector normalization | pre-existing rows | 1,262.3 | 90.6 | 13.93× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 28,940.0 | 2,040.0 | 14.19× faster |
| Output reuse: mean | 8 × 3, float64 | 2,214.3 | 156.0 | 14.19× faster |
| 3D vector normalization | pre-existing rows | 1,247.4 | 87.2 | 14.31× faster |
| tile | 3 elements | 2,041.8 | 142.3 | 14.35× faster |
| roll | 3 elements | 4,248.5 | 296.0 | 14.35× faster |
| random.seed | seed value | 1,389.8 | 95.0 | 14.63× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 31,535.0 | 2,150.0 | 14.67× faster |
| Output reuse: var | 8 × 3, float64 | 5,397.3 | 367.5 | 14.69× faster |
| Array protocol: contains | 3 int64 elements | 1,006.5 | 68.4 | 14.71× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 32,379.9 | 2,190.0 | 14.79× faster |
| sum | 128 values, packed bool | 1,338.8 | 90.3 | 14.83× faster |
| Output reuse: cumprod | 512 × 32, float64, packed, axis 0 | 57,608.4 | 3,826.8 | 15.05× faster |
| nanmin | 3 elements, finite/NaN | 1,670.8 | 109.2 | 15.30× faster |
| nanmax | 3 elements, finite/NaN | 1,654.5 | 108.0 | 15.32× faster |
| unique: return counts | 8 elements | 5,090.0 | 330.0 | 15.42× faster |
| Output reuse: std | 8 × 3, float64 | 5,550.0 | 350.8 | 15.82× faster |
| linspace: array endpoints, axis=1 | 8 samples | 8,450.0 | 530.0 | 15.94× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,053.0 | 190.2 | 16.05× faster |
| Arguments: unique equal nan | 8 elements | 4,986.7 | 299.8 | 16.63× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 27,310.0 | 1,640.0 | 16.65× faster |
| Output reuse: nansum along axis 1 | 8 × 33, float64, finite/NaN | 2,906.2 | 174.2 | 16.68× faster |
| mean method: out | 512 × 4 × 3, float64 | 27,505.0 | 1,640.0 | 16.77× faster |
| unique: return index, return counts, return inverse | 8 elements | 8,760.0 | 520.0 | 16.85× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 8,102.3 | 480.2 | 16.87× faster |
| Output reuse: logical or | 512 × 3, float64 | 1,785.5 | 104.5 | 17.09× faster |
| Output reuse: sin | 4 × 512 × 8, stepped int64 input and float64 output | 226,716.9 | 13,244.8 | 17.12× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,564.5 | 322.0 | 17.28× faster |
| mean function: out | 512 × 4 × 3, float64 | 29,394.9 | 1,700.0 | 17.29× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 27,990.0 | 1,605.0 | 17.44× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,640.0 | 148.5 | 17.78× faster |
| Arguments: unique options | 8 elements | 8,832.5 | 481.8 | 18.33× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 25,935.0 | 1,390.0 | 18.66× faster |
| sum method: out | 512 × 4 × 3, float64 | 25,804.9 | 1,380.0 | 18.70× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,725.2 | 300.5 | 19.05× faster |
| sum function: out | 512 × 4 × 3, float64 | 26,535.0 | 1,350.0 | 19.66× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,258.2 | 266.0 | 19.77× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 26,690.0 | 1,350.0 | 19.77× faster |
| Arguments: var correction | 8 × 3, float64 | 5,654.5 | 285.0 | 19.84× faster |
| Typed indices: take | 32 indices, reversed float64 vector, Boolean indices | 3,763.8 | 185.5 | 20.29× faster |
| allclose | 16 × 16, strided float64, broadcast column | 12,370.0 | 598.3 | 20.68× faster |
| unique | 1,024 elements | 8,434.1 | 406.3 | 20.76× faster |
| nansum | 3 elements, finite/NaN | 2,366.5 | 113.8 | 20.80× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,616.2 | 266.5 | 21.07× faster |
| Output reuse: ptp | 512 × 3, float64 | 16,992.8 | 802.0 | 21.19× faster |
| sum | 16,384 values, packed bool | 7,982.1 | 370.3 | 21.56× faster |
| Arguments: std correction | 8 × 3, float64 | 5,785.8 | 265.3 | 21.81× faster |
| isclose | 16 × 16, strided int64, broadcast column | 11,371.7 | 517.2 | 21.99× faster |
| Typed indices: take | 32 indices, reversed float64 vector, stepped int64 indices | 3,831.5 | 173.5 | 22.08× faster |
| unique: return counts | 512 elements | 7,225.0 | 310.0 | 23.31× faster |
| isclose | 16 × 16, strided float64, broadcast column | 11,150.5 | 460.8 | 24.20× faster |
| Typed indices: take | 1,024 indices, 65,536-element reversed float64 vector | 22,760.7 | 875.7 | 25.99× faster |
| unique | 3 elements | 4,800.0 | 170.4 | 28.17× faster |
| unique: axis=0, return counts | 512 × 2 | 134,034.8 | 4,270.0 | 31.39× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 147,129.8 | 4,450.0 | 33.06× faster |
| std | 3 elements | 5,202.2 | 155.3 | 33.50× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 188,760.5 | 5,550.0 | 34.01× faster |
| isclose | 3 elements | 8,834.5 | 246.5 | 35.84× faster |
| unique: axis=0, return index | 8 × 2 | 16,265.0 | 450.0 | 36.14× faster |
| unique: axis=0, return index | 512 × 2 | 139,444.9 | 3,850.0 | 36.22× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 19,945.2 | 550.0 | 36.26× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 22,485.0 | 600.0 | 37.48× faster |
| unique: axis=0, return counts | 8 × 2 | 18,244.9 | 460.0 | 39.66× faster |
| unique: multidimensional rows | 8 × 8 × 4, strided int64, all options | 71,665.9 | 1,794.5 | 39.94× faster |
| var | 3 elements | 4,826.5 | 118.8 | 40.63× faster |
| allclose | 3 elements | 9,620.8 | 147.5 | 65.23× faster |
| cross | 3 elements | 11,523.0 | 95.0 | 121.29× faster |
| Array protocol: repr | 3 int64 elements | 12,935.0 | 102.5 | 126.20× faster |
| 3D vector cross product | pre-existing rows | 11,691.0 | 90.3 | 129.47× faster |
| Typed indices: take | 32 indices, 65,536-element reversed float64 vector | 21,328.2 | 155.8 | 136.89× faster |
| coplanar | 4 points | 13,583.6 | 53.0 | 256.29× faster |
| coplanar | 1,024 points | 722,840.6 | 1,054.0 | 685.81× faster |
| get vector math | Python setting | — | 54.8 | — |
| set vector math | Python setting | — | 59.3 | — |
| vector math | Python setting | — | 1,000.9 | — |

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
