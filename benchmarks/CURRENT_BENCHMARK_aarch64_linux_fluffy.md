# nvarray full benchmark (aarch64, linux)

**Run started** 2026-12-18 08:22 MST on **fluffy**

Transcendental math: **scalar default**

**4585 benchmark measurements** · **2291 NumPy comparisons**

nvarray faster than NumPy: **2282/2291**
Output reuse at or above 2.0× NumPy: **220/272**
Median nvarray vs NumPy: **3.08× faster** · Average nvarray vs NumPy: **4.72× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Column-major output rows time allocation. Output reuse rows supply a preallocated `out` and time the whole public call, including any intermediate allocations.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.
**Below 2.0×** marks an output reuse row below its speed target.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| log10 **NumPy wins** | 1,024 elements | 5,306.0 | 5,476.2 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 68.8 | 70.8 | 1.03× slower |
| asarray **NumPy wins** | 3 elements | 69.5 | 71.3 | 1.03× slower |
| asarray **NumPy wins** | 1,024 elements | 69.5 | 71.0 | 1.02× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 69.5 | 71.0 | 1.02× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 53.5 | 53.6 | 1.00× slower |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 800.0 | 800.0 | same speed |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 900.0 | 900.0 | same speed |
| Array protocol: len | 3 int64 elements | 53.5 | 53.5 | same speed |
| Array method: tolist | 3 elements | 134.0 | 133.1 | 1.01× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 9,500.0 | 9,400.0 | 1.01× faster |
| arctan2 | 1,024 elements | 8,432.3 | 8,332.0 | 1.01× faster |
| Output reuse: sinh **Below 2.0×** | 512 × 3, float64 | 9,752.5 | 9,623.0 | 1.01× faster |
| Output reuse: arctan **Below 2.0×** | 512 × 3, float64 | 5,021.5 | 4,943.5 | 1.02× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,100.0 | 11,900.0 | 1.02× faster |
| Output reuse: arcsinh **Below 2.0×** | 512 × 3, float64 | 10,598.0 | 10,365.2 | 1.02× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 13,500.0 | 13,200.0 | 1.02× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 10,850.0 | 1.02× faster |
| Output reuse: log1p **Below 2.0×** | 512 × 3, float64 | 7,395.5 | 7,222.0 | 1.02× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 12,300.0 | 12,000.0 | 1.03× faster |
| sin | 1,024 elements | 4,040.8 | 3,934.6 | 1.03× faster |
| Output reuse: log10 **Below 2.0×** | 512 × 3, float64 | 7,637.2 | 7,430.2 | 1.03× faster |
| arcsinh | 1,024 elements | 6,882.3 | 6,694.2 | 1.03× faster |
| Output reuse: arccos **Below 2.0×** | 512 × 3, float64 | 6,763.2 | 6,571.2 | 1.03× faster |
| sinh | 1,024 elements | 6,440.5 | 6,250.5 | 1.03× faster |
| Output reuse: arcsin **Below 2.0×** | 512 × 3, float64 | 6,219.5 | 6,028.5 | 1.03× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 9,700.0 | 9,400.0 | 1.03× faster |
| arccos | 1,024 elements | 4,367.5 | 4,229.3 | 1.03× faster |
| Output reuse: expm1 **Below 2.0×** | 512 × 3, float64 | 5,852.2 | 5,664.2 | 1.03× faster |
| tan | 1,024 elements | 4,413.6 | 4,265.5 | 1.03× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 11,700.0 | 11,300.0 | 1.04× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 14,300.0 | 13,800.0 | 1.04× faster |
| Output reuse: cos **Below 2.0×** | 512 × 3, float64 | 5,804.5 | 5,595.2 | 1.04× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 78,512.2 | 75,242.0 | 1.04× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 11,400.0 | 10,900.0 | 1.05× faster |
| arcsin | 1,024 elements | 4,119.0 | 3,935.5 | 1.05× faster |
| expm1 | 1,024 elements | 3,868.5 | 3,689.0 | 1.05× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 11,600.0 | 11,050.0 | 1.05× faster |
| Output reuse: sin **Below 2.0×** | 512 × 3, float64 | 5,872.0 | 5,590.5 | 1.05× faster |
| log1p | 1,024 elements | 5,026.5 | 4,784.0 | 1.05× faster |
| arctan | 1,024 elements | 3,443.5 | 3,272.5 | 1.05× faster |
| cos | 1,024 elements | 4,272.7 | 4,041.6 | 1.06× faster |
| Array method: tolist | 1,024 elements | 16,826.0 | 15,909.0 | 1.06× faster |
| Output reuse: arctan2 **Below 2.0×** | 512 × 3, float64 | 11,495.7 | 10,853.7 | 1.06× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,100.0 | 11,400.0 | 1.06× faster |
| Output reuse: tan **Below 2.0×** | 512 × 3, float64 | 6,155.5 | 5,795.2 | 1.06× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 11,900.0 | 11,200.0 | 1.06× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 90,152.0 | 84,658.2 | 1.06× faster |
| Array method: tobytes | 1,024 elements | 232.9 | 218.3 | 1.07× faster |
| Arguments: array copy | 8 × 3, float64 | 111.5 | 104.0 | 1.07× faster |
| Array protocol: reversed | 3 int64 elements | 268.1 | 249.1 | 1.08× faster |
| Arguments: array copy | 512 × 3, float64 | 140.0 | 130.0 | 1.08× faster |
| Arguments: asarray copy | 512 × 3, float64 | 140.0 | 130.0 | 1.08× faster |
| sin out | 512 elements | 2,360.0 | 2,170.0 | 1.09× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 1,100.0 | 1.09× faster |
| pow | 1,024 elements | 6,819.8 | 6,235.7 | 1.09× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 1,000.0 | 1.10× faster |
| Array method: transpose | 3 elements | 196.0 | 176.8 | 1.11× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 74,852.0 | 67,481.5 | 1.11× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 900.0 | 1.11× faster |
| Array method: tobytes | 3 elements | 101.9 | 91.6 | 1.11× faster |
| Array method: reshape | 1,024 elements | 167.5 | 149.9 | 1.12× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 59,750.2 | 53,281.0 | 1.12× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 900.0 | 800.0 | 1.12× faster |
| Array method: tolist.rows | 3 × 3 float64 | 227.5 | 200.5 | 1.13× faster |
| Arguments: asarray copy | 8 × 3, float64 | 111.5 | 98.0 | 1.14× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 800.0 | 700.0 | 1.14× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 800.0 | 700.0 | 1.14× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 800.0 | 700.0 | 1.14× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 800.0 | 700.0 | 1.14× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 800.0 | 700.0 | 1.14× faster |
| Array method: transpose | 1,024 elements | 199.2 | 173.0 | 1.15× faster |
| power | 1,024 elements | 6,853.7 | 5,901.8 | 1.16× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,219.0 | 1,042.1 | 1.17× faster |
| Array method: ravel | 3 elements | 114.6 | 96.5 | 1.19× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 139.3 | 117.2 | 1.19× faster |
| Output reuse: power **Below 2.0×** | 512 × 3, float64 | 10,409.2 | 8,737.0 | 1.19× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 10,500.0 | 8,800.0 | 1.19× faster |
| Output reuse: log2 **Below 2.0×** | 512 × 3, float64 | 5,532.5 | 4,596.3 | 1.20× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,100.0 | 899.9 | 1.22× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 10,500.0 | 8,500.0 | 1.24× faster |
| Output reuse: log **Below 2.0×** | 512 × 3, float64 | 5,549.7 | 4,489.7 | 1.24× faster |
| log2 | 1,024 elements | 3,672.8 | 2,957.2 | 1.24× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,000.0 | 800.0 | 1.25× faster |
| in-place power | 3 elements | 500.0 | 400.0 | 1.25× faster |
| Arguments: astype copy | 512 × 3, float64 | 170.0 | 135.0 | 1.26× faster |
| log | 1,024 elements | 3,638.0 | 2,888.3 | 1.26× faster |
| Array method: ravel | 1,024 elements | 123.2 | 97.1 | 1.27× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,400.0 | 1,100.0 | 1.27× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| Output reuse: arcsinh **Below 2.0×** | 8 × 3, float64 | 379.2 | 294.7 | 1.29× faster |
| Output reuse: sinh **Below 2.0×** | 8 × 3, float64 | 350.0 | 269.8 | 1.30× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,300.0 | 1,000.0 | 1.30× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,388.3 | 1,064.7 | 1.30× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,050.0 | 800.0 | 1.31× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,050.0 | 799.9 | 1.31× faster |
| Arguments: astype copy | 8 × 3, float64 | 127.0 | 96.5 | 1.32× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 9,300.0 | 7,000.0 | 1.33× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| exp | 1,024 elements | 3,314.5 | 2,456.0 | 1.35× faster |
| Output reuse: sqrt **Below 2.0×** | 512 × 3, float64 | 731.5 | 540.3 | 1.35× faster |
| Array method: reshape | 3 elements | 177.3 | 129.9 | 1.36× faster |
| Output reuse: log1p **Below 2.0×** | 8 × 3, float64 | 302.7 | 221.5 | 1.37× faster |
| Output reuse: log10 **Below 2.0×** | 8 × 3, float64 | 329.3 | 240.2 | 1.37× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 800.0 | 1.38× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,100.0 | 800.0 | 1.38× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 9,500.0 | 6,900.1 | 1.38× faster |
| Output reuse: sin **Below 2.0×** | 4 × 4 × 8, stepped int64 input and float64 output | 1,158.7 | 841.0 | 1.38× faster |
| Output reuse: exp **Below 2.0×** | 512 × 3, float64 | 4,894.7 | 3,547.8 | 1.38× faster |
| empty | 1,024 elements | 156.2 | 111.8 | 1.40× faster |
| nvarray | 3 elements | 135.4 | 95.1 | 1.42× faster |
| Output reuse: expm1 **Below 2.0×** | 8 × 3, float64 | 292.5 | 205.0 | 1.43× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,000.0 | 700.0 | 1.43× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,000.0 | 700.0 | 1.43× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,000.0 | 700.0 | 1.43× faster |
| zeros | 1,024 elements | 238.7 | 167.0 | 1.43× faster |
| Output reuse: arcsin **Below 2.0×** | 8 × 3, float64 | 290.2 | 202.8 | 1.43× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,300.0 | 900.0 | 1.44× faster |
| empty | 3 elements | 125.0 | 85.8 | 1.46× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,050.0 | 700.0 | 1.50× faster |
| Output reuse: arctan **Below 2.0×** | 8 × 3, float64 | 274.0 | 182.2 | 1.50× faster |
| zeros | 3 elements | 135.9 | 89.7 | 1.52× faster |
| Output reuse: arccos **Below 2.0×** | 8 × 3, float64 | 321.5 | 211.8 | 1.52× faster |
| Output reuse: tan **Below 2.0×** | 8 × 3, float64 | 310.3 | 204.0 | 1.52× faster |
| float64 | scalar 3 | 129.3 | 85.0 | 1.52× faster |
| float64 | scalar 1,024 | 128.5 | 84.3 | 1.52× faster |
| nvarray | 1,024 elements | 231.5 | 148.1 | 1.56× faster |
| sqrt | 1,024 elements | 633.6 | 405.1 | 1.56× faster |
| sqrt out | 512 elements | 490.0 | 310.0 | 1.58× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 11,650.0 | 7,300.0 | 1.60× faster |
| Output reuse: log2 **Below 2.0×** | 8 × 3, float64 | 294.0 | 183.5 | 1.60× faster |
| Output reuse: log **Below 2.0×** | 8 × 3, float64 | 294.7 | 182.2 | 1.62× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 11,550.0 | 7,100.0 | 1.63× faster |
| Array method: copy | 3 elements | 176.5 | 107.3 | 1.64× faster |
| sin out | 8 elements | 330.0 | 200.0 | 1.65× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 9,108.2 | 5,519.1 | 1.65× faster |
| arctan2 | 3 elements | 260.0 | 157.2 | 1.65× faster |
| iterable | 3 elements | 112.8 | 67.8 | 1.66× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,920.7 | 5,340.6 | 1.67× faster |
| Output reuse: cos **Below 2.0×** | 8 × 3, float64 | 289.0 | 173.0 | 1.67× faster |
| arcsinh | 3 elements | 259.3 | 154.2 | 1.68× faster |
| iterable | 1,024 elements | 114.2 | 67.5 | 1.69× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 9,077.7 | 5,353.9 | 1.70× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 390.0 | 230.0 | 1.70× faster |
| Array method: flatten | 3 elements | 187.7 | 110.5 | 1.70× faster |
| arctan | 3 elements | 238.3 | 140.0 | 1.70× faster |
| Output reuse: sin **Below 2.0×** | 8 × 3, float64 | 297.8 | 173.5 | 1.72× faster |
| log10 | 3 elements | 248.8 | 144.8 | 1.72× faster |
| Output reuse: exp **Below 2.0×** | 8 × 3, float64 | 284.5 | 165.5 | 1.72× faster |
| sinh | 3 elements | 260.2 | 151.2 | 1.72× faster |
| arcsin | 3 elements | 247.0 | 143.2 | 1.72× faster |
| Arguments: empty like shape | 8 × 3, float64 | 290.8 | 168.5 | 1.73× faster |
| expm1 | 3 elements | 245.7 | 141.5 | 1.74× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 984.0 | 566.4 | 1.74× faster |
| tan | 3 elements | 218.2 | 125.4 | 1.74× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,293.0 | 5,333.2 | 1.74× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,400.0 | 799.9 | 1.75× faster |
| Output reuse: square **Below 2.0×** | 16 × 8, float64, column-major input and output | 328.3 | 187.2 | 1.75× faster |
| log1p | 3 elements | 249.5 | 142.0 | 1.76× faster |
| sin | 3 elements | 223.4 | 127.1 | 1.76× faster |
| arccos | 3 elements | 231.8 | 131.8 | 1.76× faster |
| Output reuse: sqrt **Below 2.0×** | 16 × 8, float64, column-major input and output | 324.0 | 184.2 | 1.76× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,162.5 | 5,199.2 | 1.76× faster |
| where(condition): 1d | 8 elements | 300.0 | 170.0 | 1.76× faster |
| Column-major output: divide | 16 × 8, float64, transposed | 363.0 | 205.0 | 1.77× faster |
| exp | 3 elements | 240.5 | 135.7 | 1.77× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 8,831.2 | 4,977.7 | 1.77× faster |
| cos | 3 elements | 219.8 | 123.2 | 1.78× faster |
| log2 | 3 elements | 243.0 | 135.5 | 1.79× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 500.0 | 1.80× faster |
| in-place power | 1,024 elements | 900.0 | 500.0 | 1.80× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 516.3 | 286.8 | 1.80× faster |
| bitwise xor | 1,024 elements | 481.6 | 265.6 | 1.81× faster |
| log | 3 elements | 251.7 | 138.8 | 1.81× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 990.2 | 545.7 | 1.81× faster |
| Column-major output: greater | 16 × 8, float64, transposed | 342.7 | 188.7 | 1.82× faster |
| integer subtract | 1,024 elements, int64 | 477.0 | 262.5 | 1.82× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,000.0 | 550.0 | 1.82× faster |
| Column-major output: sqrt | 16 × 8, float64, transposed | 355.0 | 195.2 | 1.82× faster |
| deg2rad | 3 elements | 217.9 | 119.5 | 1.82× faster |
| Column-major output: less equal | 16 × 8, float64, transposed | 343.0 | 187.7 | 1.83× faster |
| Column-major output: less | 16 × 8, float64, transposed | 360.0 | 197.0 | 1.83× faster |
| radians | 3 elements | 217.3 | 118.8 | 1.83× faster |
| Output reuse: negative **Below 2.0×** | 16 × 8, float64, column-major input and output | 328.7 | 179.3 | 1.83× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,584.4 | 862.5 | 1.84× faster |
| Column-major output: equal | 16 × 8, float64, transposed | 363.3 | 197.5 | 1.84× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 1,664.5 | 901.6 | 1.85× faster |
| integer multiply | 1,024 elements, int64 | 657.1 | 355.7 | 1.85× faster |
| Output reuse: invert **Below 2.0×** | 16 × 8, int64, column-major input and output | 327.2 | 177.0 | 1.85× faster |
| Output reuse: divide **Below 2.0×** | 16 × 8, float64, column-major input and output | 358.0 | 193.5 | 1.85× faster |
| bitwise and | 1,024 elements | 486.5 | 262.7 | 1.85× faster |
| hypot | 3 elements | 244.0 | 131.6 | 1.85× faster |
| divide | 1,024 elements | 475.1 | 256.2 | 1.85× faster |
| degrees | 3 elements | 219.4 | 118.3 | 1.85× faster |
| Output reuse: floor **Below 2.0×** | 16 × 8, float64, column-major input and output | 310.3 | 167.3 | 1.85× faster |
| frombuffer.writable | 3 elements | 200.0 | 107.8 | 1.86× faster |
| Column-major output: bitwise and | 16 × 8, int64, transposed | 370.2 | 199.5 | 1.86× faster |
| Column-major output: greater equal | 16 × 8, float64, transposed | 366.0 | 197.0 | 1.86× faster |
| Column-major output: square | 16 × 8, float64, transposed | 327.0 | 175.5 | 1.86× faster |
| integer less equal | 1,024 elements, int64 | 405.4 | 217.5 | 1.86× faster |
| Column-major output: add | 16 × 8, float64, transposed | 352.0 | 188.5 | 1.87× faster |
| frombuffer.writable | 1,024 elements | 203.0 | 108.5 | 1.87× faster |
| integer floor divide | 3 elements, int64 | 243.6 | 130.1 | 1.87× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 666.0 | 355.5 | 1.87× faster |
| Output reuse: absolute **Below 2.0×** | 16 × 8, float64, column-major input and output | 333.5 | 178.0 | 1.87× faster |
| Output reuse: add **Below 2.0×** | 16 × 8, float64, column-major input and output | 356.0 | 190.0 | 1.87× faster |
| Column-major output: bitwise or | 16 × 8, int64, transposed | 373.0 | 199.0 | 1.87× faster |
| sqrt out | 8 elements | 300.0 | 160.0 | 1.88× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,500.0 | 800.0 | 1.88× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 672.7 | 358.6 | 1.88× faster |
| Array method: copy | 1,024 elements | 356.1 | 189.8 | 1.88× faster |
| true divide | 1,024 elements | 477.6 | 254.4 | 1.88× faster |
| concatenate | 1,024 elements | 775.3 | 412.8 | 1.88× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 1,650.0 | 1.88× faster |
| where(condition): 2d | 8 × 2 | 470.0 | 250.0 | 1.88× faster |
| Output reuse: bitwise and **Below 2.0×** | 16 × 8, int64, column-major input and output | 360.2 | 191.5 | 1.88× faster |
| Array method: astype | 3 elements | 222.0 | 118.0 | 1.88× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,670.3 | 887.5 | 1.88× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,200.0 | 1,700.0 | 1.88× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 9,692.2 | 5,148.4 | 1.88× faster |
| Column-major output: add | 16 × 8, int64, transposed | 381.0 | 202.3 | 1.88× faster |
| integer minimum | 1,024 elements, int64 | 471.6 | 250.4 | 1.88× faster |
| Output reuse: add **Below 2.0×** | 16 × 8, int64, column-major input and output | 363.5 | 192.8 | 1.89× faster |
| Column-major output: bitwise xor | 16 × 8, int64, transposed | 377.0 | 199.7 | 1.89× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 308.8 | 163.5 | 1.89× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 9,235.9 | 4,888.3 | 1.89× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 870.0 | 460.0 | 1.89× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 870.0 | 460.0 | 1.89× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 1,672.3 | 883.6 | 1.89× faster |
| Output reuse: bitwise or **Below 2.0×** | 16 × 8, int64, column-major input and output | 360.2 | 190.2 | 1.89× faster |
| Arguments: bincount weights | 8 elements | 349.5 | 184.5 | 1.89× faster |
| Column-major output: subtract | 16 × 8, float64, transposed | 370.2 | 195.3 | 1.90× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 502.7 | 265.0 | 1.90× faster |
| integer operator.power | 3 elements, int64 | 264.0 | 139.1 | 1.90× faster |
| bitwise or | 1,024 elements | 481.0 | 252.7 | 1.90× faster |
| Column-major output: invert | 16 × 8, int64, transposed | 343.2 | 180.3 | 1.90× faster |
| Output reuse: power **Below 2.0×** | 8 × 3, float64 | 492.2 | 258.5 | 1.90× faster |
| Column-major output: multiply | 16 × 8, float64, transposed | 373.0 | 195.8 | 1.91× faster |
| Output reuse: arctan2 **Below 2.0×** | 8 × 3, float64 | 533.5 | 280.0 | 1.91× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,451.6 | 4,959.8 | 1.91× faster |
| less equal | 1,024 elements | 411.9 | 216.0 | 1.91× faster |
| Output reuse: abs **Below 2.0×** | 512 × 3, float64 | 420.5 | 220.5 | 1.91× faster |
| Column-major output: negative | 16 × 8, float64, transposed | 327.8 | 171.8 | 1.91× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,710.2 | 5,087.9 | 1.91× faster |
| Array method: flatten | 1,024 elements | 367.9 | 192.7 | 1.91× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 680.1 | 356.2 | 1.91× faster |
| Column-major output: not equal | 16 × 8, float64, transposed | 361.0 | 189.0 | 1.91× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 392.7 | 205.5 | 1.91× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 498.3 | 260.7 | 1.91× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,250.0 | 1,700.0 | 1.91× faster |
| equal | 1,024 elements | 416.0 | 217.4 | 1.91× faster |
| operator.xor | 1,024 elements | 503.8 | 263.0 | 1.92× faster |
| Column-major output: absolute | 16 × 8, float64, transposed | 332.0 | 173.3 | 1.92× faster |
| Output reuse: subtract **Below 2.0×** | 16 × 8, float64, column-major input and output | 355.2 | 184.8 | 1.92× faster |
| Output reuse: multiply **Below 2.0×** | 16 × 8, float64, column-major input and output | 360.5 | 187.5 | 1.92× faster |
| add | 1,024 elements | 443.3 | 229.9 | 1.93× faster |
| rad2deg | 3 elements | 226.8 | 117.6 | 1.93× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 493.0 | 255.5 | 1.93× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 645.3 | 334.4 | 1.93× faster |
| minimum | 1,024 elements | 448.7 | 232.3 | 1.93× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 363.5 | 188.0 | 1.93× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 14,700.0 | 7,600.0 | 1.93× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 701.2 | 362.5 | 1.93× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 1,600.0 | 1.94× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 322.7 | 166.5 | 1.94× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 444.5 | 229.0 | 1.94× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,826.7 | 1,455.7 | 1.94× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 855.5 | 440.5 | 1.94× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 464.8 | 239.2 | 1.94× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 656.2 | 337.5 | 1.94× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 15,200.0 | 7,800.0 | 1.95× faster |
| Arguments: transpose axes | 512 × 3, float64 | 430.0 | 220.0 | 1.95× faster |
| integer negative | 1,024 elements, int64 | 375.9 | 192.2 | 1.96× faster |
| integer less | 1,024 elements, int64 | 406.6 | 207.8 | 1.96× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,441.7 | 736.0 | 1.96× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 447.7 | 228.5 | 1.96× faster |
| concatenate | 3 elements | 429.2 | 218.7 | 1.96× faster |
| 2D repeat, axis 0 | 48 × 64, count 2 | 1,586.8 | 808.5 | 1.96× faster |
| integer operator.subtract | 1,024 elements, int64 | 503.7 | 256.6 | 1.96× faster |
| Output reuse: bitwise xor **Below 2.0×** | 16 × 8, int64, column-major input and output | 372.2 | 189.5 | 1.96× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 689.8 | 351.2 | 1.96× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 508.3 | 258.6 | 1.97× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 625.3 | 318.0 | 1.97× faster |
| Column-major output: floor | 16 × 8, float64, transposed | 354.0 | 179.7 | 1.97× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 755.1 | 383.2 | 1.97× faster |
| integer maximum | 1,024 elements, int64 | 466.2 | 236.5 | 1.97× faster |
| integer operator.multiply | 1,024 elements, int64 | 695.0 | 352.0 | 1.97× faster |
| Output reuse: isfinite **Below 2.0×** | 512 × 3, float64 | 363.7 | 184.2 | 1.97× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 881.5 | 446.0 | 1.98× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 748.4 | 378.5 | 1.98× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 463.8 | 234.5 | 1.98× faster |
| integer greater equal | 1,024 elements, int64 | 408.8 | 206.6 | 1.98× faster |
| logical and | 3 elements | 245.8 | 124.2 | 1.98× faster |
| integer greater | 1,024 elements, int64 | 428.8 | 216.5 | 1.98× faster |
| isnan | 1,024 elements | 387.3 | 195.5 | 1.98× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,438.8 | 725.5 | 1.98× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 705.5 | 355.5 | 1.98× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 485.8 | 244.5 | 1.99× faster |
| multiply | 1,024 elements | 442.3 | 222.6 | 1.99× faster |
| Output reuse: divmod **Below 2.0×** | 8 × 3, float64 | 745.3 | 375.0 | 1.99× faster |
| array | 3 elements | 218.1 | 109.7 | 1.99× faster |
| Output reuse: logical not **Below 2.0×** | 16 × 8, float64, column-major input and output | 356.5 | 179.3 | 1.99× faster |
| less | 1,024 elements | 412.8 | 207.5 | 1.99× faster |
| operator.divmod | 3 elements | 573.8 | 288.3 | 1.99× faster |
| Column-major output: logical or | 16 × 8, float64, transposed | 416.0 | 209.0 | 1.99× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 465.0 | 233.5 | 1.99× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 507.0 | 254.5 | 1.99× faster |
| greater equal | 1,024 elements | 415.1 | 208.3 | 1.99× faster |
| Column-major output: logical and | 16 × 8, float64, transposed | 413.3 | 207.0 | 2.00× faster |
| Arguments: astype dtype | 8 × 3, float64 | 219.8 | 110.0 | 2.00× faster |
| integer remainder | 3 elements, int64 | 258.0 | 129.1 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,600.0 | 800.0 | 2.00× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,000.0 | 500.0 | 2.00× faster |
| in-place floor divide | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise and | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise or | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise xor | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place left shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place right shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| Arguments: astype dtype | 512 × 3, float64 | 580.0 | 290.0 | 2.00× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 660.0 | 330.0 | 2.00× faster |
| in-place mod | 3 elements | 800.0 | 399.9 | 2.00× faster |
| Output reuse: square | 512 × 3, float64 | 391.3 | 195.5 | 2.00× faster |
| Output reuse: less | 16 × 8, float64, column-major input and output | 362.7 | 181.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 532.5 | 265.7 | 2.00× faster |
| fmin | 1,024 elements | 506.7 | 252.7 | 2.01× faster |
| Column-major output: logical not | 16 × 8, float64, transposed | 385.8 | 192.3 | 2.01× faster |
| Output reuse: absolute | 128 × 256, float64, column-major input and output | 5,698.8 | 2,840.4 | 2.01× faster |
| Output reuse: greater | 16 × 8, float64, column-major input and output | 344.8 | 171.8 | 2.01× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 666.4 | 332.0 | 2.01× faster |
| integer divmod | 3 elements, int64 | 542.6 | 270.1 | 2.01× faster |
| Output reuse: trunc | 512 × 3, float64 | 403.5 | 200.8 | 2.01× faster |
| fmax | 1,024 elements | 506.5 | 251.8 | 2.01× faster |
| Output reuse: floor | 128 × 256, float64, column-major input and output | 5,771.6 | 2,866.2 | 2.01× faster |
| Output reuse: rint | 512 × 3, float64 | 385.8 | 191.5 | 2.01× faster |
| integer equal | 1,024 elements, int64 | 414.4 | 205.6 | 2.02× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 686.7 | 340.6 | 2.02× faster |
| Output reuse: equal | 16 × 8, float64, column-major input and output | 344.8 | 171.0 | 2.02× faster |
| Output reuse: greater equal | 16 × 8, float64, column-major input and output | 367.8 | 182.3 | 2.02× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 10,800.0 | 5,350.0 | 2.02× faster |
| Output reuse: floor | 512 × 3, float64 | 390.3 | 193.3 | 2.02× faster |
| Output reuse: logical or | 16 × 8, float64, column-major input and output | 389.5 | 192.8 | 2.02× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 465.0 | 230.0 | 2.02× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 727.3 | 359.4 | 2.02× faster |
| sum | 4 × 32 × 8 × 8, bool, strided axes (0, 2) | 15,685.2 | 7,749.5 | 2.02× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 788.3 | 389.1 | 2.03× faster |
| squeeze | 1 × 16 × 64 | 248.2 | 122.5 | 2.03× faster |
| Arguments: tobytes order | 8 × 3, float64 | 246.5 | 121.5 | 2.03× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 669.1 | 329.7 | 2.03× faster |
| Output reuse: not equal | 16 × 8, float64, column-major input and output | 366.5 | 180.5 | 2.03× faster |
| greater | 1,024 elements | 456.4 | 224.7 | 2.03× faster |
| empty like | 3 elements | 218.8 | 107.7 | 2.03× faster |
| isinf | 1,024 elements | 383.3 | 188.2 | 2.04× faster |
| Output reuse: ceil | 512 × 3, float64 | 391.5 | 192.2 | 2.04× faster |
| power | 3 elements | 256.5 | 125.8 | 2.04× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 542.5 | 266.0 | 2.04× faster |
| Output reuse: logical and | 16 × 8, float64, column-major input and output | 416.2 | 204.0 | 2.04× faster |
| Output reuse: negative | 512 × 3, float64 | 418.2 | 204.5 | 2.04× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 708.6 | 346.5 | 2.05× faster |
| Output reuse: less equal | 16 × 8, float64, column-major input and output | 349.3 | 170.7 | 2.05× faster |
| integer mod | 3 elements, int64 | 255.4 | 124.7 | 2.05× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 693.0 | 338.3 | 2.05× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 796.1 | 388.3 | 2.05× faster |
| Arguments: empty like shape | 512 × 3, float64 | 390.0 | 190.0 | 2.05× faster |
| Output reuse: divide | 512 × 3, float64 | 625.5 | 304.5 | 2.05× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 503.5 | 245.0 | 2.06× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 900.2 | 438.0 | 2.06× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 687.5 | 334.0 | 2.06× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,057.0 | 998.8 | 2.06× faster |
| Output reuse: fmax | 512 × 3, float64 | 768.8 | 373.2 | 2.06× faster |
| square | 1,024 elements | 416.7 | 202.0 | 2.06× faster |
| signbit | 3 elements | 238.3 | 115.5 | 2.06× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,059.4 | 997.7 | 2.06× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 1,958.6 | 948.4 | 2.07× faster |
| column stack | 1,024 elements | 1,817.8 | 879.5 | 2.07× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 1,756.6 | 848.8 | 2.07× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,900.0 | 1,400.0 | 2.07× faster |
| Output reuse: negative | 4 × 512 × 8, reversed float64 input and stepped output | 11,661.7 | 5,629.0 | 2.07× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 1,961.7 | 946.1 | 2.07× faster |
| Overlapping slice assignment | 8 × 31, stepped int64 | 431.7 | 208.2 | 2.07× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 684.0 | 329.7 | 2.07× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 19,100.0 | 9,200.0 | 2.08× faster |
| isnan | 3 elements | 244.8 | 117.8 | 2.08× faster |
| Output reuse: logical and | 128 × 256, float64, column-major input and output | 15,836.9 | 7,619.1 | 2.08× faster |
| isinf | 3 elements | 240.7 | 115.8 | 2.08× faster |
| integer negative | 3 elements, int64 | 224.5 | 108.0 | 2.08× faster |
| Output reuse: nanmin across strided rows | 512 × 64, float64, step 2 | 14,745.0 | 7,088.2 | 2.08× faster |
| subtract | 1,024 elements | 473.3 | 227.0 | 2.09× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,210.0 | 580.0 | 2.09× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 698.4 | 334.4 | 2.09× faster |
| integer absolute | 3 elements, int64 | 215.8 | 103.3 | 2.09× faster |
| integer operator.greater equal | 1,024 elements, int64 | 448.4 | 214.6 | 2.09× faster |
| bitwise invert | 3 elements | 213.8 | 102.3 | 2.09× faster |
| Strided predicates: signbit | 4 × 32 × 32, int64, reversed batches, stepped last axis | 2,491.6 | 1,190.8 | 2.09× faster |
| linalg.norm | 32 × 64, float64, ord=2.5 | 17,683.2 | 8,435.4 | 2.10× faster |
| bitwise not | 3 elements | 214.1 | 102.1 | 2.10× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 1,827.0 | 871.1 | 2.10× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 10,700.0 | 5,100.0 | 2.10× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 747.7 | 356.2 | 2.10× faster |
| invert | 3 elements | 225.2 | 107.2 | 2.10× faster |
| ravel multi index | 16 × 16, broadcast, per-axis modes | 2,180.5 | 1,037.7 | 2.10× faster |
| sign | 1,024 elements | 721.3 | 343.0 | 2.10× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 657.8 | 312.5 | 2.10× faster |
| Output reuse: sign | 512 × 3, float64 | 891.3 | 423.3 | 2.11× faster |
| Strided predicates: isnan | 4 × 32 × 32, float64, reversed batches, stepped last axis | 2,392.7 | 1,136.2 | 2.11× faster |
| Arguments: fromiter count | 8 Python integers | 527.7 | 250.5 | 2.11× faster |
| Column-major output: logical xor | 16 × 8, float64, transposed | 426.5 | 202.2 | 2.11× faster |
| Output reuse: fmin | 512 × 3, float64 | 752.5 | 356.5 | 2.11× faster |
| maximum | 1,024 elements | 470.5 | 222.9 | 2.11× faster |
| integer operator.less equal | 1,024 elements, int64 | 431.5 | 204.4 | 2.11× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 739.1 | 350.0 | 2.11× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 717.6 | 339.8 | 2.11× faster |
| trunc | 1,024 elements | 419.5 | 198.5 | 2.11× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 346.9 | 164.1 | 2.11× faster |
| integer maximum | 3 elements, int64 | 247.2 | 116.8 | 2.12× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 720.0 | 340.0 | 2.12× faster |
| minimum | 3 elements | 244.0 | 115.1 | 2.12× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,270.0 | 1,070.0 | 2.12× faster |
| Column-major output: logical or | 128 × 256, float64, transposed | 15,593.1 | 7,348.5 | 2.12× faster |
| Output reuse: logical or | 128 × 256, float64, column-major input and output | 15,451.1 | 7,281.4 | 2.12× faster |
| 2D vector component-wise division | pre-existing rows | 268.8 | 126.6 | 2.12× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 736.7 | 346.9 | 2.12× faster |
| integer minimum | 3 elements, int64 | 252.3 | 118.8 | 2.12× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 730.1 | 343.4 | 2.13× faster |
| right shift | 1,024 elements | 555.7 | 261.1 | 2.13× faster |
| integer operator.equal | 1,024 elements, int64 | 450.2 | 211.3 | 2.13× faster |
| square | 3 elements | 241.3 | 113.2 | 2.13× faster |
| logical not | 3 elements | 225.9 | 105.9 | 2.13× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 693.4 | 325.0 | 2.13× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 960.0 | 449.9 | 2.13× faster |
| Arguments: transpose axes | 8 × 3, float64 | 389.7 | 182.5 | 2.14× faster |
| integer operator.less | 1,024 elements, int64 | 432.8 | 202.5 | 2.14× faster |
| isfinite | 3 elements | 247.5 | 115.8 | 2.14× faster |
| fmin.different | 1,024 elements | 486.5 | 227.5 | 2.14× faster |
| isscalar | 1,024 elements | 563.7 | 263.2 | 2.14× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 1,400.0 | 2.14× faster |
| pow | 3 elements | 271.1 | 126.5 | 2.14× faster |
| sort | 256 × 64, int64, wide range, strided axis 0 | 333,908.7 | 155,489.7 | 2.15× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 709.8 | 330.5 | 2.15× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 20,300.0 | 9,450.0 | 2.15× faster |
| maximum | 3 elements | 258.1 | 120.0 | 2.15× faster |
| Array method: astype | 1,024 elements | 474.1 | 220.2 | 2.15× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 691.4 | 321.1 | 2.15× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 723.4 | 335.9 | 2.15× faster |
| integer add | 1,024 elements, int64 | 474.9 | 220.5 | 2.15× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 732.0 | 339.8 | 2.15× faster |
| isscalar | 3 elements | 562.5 | 261.0 | 2.16× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 660.5 | 306.2 | 2.16× faster |
| Output reuse: negative | 128 × 256, float64, column-major input and output | 6,078.0 | 2,815.1 | 2.16× faster |
| Output reuse: less equal | 512 × 3, float64 | 520.8 | 241.2 | 2.16× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 688.3 | 318.7 | 2.16× faster |
| Strided predicates: isnan | 128 × 256, float64, transposed, column-major output | 3,844.5 | 1,777.1 | 2.16× faster |
| not equal | 1,024 elements | 451.3 | 208.6 | 2.16× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 735.5 | 339.8 | 2.16× faster |
| Output reuse: greater equal | 512 × 3, float64 | 517.3 | 238.5 | 2.17× faster |
| isfinite | 1,024 elements | 384.2 | 177.0 | 2.17× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 673.4 | 310.2 | 2.17× faster |
| Output reuse: add | 1,024 elements, packed float64 | 421.8 | 194.3 | 2.17× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 376.6 | 173.4 | 2.17× faster |
| Column-major output: invert | 128 × 256, int64, transposed | 5,879.7 | 2,706.9 | 2.17× faster |
| integer not equal | 1,024 elements, int64 | 471.3 | 216.9 | 2.17× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 723.4 | 332.8 | 2.17× faster |
| Output reuse: equal | 512 × 3, float64 | 516.5 | 237.5 | 2.17× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 696.9 | 320.3 | 2.18× faster |
| Array method: max | 1,024 elements | 482.0 | 221.4 | 2.18× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 726.6 | 333.6 | 2.18× faster |
| logical and | 1,024 elements | 762.5 | 350.0 | 2.18× faster |
| negative | 1,024 elements | 416.7 | 191.2 | 2.18× faster |
| Output reuse: less | 512 × 3, float64 | 516.5 | 236.8 | 2.18× faster |
| Output reuse: negative | 4 × 4 × 8, reversed float64 input and stepped output | 513.3 | 235.3 | 2.18× faster |
| Output reuse: add | 512 × 3, float64 | 551.0 | 252.5 | 2.18× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 711.7 | 325.8 | 2.18× faster |
| integer abs | 3 elements, int64 | 215.0 | 98.2 | 2.19× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 726.2 | 331.6 | 2.19× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 682.0 | 311.3 | 2.19× faster |
| fromiter | 3 elements | 462.5 | 211.0 | 2.19× faster |
| abs | 1,024 elements | 414.8 | 189.2 | 2.19× faster |
| Output reuse: greater | 512 × 3, float64 | 520.5 | 237.0 | 2.20× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,078.5 | 946.1 | 2.20× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 695.3 | 316.4 | 2.20× faster |
| integer operator.negative | 1,024 elements, int64 | 425.1 | 193.3 | 2.20× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| in-place bitwise and | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| in-place bitwise or | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| in-place bitwise xor | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| in-place left shift | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| in-place right shift | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| Column-major output: negative | 128 × 256, float64, transposed | 5,783.0 | 2,626.1 | 2.20× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 725.4 | 329.3 | 2.20× faster |
| Output reuse: radians | 8 × 3, float64 | 223.0 | 101.0 | 2.21× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 740.2 | 335.2 | 2.21× faster |
| Column-major output: square | 128 × 256, float64, transposed | 5,924.2 | 2,682.5 | 2.21× faster |
| size | 3 elements | 198.0 | 89.5 | 2.21× faster |
| signbit | 1,024 elements | 362.2 | 163.7 | 2.21× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,400.0 | 4,700.0 | 2.21× faster |
| ndim | 1,024 elements | 159.0 | 71.8 | 2.21× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,540.2 | 1,145.3 | 2.22× faster |
| Output reuse: logical xor | 16 × 8, float64, column-major input and output | 428.8 | 193.3 | 2.22× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 573.0 | 258.2 | 2.22× faster |
| interp | 128 × 128, strided float64 queries, 2 samples | 49,980.2 | 22,512.5 | 2.22× faster |
| size | 1,024 elements | 198.0 | 89.0 | 2.22× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,350.0 | 4,650.0 | 2.23× faster |
| integer positive | 3 elements, int64 | 213.8 | 95.9 | 2.23× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 366.8 | 164.5 | 2.23× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 220.6 | 98.9 | 2.23× faster |
| Order queries: argmin | 256 × 128 float64, reversed | 21,228.2 | 9,515.0 | 2.23× faster |
| left shift | 1,024 elements | 527.1 | 236.2 | 2.23× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 355.9 | 159.4 | 2.23× faster |
| ndim | 3 elements | 159.5 | 71.3 | 2.24× faster |
| sort | 256 × 64, finite float64, strided axis 0 | 454,088.9 | 202,960.5 | 2.24× faster |
| Output reuse: multiply | 512 × 3, float64 | 554.0 | 247.5 | 2.24× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 5,824.5 | 2,601.8 | 2.24× faster |
| sign | 3 elements | 225.9 | 100.9 | 2.24× faster |
| Output reuse: equal | 128 × 256, float64, column-major input and output | 6,734.5 | 3,006.6 | 2.24× faster |
| Array protocol: unpickle | 3 int64 elements | 2,583.6 | 1,153.2 | 2.24× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 21,850.0 | 9,750.0 | 2.24× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 710.9 | 317.2 | 2.24× faster |
| integer operator.greater | 1,024 elements, int64 | 452.9 | 201.8 | 2.24× faster |
| Output reuse: degrees | 8 × 3, float64 | 224.5 | 100.0 | 2.24× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 568.4 | 253.1 | 2.25× faster |
| Output reuse: clip | 512 × 3, float64 | 1,684.8 | 750.0 | 2.25× faster |
| rint | 3 elements | 251.8 | 112.0 | 2.25× faster |
| sqrt | 3 elements | 222.6 | 99.0 | 2.25× faster |
| empty like | 1,024 elements | 253.0 | 112.5 | 2.25× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,128.9 | 946.1 | 2.25× faster |
| Strided predicates: isnan | 16 × 8, float64, transposed, column-major output | 259.0 | 115.0 | 2.25× faster |
| operator.floordiv | 3 elements | 277.6 | 123.2 | 2.25× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 538.7 | 238.7 | 2.26× faster |
| rint | 1,024 elements | 442.2 | 195.8 | 2.26× faster |
| trunc | 3 elements | 242.2 | 107.2 | 2.26× faster |
| ceil | 1,024 elements | 397.8 | 175.7 | 2.26× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 605.1 | 267.2 | 2.26× faster |
| Output reuse: subtract | 512 × 3, float64 | 558.8 | 246.5 | 2.27× faster |
| operator.right shift | 1,024 elements | 605.9 | 267.0 | 2.27× faster |
| Output reuse: positive | 4 × 512 × 8, reversed float64 input and stepped output | 12,576.0 | 5,539.5 | 2.27× faster |
| Column-major output: absolute | 128 × 256, float64, transposed | 5,836.0 | 2,567.2 | 2.27× faster |
| integer absolute | 1,024 elements, int64 | 445.4 | 195.8 | 2.27× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,604.5 | 2,024.1 | 2.27× faster |
| integer operator.remainder | 3 elements, int64 | 275.2 | 120.9 | 2.28× faster |
| Output reuse: isnan | 512 × 3, float64 | 379.5 | 166.5 | 2.28× faster |
| negative | 3 elements | 221.7 | 97.2 | 2.28× faster |
| Output reuse: vecdot | 8 × 3, float64 | 461.5 | 202.0 | 2.28× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 539.1 | 235.9 | 2.29× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,320.0 | 1,015.0 | 2.29× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,750.0 | 4,700.0 | 2.29× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 22,200.0 | 9,700.0 | 2.29× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,100.0 | 4,400.0 | 2.30× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 725.4 | 316.0 | 2.30× faster |
| Output reuse: bitwise xor | 128 × 256, int64, column-major input and output | 8,885.7 | 3,868.4 | 2.30× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, column-major output | 254.8 | 110.8 | 2.30× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 721.1 | 313.3 | 2.30× faster |
| Typed indices: unravel index | 1,024 indices, strided int64 matrix, C order | 3,736.0 | 1,621.2 | 2.30× faster |
| Output reuse: nanmax across strided rows | 512 × 64, float64, step 2 | 14,852.7 | 6,442.5 | 2.31× faster |
| 3D vector absolute value | pre-existing rows | 217.9 | 94.5 | 2.31× faster |
| absolute | 1,024 elements | 412.1 | 178.7 | 2.31× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 541.0 | 234.4 | 2.31× faster |
| floor | 1,024 elements | 409.3 | 177.3 | 2.31× faster |
| Strided predicates: isinf | 16 × 8, float64, transposed, column-major output | 258.0 | 111.7 | 2.31× faster |
| integer operator.add | 1,024 elements, int64 | 493.6 | 213.7 | 2.31× faster |
| copysign | 1,024 elements | 769.8 | 333.2 | 2.31× faster |
| nanmin | 1,024 elements, finite/NaN | 1,918.0 | 829.8 | 2.31× faster |
| abs | 3 elements | 219.6 | 95.0 | 2.31× faster |
| isclose | 128 × 128, strided int64, broadcast column | 50,000.7 | 21,630.2 | 2.31× faster |
| integer positive | 1,024 elements, int64 | 448.3 | 193.9 | 2.31× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 562.5 | 243.0 | 2.31× faster |
| Output reuse: invert | 4 × 4 × 8, reversed int64 input and stepped output | 514.5 | 222.0 | 2.32× faster |
| argsort | 256 × 64, int64, wide range, strided axis 0 | 381,798.2 | 164,672.2 | 2.32× faster |
| Output reuse: isinf | 512 × 3, float64 | 419.5 | 180.8 | 2.32× faster |
| Strided predicates: signbit | 16 × 8, float64, transposed, column-major output | 240.3 | 103.5 | 2.32× faster |
| Array method: min | 1,024 elements | 510.4 | 219.8 | 2.32× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 575.8 | 247.7 | 2.32× faster |
| absolute | 3 elements | 219.7 | 94.5 | 2.32× faster |
| Output reuse: positive | 4 × 4 × 8, reversed float64 input and stepped output | 513.5 | 220.8 | 2.33× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, column-major output | 3,783.4 | 1,626.8 | 2.33× faster |
| Column-major output: logical and | 128 × 256, float64, transposed | 15,724.7 | 6,760.4 | 2.33× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,350.0 | 580.0 | 2.33× faster |
| fabs | 3 elements | 241.0 | 103.5 | 2.33× faster |
| logical xor | 3 elements | 245.0 | 105.2 | 2.33× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 574.2 | 246.5 | 2.33× faster |
| Output reuse: floor divide | 8 × 3, float64 | 431.0 | 185.0 | 2.33× faster |
| Output reuse: square | 128 × 256, float64, column-major input and output | 6,058.7 | 2,600.4 | 2.33× faster |
| floor | 3 elements | 218.4 | 93.7 | 2.33× faster |
| unravel index | 3 elements | 557.0 | 238.8 | 2.33× faster |
| operator.left shift | 1,024 elements | 550.4 | 235.8 | 2.33× faster |
| result type | 3 elements | 165.3 | 70.8 | 2.33× faster |
| clip | 64 × 64, int64, broadcast array bounds | 7,627.0 | 3,262.3 | 2.34× faster |
| atleast 1d | 3 elements | 217.0 | 92.8 | 2.34× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 690.6 | 295.3 | 2.34× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,380.0 | 590.0 | 2.34× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,100.0 | 470.0 | 2.34× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,039.5 | 870.3 | 2.34× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 605.1 | 258.2 | 2.34× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 732.0 | 312.1 | 2.35× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 750.0 | 319.5 | 2.35× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 743.4 | 316.4 | 2.35× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,171.5 | 924.2 | 2.35× faster |
| Column-major output: add | 128 × 256, int64, transposed | 8,949.0 | 3,807.0 | 2.35× faster |
| integer abs | 1,024 elements, int64 | 470.3 | 199.8 | 2.35× faster |
| where(condition): 1d | 512 elements | 1,130.0 | 480.0 | 2.35× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 631.5 | 268.0 | 2.36× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 734.8 | 311.7 | 2.36× faster |
| integer operator.absolute | 3 elements, int64 | 236.6 | 100.3 | 2.36× faster |
| argsort | 256 × 64, finite float64, strided axis 0 | 499,763.4 | 211,795.5 | 2.36× faster |
| 3D vector unary plus | pre-existing rows | 236.5 | 100.0 | 2.36× faster |
| copysign | 3 elements | 274.0 | 115.8 | 2.37× faster |
| Column-major output: bitwise xor | 128 × 256, int64, transposed | 8,678.2 | 3,667.2 | 2.37× faster |
| Output reuse: sqrt | 4 × 4 × 8, stepped int64 input and float64 output | 574.0 | 242.5 | 2.37× faster |
| Output reuse: concatenate | 8 × 3, float64 | 496.7 | 209.7 | 2.37× faster |
| Output reuse: multiply | 128 × 256, float64, column-major input and output | 8,760.0 | 3,697.3 | 2.37× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 688.7 | 290.6 | 2.37× faster |
| logical or | 3 elements | 259.3 | 109.4 | 2.37× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 568.8 | 239.8 | 2.37× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 785.5 | 330.9 | 2.37× faster |
| logical or | 1,024 elements | 761.2 | 320.6 | 2.37× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 601.6 | 253.1 | 2.38× faster |
| Typed indices: repeat | 1,024 indices, int64 vector, strided int64 counts | 3,471.2 | 1,459.0 | 2.38× faster |
| reshape | 1,024 elements | 518.0 | 217.7 | 2.38× faster |
| column stack | 3 elements | 1,241.2 | 520.8 | 2.38× faster |
| integer power | 3 elements, int64 | 245.3 | 102.9 | 2.38× faster |
| Output reuse: less | 128 × 256, float64, column-major input and output | 6,393.6 | 2,681.9 | 2.38× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 568.4 | 238.3 | 2.39× faster |
| Output reuse: invert | 128 × 256, int64, column-major input and output | 5,886.1 | 2,467.5 | 2.39× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 676.6 | 283.6 | 2.39× faster |
| 2D repeat, axis 1 | 8 × 12, count 2 | 804.5 | 337.2 | 2.39× faster |
| multiply | 3 elements | 242.9 | 101.8 | 2.39× faster |
| positive | 3 elements | 228.2 | 95.6 | 2.39× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 680.9 | 285.2 | 2.39× faster |
| Arguments: tobytes order | 512 × 3, float64 | 860.0 | 360.0 | 2.39× faster |
| 2D tile | 48 × 64, reps (2, 3) | 6,360.7 | 2,659.5 | 2.39× faster |
| result type | 1,024 elements | 174.6 | 73.0 | 2.39× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 559.8 | 234.0 | 2.39× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 585.9 | 244.9 | 2.39× faster |
| 2D repeat, axis 1 | 64 × 48, reversed bool, variable counts | 7,233.0 | 3,020.8 | 2.39× faster |
| atleast 1d | 1,024 elements | 221.5 | 92.5 | 2.39× faster |
| Column-major output: floor | 128 × 256, float64, transposed | 6,041.3 | 2,522.5 | 2.39× faster |
| atleast 2d | 3 elements | 404.8 | 169.0 | 2.40× faster |
| interp | 16 × 16, strided float64 queries, 128 samples | 3,652.5 | 1,524.5 | 2.40× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| atleast 2d | 1,024 elements | 409.8 | 170.7 | 2.40× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 724.2 | 301.6 | 2.40× faster |
| integer operator.negative | 3 elements, int64 | 249.3 | 103.8 | 2.40× faster |
| integer operator.not equal | 1,024 elements, int64 | 487.9 | 203.1 | 2.40× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 416.8 | 173.4 | 2.40× faster |
| subtract | 3 elements | 246.4 | 102.5 | 2.40× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 637.1 | 264.8 | 2.41× faster |
| integer operator.absolute | 1,024 elements, int64 | 476.6 | 197.8 | 2.41× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 561.7 | 232.8 | 2.41× faster |
| Output reuse: not equal | 512 × 3, float64 | 574.3 | 238.0 | 2.41× faster |
| add | 3 elements | 256.3 | 106.2 | 2.41× faster |
| Output reuse: signbit | 512 × 3, float64 | 342.7 | 142.0 | 2.41× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,187.5 | 906.3 | 2.41× faster |
| Output reuse: add | 128 × 256, float64, column-major input and output | 9,003.3 | 3,729.9 | 2.41× faster |
| Truth queries: nonzero | 3 × 6 × 4, float64, reversed batches, stepped last axis | 1,003.0 | 415.5 | 2.41× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 550.0 | 227.7 | 2.42× faster |
| bincount | 3 elements | 257.3 | 106.5 | 2.42× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 1,200.0 | 2.42× faster |
| frombuffer | 1,024 elements | 237.8 | 98.3 | 2.42× faster |
| 2D repeat, axis 1 | 8 × 12, reversed bool, variable counts | 959.0 | 396.2 | 2.42× faster |
| Column-major output: divide | 128 × 256, float64, transposed | 8,918.4 | 3,684.1 | 2.42× faster |
| Strided predicates: contains | 4 × 32 × 32, float64, absent value, reversed batches, stepped last axis | 3,301.5 | 1,361.7 | 2.42× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 562.5 | 232.0 | 2.42× faster |
| frombuffer | 3 elements | 239.5 | 98.7 | 2.43× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 562.5 | 231.6 | 2.43× faster |
| integer pow | 3 elements, int64 | 239.5 | 98.6 | 2.43× faster |
| equal | 3 elements | 250.7 | 103.2 | 2.43× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,177.0 | 895.3 | 2.43× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 604.3 | 248.4 | 2.43× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 599.2 | 246.1 | 2.43× faster |
| Strided predicates: isnan | 256 × 128, float64, fully reversed | 5,182.7 | 2,128.0 | 2.44× faster |
| integer floor divide | 1,024 elements, int64 | 1,208.1 | 496.0 | 2.44× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 422.7 | 173.4 | 2.44× faster |
| Row scatter | 64 × 48 × 8, int64 to float64, reversed row indices | 6,178.0 | 2,534.2 | 2.44× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,145.3 | 879.7 | 2.44× faster |
| Output reuse: bitwise or | 128 × 256, int64, column-major input and output | 8,938.3 | 3,663.2 | 2.44× faster |
| ceil | 3 elements | 217.2 | 89.0 | 2.44× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 417.6 | 171.1 | 2.44× faster |
| fmax | 3 elements | 282.0 | 115.5 | 2.44× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 632.0 | 258.6 | 2.44× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 1,710.9 | 700.0 | 2.44× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 605.5 | 247.7 | 2.44× faster |
| divmod | 1,024 elements | 5,244.8 | 2,144.2 | 2.45× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,200.0 | 899.2 | 2.45× faster |
| arange | 3 elements | 282.5 | 115.4 | 2.45× faster |
| 2D vector absolute value | pre-existing rows | 228.4 | 93.3 | 2.45× faster |
| diag | 32 elements | 1,052.5 | 429.8 | 2.45× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,800.0 | 4,000.0 | 2.45× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 614.5 | 250.8 | 2.45× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,700.0 | 1,100.0 | 2.45× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,020.0 | 1,230.0 | 2.46× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 391.7 | 159.5 | 2.46× faster |
| greater | 3 elements | 248.8 | 101.3 | 2.46× faster |
| 2D vector unary plus | pre-existing rows | 246.1 | 100.2 | 2.46× faster |
| linalg.norm | 24 × 18, float64, ord='nuc' | 23,238.5 | 9,461.5 | 2.46× faster |
| fmin | 3 elements | 286.2 | 116.5 | 2.46× faster |
| sum | 4 × 4 × 8 × 8, bool, strided axes (0, 2) | 3,308.7 | 1,345.5 | 2.46× faster |
| Strided predicates: isinf | 128 × 256, float64, transposed, column-major output | 3,842.2 | 1,562.4 | 2.46× faster |
| Output reuse: nanmax along axis 0 | 512 × 64, float64, finite/NaN | 10,971.2 | 4,458.2 | 2.46× faster |
| Output reuse: nanmin along axis 0 | 512 × 64, float64, finite/NaN | 11,008.2 | 4,470.0 | 2.46× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 393.5 | 159.7 | 2.46× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 607.0 | 246.1 | 2.47× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,110.0 | 450.0 | 2.47× faster |
| operator.divmod | 1,024 elements | 1,963.8 | 796.1 | 2.47× faster |
| integer operator.invert | 3 elements, int64 | 244.0 | 98.9 | 2.47× faster |
| Output reuse: subtract | 128 × 256, float64, column-major input and output | 9,101.2 | 3,688.2 | 2.47× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 584.4 | 236.7 | 2.47× faster |
| searchsorted | 1,024 elements | 9,418.7 | 3,812.2 | 2.47× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 2,530.9 | 1,024.2 | 2.47× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 539.1 | 218.0 | 2.47× faster |
| Typed indices: take | 32 indices, int64 matrix, reversed 3D int64 indices | 880.0 | 355.8 | 2.47× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 605.5 | 244.5 | 2.48× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,900.0 | 4,400.0 | 2.48× faster |
| Column-major output: bitwise and | 128 × 256, int64, transposed | 9,014.9 | 3,637.6 | 2.48× faster |
| Array protocol: pickle | 3 int64 elements | 3,919.8 | 1,580.6 | 2.48× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,321.9 | 1,339.5 | 2.48× faster |
| sum | 4 × 32 × 8 × 8, int64, strided axes (0, 2) | 15,370.0 | 6,192.7 | 2.48× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 635.9 | 256.2 | 2.48× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 610.9 | 246.1 | 2.48× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 612.9 | 246.9 | 2.48× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 7,200.0 | 2,900.0 | 2.48× faster |
| floor divide | 3 elements | 263.0 | 105.9 | 2.48× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,220.7 | 893.7 | 2.48× faster |
| Output reuse: divide | 128 × 256, float64, column-major input and output | 9,081.9 | 3,654.8 | 2.48× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 603.9 | 243.0 | 2.49× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 639.1 | 257.0 | 2.49× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,700.0 | 3,900.0 | 2.49× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 571.5 | 229.7 | 2.49× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,950.0 | 4,400.0 | 2.49× faster |
| nanmax | 1,024 elements, finite/NaN | 1,852.2 | 744.2 | 2.49× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 900.8 | 361.7 | 2.49× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 608.2 | 244.1 | 2.49× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 613.3 | 246.1 | 2.49× faster |
| Output reuse: invert | 4 × 4 × 8, reversed bool input and stepped output | 497.3 | 199.5 | 2.49× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,250.0 | 500.0 | 2.50× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,750.0 | 1,100.0 | 2.50× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,500.0 | 1,400.0 | 2.50× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,500.0 | 3,800.0 | 2.50× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,500.0 | 3,800.0 | 2.50× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,000.0 | 400.0 | 2.50× faster |
| integer operator.positive | 3 elements, int64 | 236.8 | 94.7 | 2.50× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 633.2 | 253.1 | 2.50× faster |
| Output reuse: add | 128 × 256, int64, column-major input and output | 8,697.8 | 3,476.2 | 2.50× faster |
| true divide | 3 elements | 237.7 | 95.0 | 2.50× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, Boolean indices | 5,052.5 | 2,019.2 | 2.50× faster |
| integer divmod | 1,024 elements, int64 | 1,914.6 | 765.1 | 2.50× faster |
| integer equal | 3 elements, int64 | 245.5 | 98.1 | 2.50× faster |
| operator.floordiv | 1,024 elements | 1,239.6 | 494.9 | 2.50× faster |
| less | 3 elements | 247.6 | 98.8 | 2.51× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 636.3 | 253.9 | 2.51× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,550.0 | 4,200.0 | 2.51× faster |
| invert | 1,024 elements | 484.3 | 192.8 | 2.51× faster |
| Output reuse: invert | 4 × 512 × 8, reversed int64 input and stepped output | 13,843.7 | 5,509.8 | 2.51× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,800.0 | 3,900.0 | 2.51× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,525.0 | 1,003.9 | 2.52× faster |
| Output reuse: add | 32,768 elements, packed float64 | 8,803.7 | 3,497.6 | 2.52× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,523.8 | 1,002.3 | 2.52× faster |
| copy | 1,024 elements | 484.2 | 192.0 | 2.52× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,532.4 | 1,003.9 | 2.52× faster |
| Strided predicates: signbit | 128 × 256, float64, transposed, column-major output | 3,813.7 | 1,511.4 | 2.52× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 580.1 | 229.7 | 2.53× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 721.5 | 285.5 | 2.53× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,271.9 | 898.4 | 2.53× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,409.0 | 952.3 | 2.53× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 587.1 | 232.0 | 2.53× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 632.8 | 250.0 | 2.53× faster |
| unravel index | 1,024 elements | 1,940.5 | 766.0 | 2.53× faster |
| bitwise invert | 1,024 elements | 458.9 | 181.1 | 2.53× faster |
| vector norm: ord=3, axis=0 | 512 elements | 6,159.7 | 2,430.5 | 2.53× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,532.4 | 999.2 | 2.53× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 10,900.0 | 4,300.0 | 2.53× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 648.0 | 255.5 | 2.54× faster |
| bitwise not | 1,024 elements | 459.8 | 181.2 | 2.54× faster |
| round.decimals | 1,024 elements | 2,291.2 | 902.7 | 2.54× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,300.0 | 1,300.0 | 2.54× faster |
| around.decimals | 3 elements | 1,668.0 | 656.7 | 2.54× faster |
| around.decimals | 1,024 elements | 2,292.0 | 902.0 | 2.54× faster |
| Output reuse: vecdot | 512 × 3, float64 | 2,612.7 | 1,028.2 | 2.54× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,266.8 | 1,285.5 | 2.54× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,325.4 | 914.8 | 2.54× faster |
| integer less equal | 3 elements, int64 | 240.9 | 94.7 | 2.54× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,428.9 | 954.7 | 2.54× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 379.7 | 149.2 | 2.54× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,100.0 | 2.55× faster |
| Output reuse: minimum | 512 × 3, float64 | 792.0 | 311.0 | 2.55× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 642.6 | 252.3 | 2.55× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,070.0 | 420.0 | 2.55× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 611.7 | 239.8 | 2.55× faster |
| round.decimals | 3 elements | 1,701.5 | 666.2 | 2.55× faster |
| Column-major output: multiply | 128 × 256, float64, transposed | 9,057.7 | 3,545.0 | 2.56× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 10,749.5 | 4,200.0 | 2.56× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 544.5 | 212.5 | 2.56× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,250.0 | 4,000.0 | 2.56× faster |
| Output reuse: maximum | 512 × 3, float64 | 795.2 | 310.0 | 2.57× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 643.7 | 250.8 | 2.57× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,130.0 | 440.0 | 2.57× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 594.5 | 231.3 | 2.57× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,600.0 | 1,400.0 | 2.57× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 381.6 | 148.4 | 2.57× faster |
| integer add | 3 elements, int64 | 243.1 | 94.5 | 2.57× faster |
| Output reuse: greater | 128 × 256, float64, column-major input and output | 6,655.9 | 2,587.0 | 2.57× faster |
| Column-major output: subtract | 128 × 256, float64, transposed | 8,921.4 | 3,467.3 | 2.57× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,317.2 | 900.0 | 2.57× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,303.1 | 894.5 | 2.57× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 672.3 | 260.9 | 2.58× faster |
| Column-major output: add | 128 × 256, float64, transposed | 9,003.8 | 3,493.0 | 2.58× faster |
| integer not equal | 3 elements, int64 | 242.2 | 93.9 | 2.58× faster |
| bitwise xor | 3 elements | 240.7 | 93.2 | 2.58× faster |
| not equal | 3 elements | 247.8 | 95.9 | 2.58× faster |
| Output reuse: remainder | 8 × 3, float64 | 429.0 | 166.0 | 2.58× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 569.5 | 220.3 | 2.59× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,600.0 | 4,100.0 | 2.59× faster |
| integer less | 3 elements, int64 | 256.1 | 99.0 | 2.59× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,330.9 | 900.8 | 2.59× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 2,446.1 | 944.5 | 2.59× faster |
| bool | scalar 1,024 | 193.0 | 74.5 | 2.59× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 671.1 | 258.6 | 2.60× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 614.5 | 236.7 | 2.60× faster |
| integer greater | 3 elements, int64 | 243.6 | 93.8 | 2.60× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,330.9 | 896.9 | 2.60× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,300.0 | 500.0 | 2.60× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 644.9 | 248.0 | 2.60× faster |
| integer operator.positive | 1,024 elements, int64 | 497.9 | 191.4 | 2.60× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,200.0 | 4,300.0 | 2.60× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,900.0 | 3,800.0 | 2.61× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,243.4 | 860.9 | 2.61× faster |
| where(condition): 2d | 512 × 2 | 4,120.0 | 1,580.0 | 2.61× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,257.4 | 864.8 | 2.61× faster |
| Output reuse: absolute | 4 × 4 × 8, reversed int64 input and stepped output | 530.0 | 203.0 | 2.61× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,400.0 | 3,600.0 | 2.61× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 728.9 | 278.5 | 2.62× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 2,336.3 | 892.2 | 2.62× faster |
| Output reuse: divmod | 512 × 3, float64 | 7,854.0 | 2,998.8 | 2.62× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,432.8 | 928.5 | 2.62× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 13,055.0 | 4,980.0 | 2.62× faster |
| less equal | 3 elements | 253.8 | 96.8 | 2.62× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 13,035.0 | 4,970.0 | 2.62× faster |
| greater equal | 3 elements | 262.7 | 100.1 | 2.62× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 678.9 | 258.6 | 2.63× faster |
| divide | 3 elements | 248.7 | 94.7 | 2.63× faster |
| Output reuse: floor divide | 512 × 3, float64 | 7,128.2 | 2,713.7 | 2.63× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,300.0 | 4,300.0 | 2.63× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 735.5 | 279.7 | 2.63× faster |
| Column-major output: bitwise or | 128 × 256, int64, transposed | 8,999.8 | 3,420.9 | 2.63× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 649.6 | 246.9 | 2.63× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,605.0 | 610.0 | 2.63× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 645.7 | 245.3 | 2.63× faster |
| Output reuse: bitwise and | 128 × 256, int64, column-major input and output | 8,711.8 | 3,308.2 | 2.63× faster |
| Output reuse: logical not | 8 × 3, float64 | 212.0 | 80.5 | 2.63× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 13,935.0 | 5,290.0 | 2.63× faster |
| shape | 1,024 elements | 180.5 | 68.5 | 2.64× faster |
| Output reuse: greater equal | 128 × 256, float64, column-major input and output | 6,678.6 | 2,533.7 | 2.64× faster |
| Typed indices: take | 1,024 indices, transposed int64 matrix, wrap mode | 104,687.2 | 39,712.7 | 2.64× faster |
| shape | 3 elements | 182.5 | 69.2 | 2.64× faster |
| floor divide | 1,024 elements | 4,851.0 | 1,838.8 | 2.64× faster |
| bool | scalar 3 | 197.3 | 74.7 | 2.64× faster |
| integer operator.invert | 1,024 elements, int64 | 472.4 | 178.8 | 2.64× faster |
| Column-major output: less equal | 128 × 256, float64, transposed | 6,643.8 | 2,513.0 | 2.64× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,529.7 | 955.5 | 2.65× faster |
| remainder | 3 elements | 249.5 | 94.2 | 2.65× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,650.0 | 1,000.0 | 2.65× faster |
| bitwise or | 3 elements | 242.0 | 91.2 | 2.65× faster |
| Array method: min | 3 elements | 368.4 | 138.8 | 2.65× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 647.3 | 243.8 | 2.66× faster |
| Output reuse: square | 8 × 3, float64 | 206.7 | 77.8 | 2.66× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 723.2 | 272.2 | 2.66× faster |
| bitwise and | 3 elements | 242.6 | 91.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,400.0 | 900.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 300.0 | 2.67× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 562.5 | 210.9 | 2.67× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 653.9 | 244.9 | 2.67× faster |
| integer greater equal | 3 elements, int64 | 252.6 | 94.6 | 2.67× faster |
| sum | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 17,536.0 | 6,562.5 | 2.67× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 1,798.4 | 672.7 | 2.67× faster |
| Arguments: reshape copy | 8 × 3, float64 | 727.3 | 272.0 | 2.67× faster |
| ones | 1,024 elements | 805.4 | 300.5 | 2.68× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,423.8 | 903.9 | 2.68× faster |
| Output reuse: invert | 512 × 3, int64 | 527.0 | 196.5 | 2.68× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,000.0 | 4,100.0 | 2.68× faster |
| Column-major output: not equal | 128 × 256, float64, transposed | 6,428.8 | 2,395.8 | 2.68× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 639.5 | 238.3 | 2.68× faster |
| diag | 3 elements | 816.7 | 304.2 | 2.68× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 635.9 | 236.7 | 2.69× faster |
| Column-major output: equal | 128 × 256, float64, transposed | 6,443.2 | 2,397.3 | 2.69× faster |
| 2D vector component-wise multiplication | pre-existing rows | 264.2 | 98.3 | 2.69× faster |
| right shift | 3 elements | 242.1 | 90.0 | 2.69× faster |
| Array method: max | 3 elements | 357.8 | 132.9 | 2.69× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 7,000.0 | 2,600.0 | 2.69× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,500.0 | 1,300.0 | 2.69× faster |
| transpose | 1 × 3 | 322.5 | 119.7 | 2.69× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 646.1 | 239.8 | 2.69× faster |
| Output reuse: sqrt | 128 × 256, float64, column-major input and output | 11,138.6 | 4,133.9 | 2.69× faster |
| Output reuse: not equal | 128 × 256, float64, column-major input and output | 6,636.1 | 2,462.4 | 2.69× faster |
| full | 1,024 elements | 817.0 | 303.0 | 2.70× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,200.0 | 4,150.0 | 2.70× faster |
| 3D vector negation | pre-existing rows | 251.6 | 93.2 | 2.70× faster |
| Column-major output: greater | 128 × 256, float64, transposed | 6,743.7 | 2,497.8 | 2.70× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 10,800.0 | 4,000.0 | 2.70× faster |
| left shift | 3 elements | 254.1 | 94.1 | 2.70× faster |
| 3D vector addition | pre-existing rows | 266.0 | 98.5 | 2.70× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,310.0 | 855.2 | 2.70× faster |
| Arguments: unique equal nan | 512 elements | 7,105.0 | 2,630.0 | 2.70× faster |
| 2D vector negation | pre-existing rows | 251.2 | 92.8 | 2.71× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,329.7 | 860.5 | 2.71× faster |
| Output reuse: absolute | 4 × 512 × 8, reversed int64 input and stepped output | 14,901.0 | 5,502.7 | 2.71× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 682.8 | 251.6 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| nonzero | 3 elements | 414.0 | 152.5 | 2.71× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,700.0 | 4,300.0 | 2.72× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,700.0 | 4,300.0 | 2.72× faster |
| Output reuse: sqrt | 8 × 3, float64 | 201.5 | 74.0 | 2.72× faster |
| Array method: prod | 3 elements | 441.2 | 162.0 | 2.72× faster |
| mean | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 18,046.2 | 6,622.2 | 2.73× faster |
| vector norm: ord=0, axis=0 | 512 elements | 1,905.2 | 699.0 | 2.73× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 2,481.3 | 909.4 | 2.73× faster |
| transpose | 16 × 64 | 321.5 | 117.8 | 2.73× faster |
| integer subtract | 3 elements, int64 | 244.6 | 89.6 | 2.73× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 684.0 | 250.4 | 2.73× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,563.7 | 938.3 | 2.73× faster |
| Output reuse: sign | 8 × 3, float64 | 215.5 | 78.8 | 2.73× faster |
| integer multiply | 3 elements, int64 | 245.2 | 89.5 | 2.74× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,208.7 | 441.0 | 2.74× faster |
| Output reuse: less equal | 128 × 256, float64, column-major input and output | 6,642.5 | 2,422.6 | 2.74× faster |
| Arguments: bincount weights | 512 elements | 960.0 | 350.0 | 2.74× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,350.0 | 4,500.0 | 2.74× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,350.0 | 4,500.0 | 2.74× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,300.0 | 1,200.0 | 2.75× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,100.0 | 400.0 | 2.75× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 2,480.9 | 902.0 | 2.75× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,401.2 | 873.0 | 2.75× faster |
| reshape | 3 elements | 550.5 | 200.0 | 2.75× faster |
| Array method: all | 1,024 elements | 805.7 | 292.5 | 2.75× faster |
| Column-major output: greater equal | 128 × 256, float64, transposed | 6,670.5 | 2,418.2 | 2.76× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 646.9 | 234.4 | 2.76× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 929.7 | 336.7 | 2.76× faster |
| Strided predicates: isnan | 4 × 8 × 4, float64, reversed batches, stepped last axis | 484.8 | 175.5 | 2.76× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 739.5 | 266.7 | 2.77× faster |
| integer operator.greater | 3 elements, int64 | 266.2 | 96.0 | 2.77× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,392.6 | 861.7 | 2.78× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 687.9 | 247.7 | 2.78× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,500.0 | 900.0 | 2.78× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,500.0 | 900.0 | 2.78× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,500.0 | 900.0 | 2.78× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,500.0 | 900.0 | 2.78× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,500.0 | 900.0 | 2.78× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,000.0 | 1,800.0 | 2.78× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,458.2 | 884.8 | 2.78× faster |
| diagonal | 1 × 3 | 532.2 | 191.5 | 2.78× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 309.5 | 111.3 | 2.78× faster |
| eye | 2 × 2 | 798.5 | 287.0 | 2.78× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,516.0 | 904.3 | 2.78× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 648.0 | 232.8 | 2.78× faster |
| diagonal | 32 × 32 | 530.5 | 190.5 | 2.78× faster |
| mod | 3 elements | 261.9 | 94.0 | 2.79× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,688.2 | 1,322.8 | 2.79× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 660.2 | 236.7 | 2.79× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 651.6 | 233.6 | 2.79× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,000.0 | 4,300.0 | 2.79× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,000.0 | 4,300.0 | 2.79× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,000.0 | 4,300.0 | 2.79× faster |
| Column-major output: less | 128 × 256, float64, transposed | 6,660.2 | 2,386.5 | 2.79× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,451.2 | 877.7 | 2.79× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,000.0 | 2.80× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 744.0 | 265.2 | 2.81× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,050.0 | 1,800.0 | 2.81× faster |
| bincount | 64 × 64, flattened, stepped float64 weights | 8,295.5 | 2,951.3 | 2.81× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 683.6 | 243.0 | 2.81× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,210.0 | 430.0 | 2.81× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,405.9 | 854.7 | 2.81× faster |
| fmin.different | 3 elements | 258.7 | 91.8 | 2.82× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,400.0 | 4,400.0 | 2.82× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 383.4 | 136.0 | 2.82× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 757.0 | 268.5 | 2.82× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,800.0 | 1,700.0 | 2.82× faster |
| Output reuse: sum | 512 × 3, float64 | 4,987.5 | 1,765.0 | 2.83× faster |
| Strided predicates: isfinite | 256 × 128, float64, fully reversed | 5,183.0 | 1,832.9 | 2.83× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 437.5 | 154.7 | 2.83× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 763.3 | 269.9 | 2.83× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,672.7 | 943.8 | 2.83× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,400.0 | 1,200.0 | 2.83× faster |
| vstack | 1,024 elements | 1,749.7 | 617.0 | 2.84× faster |
| outer | 1,024 elements | 6,463.0 | 2,278.3 | 2.84× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,200.0 | 4,300.0 | 2.84× faster |
| 2D vector subtraction | pre-existing rows | 266.7 | 93.8 | 2.84× faster |
| full like | 1,024 elements | 933.7 | 328.3 | 2.84× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,468.0 | 867.6 | 2.84× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,684.4 | 942.2 | 2.85× faster |
| Output reuse: negative | 8 × 3, float64 | 220.3 | 77.3 | 2.85× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,000.0 | 4,200.0 | 2.86× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 663.3 | 232.0 | 2.86× faster |
| variable-count repeat | 512 elements, int64, reversed | 10,600.0 | 3,700.0 | 2.86× faster |
| Strided predicates: isinf | 256 × 128, float64, fully reversed | 5,300.2 | 1,849.7 | 2.87× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,290.0 | 450.0 | 2.87× faster |
| eye | 32 × 32 | 1,098.0 | 382.8 | 2.87× faster |
| 2D vector addition | pre-existing rows | 265.2 | 92.4 | 2.87× faster |
| Typed indices: take | 1,024 indices, int64 matrix, reversed 3D int64 indices | 2,305.0 | 803.0 | 2.87× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,561.3 | 892.2 | 2.87× faster |
| Output reuse: isfinite | 8 × 3, float64 | 209.0 | 72.7 | 2.87× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,500.0 | 4,000.0 | 2.88× faster |
| arange | 1,024 elements | 620.1 | 215.6 | 2.88× faster |
| Output reuse: floor | 8 × 3, float64 | 219.2 | 76.2 | 2.88× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,715.6 | 943.7 | 2.88× faster |
| integer operator.not equal | 3 elements, int64 | 266.9 | 92.6 | 2.88× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,900.0 | 1,700.0 | 2.88× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,472.7 | 857.0 | 2.89× faster |
| Typed indices: unravel index | 32 indices, strided int64 matrix, C order | 937.0 | 324.7 | 2.89× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 900.0 | 2.89× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 899.9 | 2.89× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 16,500.0 | 5,700.0 | 2.89× faster |
| Output reuse: isnan | 8 × 3, float64 | 210.0 | 72.5 | 2.90× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 1,000.0 | 2.90× faster |
| 3D vector component-wise division | pre-existing rows | 259.9 | 89.6 | 2.90× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 11,900.0 | 4,100.0 | 2.90× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 11,900.0 | 4,100.0 | 2.90× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,900.0 | 4,100.0 | 2.90× faster |
| count nonzero | 3 elements | 225.0 | 77.5 | 2.90× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 2,479.3 | 853.5 | 2.90× faster |
| Output reuse: invert | 8 × 3, int64 | 216.5 | 74.5 | 2.91× faster |
| 3D vector subtraction | pre-existing rows | 277.6 | 95.5 | 2.91× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 1,778.9 | 611.7 | 2.91× faster |
| Output reuse: isinf | 8 × 3, float64 | 209.5 | 72.0 | 2.91× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 16,299.9 | 5,600.0 | 2.91× faster |
| Output reuse: signbit | 8 × 3, float64 | 202.5 | 69.5 | 2.91× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,500.0 | 1,200.0 | 2.92× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,225.0 | 420.0 | 2.92× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,756.2 | 943.0 | 2.92× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,000.0 | 4,100.0 | 2.93× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,000.0 | 4,100.0 | 2.93× faster |
| Arguments: interp period | 512 elements | 10,100.0 | 3,450.0 | 2.93× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,230.0 | 420.0 | 2.93× faster |
| integer operator.multiply | 3 elements, int64 | 265.8 | 90.7 | 2.93× faster |
| Output reuse: abs | 8 × 3, float64 | 219.2 | 74.7 | 2.93× faster |
| Output reuse: copysign | 512 × 3, float64 | 983.2 | 335.0 | 2.93× faster |
| flip | 3 elements | 348.2 | 118.5 | 2.94× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,218.0 | 754.7 | 2.94× faster |
| Array method: any | 3 elements | 761.0 | 258.7 | 2.94× faster |
| interp.periodic | 1,024 elements | 26,098.7 | 8,871.2 | 2.94× faster |
| Output reuse: rint | 8 × 3, float64 | 200.8 | 68.0 | 2.95× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 3,891.5 | 1,317.8 | 2.95× faster |
| Arguments: take clip | 512 × 3, float64 | 1,890.0 | 640.0 | 2.95× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 1,859.8 | 628.9 | 2.96× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,550.0 | 1,200.0 | 2.96× faster |
| 3D vector component-wise multiplication | pre-existing rows | 279.3 | 94.4 | 2.96× faster |
| integer operator.greater equal | 3 elements, int64 | 267.7 | 90.4 | 2.96× faster |
| Slice assignment | 64 × 48 × 8, int64 to float64, reversed middle axis | 12,416.3 | 4,187.6 | 2.97× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,285.5 | 770.7 | 2.97× faster |
| Strided predicates: signbit | 256 × 128, float64, fully reversed | 5,049.3 | 1,700.9 | 2.97× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,700.0 | 3,600.0 | 2.97× faster |
| integer operator.equal | 3 elements, int64 | 271.4 | 91.1 | 2.98× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,345.3 | 451.3 | 2.98× faster |
| Output reuse: ceil | 8 × 3, float64 | 207.2 | 69.5 | 2.98× faster |
| Output reuse: logical xor | 128 × 256, float64, column-major input and output | 19,929.0 | 6,678.8 | 2.98× faster |
| Column-major output: logical xor | 128 × 256, float64, transposed | 19,205.6 | 6,431.2 | 2.99× faster |
| Column-major output: sqrt | 128 × 256, float64, transposed | 11,306.7 | 3,785.9 | 2.99× faster |
| Arguments: fromiter count | 512 Python integers | 6,970.0 | 2,330.0 | 2.99× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 1,782.4 | 595.3 | 2.99× faster |
| normalize | 1,024 elements | 1,918.5 | 640.0 | 3.00× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,800.0 | 3,600.0 | 3.00× faster |
| variable-count repeat | 512 elements, float64, reversed | 11,100.0 | 3,700.0 | 3.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,400.0 | 800.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,400.0 | 800.0 | 3.00× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 7,200.0 | 2,400.0 | 3.00× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,900.0 | 2,300.0 | 3.00× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,900.0 | 2,300.0 | 3.00× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,400.0 | 800.0 | 3.00× faster |
| in-place floor divide | 1,024 elements | 1,800.0 | 600.0 | 3.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 864.5 | 288.0 | 3.00× faster |
| Output reuse: nanmax across strided rows | 512 × 64, float64, step -1 | 15,292.7 | 5,091.5 | 3.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 630.5 | 209.8 | 3.01× faster |
| Output reuse: nanmin across strided rows | 512 × 64, float64, step -1 | 14,640.0 | 4,859.0 | 3.01× faster |
| Output reuse: trunc | 8 × 3, float64 | 207.0 | 68.7 | 3.01× faster |
| fliplr | 3 elements | 281.8 | 93.5 | 3.01× faster |
| copy | 3 elements | 311.7 | 103.3 | 3.02× faster |
| integer operator.power | 1,024 elements, int64 | 1,536.8 | 508.8 | 3.02× faster |
| sort | 3 elements, non-monotonic | 623.8 | 206.5 | 3.02× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,350.0 | 2,100.0 | 3.02× faster |
| Truth queries: count nonzero | 8 × 32 × 32, float64, stepped last axis, axis 0 | 8,096.3 | 2,676.8 | 3.02× faster |
| integer operator.bitwise and | 3 elements, int64 | 266.9 | 88.2 | 3.03× faster |
| squeeze | 1 × 3 | 252.8 | 83.5 | 3.03× faster |
| fliplr | 1,024 elements | 281.7 | 93.0 | 3.03× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,940.0 | 640.0 | 3.03× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 13,200.0 | 4,350.0 | 3.03× faster |
| Strided predicates: isnan | 8 × 16, float64, fully reversed | 396.2 | 130.5 | 3.04× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 3,950.0 | 1,300.0 | 3.04× faster |
| flip | 1,024 elements | 357.5 | 117.5 | 3.04× faster |
| Strided predicates: signbit | 8 × 16, float64, fully reversed | 399.5 | 131.2 | 3.04× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,700.0 | 2,200.0 | 3.05× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 1,875.0 | 615.6 | 3.05× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,400.0 | 2,100.0 | 3.05× faster |
| interp | 16 × 16, strided float64 queries, 2 samples | 1,531.0 | 502.3 | 3.05× faster |
| integer operator.less | 3 elements, int64 | 281.6 | 92.3 | 3.05× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,328.0 | 435.0 | 3.05× faster |
| int64 | scalar 3 | 225.0 | 73.7 | 3.05× faster |
| intp | scalar 1,024 | 225.0 | 73.7 | 3.05× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,322.7 | 433.0 | 3.05× faster |
| operator.right shift | 3 elements | 265.7 | 86.7 | 3.06× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,300.0 | 2,050.0 | 3.07× faster |
| matmul | 3 elements | 453.9 | 147.6 | 3.08× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,000.0 | 1,300.0 | 3.08× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 650.0 | 3.08× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 650.0 | 3.08× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 650.0 | 3.08× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 2,675.8 | 869.5 | 3.08× faster |
| intp | scalar 3 | 226.2 | 73.5 | 3.08× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 677.0 | 219.9 | 3.08× faster |
| int64 | scalar 1,024 | 228.0 | 74.0 | 3.08× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,850.0 | 600.0 | 3.08× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,700.0 | 1,200.0 | 3.08× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,850.0 | 600.0 | 3.08× faster |
| frombuffer.offset | 1,024 elements | 447.5 | 145.0 | 3.09× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,054.0 | 665.5 | 3.09× faster |
| Strided predicates: isinf | 8 × 16, float64, fully reversed | 412.3 | 133.5 | 3.09× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,800.0 | 2,200.0 | 3.09× faster |
| Output reuse: positive | 8 × 3, float64 | 211.8 | 68.5 | 3.09× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,500.0 | 2,100.0 | 3.10× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,200.0 | 4,900.0 | 3.10× faster |
| operator.xor | 3 elements | 267.0 | 86.0 | 3.10× faster |
| frombuffer.offset | 3 elements | 454.0 | 146.0 | 3.11× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 899.9 | 3.11× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 683.6 | 219.5 | 3.11× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 1,934.8 | 621.1 | 3.12× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 703.9 | 225.8 | 3.12× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,808.6 | 900.8 | 3.12× faster |
| integer operator.less equal | 3 elements, int64 | 281.4 | 90.0 | 3.13× faster |
| Array protocol: iter | 3 int64 elements | 454.7 | 145.4 | 3.13× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,200.0 | 2,300.0 | 3.13× faster |
| logical xor | 1,024 elements | 861.7 | 275.1 | 3.13× faster |
| integer operator.add | 3 elements, int64 | 268.4 | 85.5 | 3.14× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 2,662.1 | 844.5 | 3.15× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,450.0 | 4,900.0 | 3.15× faster |
| sum | 4 × 4 × 8 × 8, int64, strided axes (0, 2) | 3,275.5 | 1,038.7 | 3.15× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,050.0 | 650.0 | 3.15× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 980.0 | 310.0 | 3.16× faster |
| random.randint | 1,024 elements | 8,891.5 | 2,810.2 | 3.16× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,800.0 | 1,200.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,850.0 | 900.0 | 3.17× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 14,900.0 | 4,700.0 | 3.17× faster |
| broadcast arrays | 3 elements | 986.0 | 311.0 | 3.17× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,500.0 | 2,050.0 | 3.17× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 678.9 | 214.1 | 3.17× faster |
| integer operator.subtract | 3 elements, int64 | 268.3 | 84.6 | 3.17× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,300.0 | 2,300.0 | 3.17× faster |
| Strided predicates: isfinite | 8 × 16, float64, fully reversed | 400.2 | 126.0 | 3.18× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 850.0 | 3.18× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 850.0 | 3.18× faster |
| array equiv | 1,024 elements | 1,331.5 | 418.7 | 3.18× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,000.0 | 2,200.0 | 3.18× faster |
| trace | 32 × 32 | 763.0 | 239.7 | 3.18× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,050.0 | 1,900.0 | 3.18× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,933.2 | 920.7 | 3.19× faster |
| operator.left shift | 3 elements | 279.8 | 87.8 | 3.19× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,300.0 | 4,800.0 | 3.19× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,794.5 | 876.2 | 3.19× faster |
| integer operator.bitwise or | 3 elements, int64 | 278.8 | 87.4 | 3.19× faster |
| Output reuse: fmin | 8 × 3, float64 | 345.5 | 108.2 | 3.19× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,078.5 | 963.3 | 3.20× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,400.0 | 2,000.0 | 3.20× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,400.0 | 2,000.0 | 3.20× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,400.0 | 2,000.0 | 3.20× faster |
| Truth queries: any | 8 × 32 × 32, float64, stepped last axis, all zeros | 4,930.5 | 1,539.0 | 3.20× faster |
| Array protocol: repr | 1,024 int64 elements | 17,626.5 | 5,499.7 | 3.20× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,134.0 | 664.8 | 3.21× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,100.0 | 1,900.0 | 3.21× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,100.0 | 1,900.0 | 3.21× faster |
| count nonzero | 1,024 elements | 510.0 | 158.5 | 3.22× faster |
| Output reuse: hypot | 8 × 3, float64 | 435.5 | 135.3 | 3.22× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 533.2 | 165.6 | 3.22× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,016.4 | 625.8 | 3.22× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 900.0 | 3.22× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 900.0 | 3.22× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 900.0 | 3.22× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,200.0 | 1,300.0 | 3.23× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,850.0 | 4,900.0 | 3.23× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,150.0 | 1,900.0 | 3.24× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,114.8 | 653.1 | 3.24× faster |
| Output reuse: sqrt | 4 × 512 × 8, stepped int64 input and float64 output | 11,308.4 | 3,490.5 | 3.24× faster |
| Output reuse: nanmax along axis 0 | 8 × 33, float64, finite/NaN | 1,789.0 | 551.7 | 3.24× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,650.0 | 2,050.0 | 3.24× faster |
| broadcast arrays | 1,024 elements | 982.5 | 302.7 | 3.25× faster |
| array equal | 1,024 elements | 1,126.7 | 346.8 | 3.25× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 800.0 | 3.25× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,500.0 | 2,000.0 | 3.25× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,250.0 | 999.9 | 3.25× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,180.0 | 670.0 | 3.25× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,505.3 | 462.5 | 3.25× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,300.0 | 4,700.0 | 3.26× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,977.3 | 914.1 | 3.26× faster |
| Output reuse: fmax | 8 × 3, float64 | 358.5 | 110.0 | 3.26× faster |
| Output reuse: fabs | 8 × 3, float64 | 225.2 | 69.0 | 3.26× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,363.7 | 723.8 | 3.27× faster |
| ix  | 1,024 elements | 1,656.1 | 507.0 | 3.27× faster |
| integer power | 1,024 elements, int64 | 1,503.5 | 459.5 | 3.27× faster |
| Arguments: take clip | 8 × 3, float64 | 746.7 | 228.2 | 3.27× faster |
| fromiter | 1,024 elements | 14,398.7 | 4,400.0 | 3.27× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,600.0 | 1,100.0 | 3.27× faster |
| logical not | 1,024 elements | 681.6 | 208.1 | 3.28× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,083.2 | 941.0 | 3.28× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 702.0 | 214.1 | 3.28× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,105.1 | 946.1 | 3.28× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 702.7 | 214.1 | 3.28× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,900.0 | 2,100.0 | 3.29× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,900.0 | 2,100.0 | 3.29× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,834.8 | 862.5 | 3.29× faster |
| linspace: dtype=float64 | 512 samples | 3,290.0 | 1,000.0 | 3.29× faster |
| random.rand | 3 elements | 451.0 | 137.0 | 3.29× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,087.1 | 633.6 | 3.29× faster |
| divmod | 3 elements | 553.4 | 168.0 | 3.29× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 850.0 | 3.29× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,102.7 | 941.4 | 3.30× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,131.2 | 343.0 | 3.30× faster |
| integer pow | 1,024 elements, int64 | 1,506.1 | 456.6 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 14,850.0 | 4,500.0 | 3.30× faster |
| ix  | 3 elements | 1,666.0 | 504.6 | 3.30× faster |
| Array method: sum | 1,024 elements | 536.9 | 162.4 | 3.31× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,300.0 | 1,300.0 | 3.31× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,250.0 | 680.0 | 3.31× faster |
| Order queries: argmax | 256 × 128 float64, axis 1 | 12,296.2 | 3,716.0 | 3.31× faster |
| random.rand | 1,024 elements | 3,743.0 | 1,129.3 | 3.31× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,800.0 | 2,050.0 | 3.32× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,300.0 | 2,200.0 | 3.32× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,300.0 | 2,200.0 | 3.32× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,266.5 | 381.0 | 3.32× faster |
| integer mod | 1,024 elements, int64 | 1,650.9 | 496.5 | 3.33× faster |
| sum | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 3,534.0 | 1,062.7 | 3.33× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,018.8 | 606.6 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,000.0 | 2,100.0 | 3.33× faster |
| vecdot | 3 elements | 437.5 | 131.0 | 3.34× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,020.7 | 902.3 | 3.35× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,350.0 | 1,000.0 | 3.35× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,274.6 | 977.3 | 3.35× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,280.0 | 680.0 | 3.35× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 547.7 | 163.3 | 3.35× faster |
| Strided predicates: signbit | 4 × 8 × 4, int64, reversed batches, stepped last axis | 569.2 | 169.5 | 3.36× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,200.0 | 1,250.0 | 3.36× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,400.0 | 1,900.0 | 3.37× faster |
| Output reuse: add | 8 × 3, float64 | 345.5 | 102.5 | 3.37× faster |
| trace | 1 × 3 | 767.0 | 227.5 | 3.37× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,025.4 | 896.9 | 3.37× faster |
| argsort | 16 × 64, int64, wide range, strided axis 0 | 4,762.0 | 1,411.7 | 3.37× faster |
| positive | 1,024 elements | 618.1 | 183.1 | 3.38× faster |
| Output reuse: copysign | 8 × 3, float64 | 339.7 | 100.5 | 3.38× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 2,850.8 | 842.2 | 3.38× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 534.4 | 157.8 | 3.39× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,700.0 | 500.0 | 3.40× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,700.0 | 500.0 | 3.40× faster |
| Output reuse: nanmax across rows | 512 × 64, float64 | 11,362.7 | 3,341.5 | 3.40× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 1,713.3 | 503.1 | 3.41× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,071.9 | 900.0 | 3.41× faster |
| Arguments: index tuple | 8 × 3, float64 | 988.7 | 289.5 | 3.42× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,050.0 | 600.0 | 3.42× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,050.0 | 600.0 | 3.42× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,050.0 | 600.0 | 3.42× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,050.0 | 600.0 | 3.42× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,050.0 | 600.0 | 3.42× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,050.0 | 600.0 | 3.42× faster |
| random.uniform | 1,024 elements | 4,795.0 | 1,402.8 | 3.42× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 509.1 | 148.5 | 3.43× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,940.6 | 857.0 | 3.43× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,679.5 | 488.8 | 3.44× faster |
| Output reuse: nanmin across rows | 512 × 64, float64 | 11,482.7 | 3,339.7 | 3.44× faster |
| remainder | 1,024 elements | 4,882.8 | 1,419.0 | 3.44× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 608.2 | 176.6 | 3.44× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 900.0 | 3.44× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,100.0 | 900.0 | 3.44× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,459.2 | 423.5 | 3.45× faster |
| diff | 1,024 elements | 1,739.2 | 504.3 | 3.45× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 514.2 | 149.0 | 3.45× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,534.0 | 733.6 | 3.45× faster |
| 2D vector addition | indexed row, tuple as left operand | 516.1 | 149.4 | 3.45× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 550.0 | 3.45× faster |
| 2D vector addition | indexed row, tuple as right operand | 507.4 | 146.8 | 3.46× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 511.6 | 148.0 | 3.46× faster |
| Overlapping slice assignment | 128 × 31, stepped int64 | 3,144.5 | 909.0 | 3.46× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 531.3 | 153.5 | 3.46× faster |
| inner | 4,096 values per vector, 8 × 8 Boolean inner products | 858.2 | 247.7 | 3.46× faster |
| integer remainder | 1,024 elements, int64 | 1,728.2 | 498.8 | 3.46× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,685.0 | 1,640.0 | 3.47× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 578.9 | 166.8 | 3.47× faster |
| vstack | 3 elements | 1,352.2 | 389.5 | 3.47× faster |
| cumprod | 1,024 elements | 4,601.9 | 1,325.3 | 3.47× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 509.7 | 146.3 | 3.48× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 571.9 | 164.1 | 3.49× faster |
| Arguments: take wrap | 8 × 3, float64 | 758.7 | 217.7 | 3.49× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 495.2 | 142.0 | 3.49× faster |
| isclose | 128 × 128, strided float64, broadcast column | 49,967.5 | 14,280.5 | 3.50× faster |
| Order queries: searchsorted | 64 float64 values, 4 × 4 queries, strided | 942.5 | 269.3 | 3.50× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 800.0 | 3.50× faster |
| Array method: prod | 1,024 elements | 1,690.7 | 482.8 | 3.50× faster |
| Output reuse: remainder | 512 × 3, float64 | 7,103.5 | 2,026.3 | 3.51× faster |
| identity | 32 × 32 | 1,474.5 | 420.2 | 3.51× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 606.3 | 172.7 | 3.51× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,800.0 | 4,500.0 | 3.51× faster |
| flatnonzero | 3 elements | 759.0 | 216.0 | 3.51× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,095.7 | 595.3 | 3.52× faster |
| Arguments: full like shape | 8 × 3, float64 | 798.7 | 226.5 | 3.53× faster |
| mod | 1,024 elements | 4,889.0 | 1,385.5 | 3.53× faster |
| Output reuse: logical not | 512 × 3, float64 | 862.8 | 244.0 | 3.54× faster |
| Output reuse: mean | 512 × 3, float64 | 5,936.5 | 1,678.7 | 3.54× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 2,980.1 | 842.2 | 3.54× faster |
| Output reuse: divide | 8 × 3, float64 | 339.7 | 96.0 | 3.54× faster |
| clip | 16 × 16, int64, broadcast array bounds | 2,084.3 | 589.0 | 3.54× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,360.2 | 666.4 | 3.54× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 611.7 | 172.7 | 3.54× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 612.1 | 172.7 | 3.54× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,900.0 | 1,100.0 | 3.55× faster |
| Output reuse: multiply | 8 × 3, float64 | 342.5 | 96.5 | 3.55× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,550.0 | 1,000.0 | 3.55× faster |
| Output reuse: subtract | 8 × 3, float64 | 343.0 | 96.5 | 3.55× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| Arguments: clip bounds | 512 × 3, float64 | 1,850.0 | 520.0 | 3.56× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 2,030.0 | 570.0 | 3.56× faster |
| argsort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 4,769.7 | 1,338.5 | 3.56× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 946.5 | 265.5 | 3.56× faster |
| diff | 3 elements | 1,479.5 | 414.7 | 3.57× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 521.7 | 145.9 | 3.58× faster |
| 2D repeat, axis 0 | 8 × 12, count 2 | 693.5 | 193.7 | 3.58× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,970.0 | 550.0 | 3.58× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,150.0 | 600.0 | 3.58× faster |
| argmax | 1,024 elements | 1,050.7 | 293.2 | 3.58× faster |
| 2D vector subtraction | existing row, tuple as left operand | 425.5 | 118.7 | 3.58× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 566.0 | 157.8 | 3.59× faster |
| Output reuse: invert | 4 × 512 × 8, reversed bool input and stepped output | 10,887.7 | 3,034.8 | 3.59× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,100.0 | 1,700.0 | 3.59× faster |
| inner | 64 values per vector, 8 × 8 Boolean inner products | 844.8 | 235.3 | 3.59× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,975.0 | 550.0 | 3.59× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 527.1 | 146.7 | 3.59× faster |
| array equiv | 3 elements | 1,077.5 | 299.5 | 3.60× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 500.0 | 3.60× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,800.0 | 500.0 | 3.60× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 794.0 | 220.5 | 3.60× faster |
| bincount | 16 × 16, flattened, stepped float64 weights | 985.5 | 273.5 | 3.60× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 617.2 | 171.1 | 3.61× faster |
| integer true divide | 3 elements, int64 | 518.4 | 143.6 | 3.61× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,250.0 | 900.0 | 3.61× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,700.0 | 1,300.0 | 3.62× faster |
| ravel multi index | 3 elements | 671.7 | 185.7 | 3.62× faster |
| integer divide | 3 elements, int64 | 540.9 | 149.5 | 3.62× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 616.4 | 170.3 | 3.62× faster |
| stack | 1,024 elements | 1,894.7 | 523.2 | 3.62× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 533.0 | 147.0 | 3.63× faster |
| Arguments: index range | 512 × 3, float64 | 17,980.0 | 4,950.0 | 3.63× faster |
| Arguments: searchsorted right | 512 elements | 800.0 | 220.0 | 3.64× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 616.8 | 169.5 | 3.64× faster |
| 2D vector addition | existing row, tuple as left operand | 428.0 | 117.6 | 3.64× faster |
| Output reuse: left shift | 512 × 3, int64 | 744.7 | 204.5 | 3.64× faster |
| Output reuse: right shift | 512 × 3, int64 | 747.3 | 205.0 | 3.65× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,650.0 | 1,000.0 | 3.65× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 546.1 | 149.5 | 3.65× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, row-major output | 479.0 | 131.0 | 3.66× faster |
| take | 1,024 elements | 1,482.2 | 405.0 | 3.66× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,135.0 | 310.0 | 3.66× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 718.8 | 196.1 | 3.67× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,200.0 | 600.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 900.0 | 3.67× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,300.0 | 900.0 | 3.67× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,200.0 | 600.0 | 3.67× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,200.0 | 600.0 | 3.67× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,200.0 | 600.0 | 3.67× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 600.0 | 3.67× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,200.0 | 600.0 | 3.67× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,200.0 | 600.0 | 3.67× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,474.2 | 946.1 | 3.67× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 1,690.2 | 460.2 | 3.67× faster |
| inner | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 23,449.0 | 6,383.0 | 3.67× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 2,562.1 | 697.3 | 3.67× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 720.7 | 196.1 | 3.68× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,950.0 | 800.0 | 3.69× faster |
| Array method: any | 1,024 elements | 925.0 | 250.8 | 3.69× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,460.9 | 666.4 | 3.69× faster |
| dot | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 26,882.0 | 7,274.7 | 3.70× faster |
| ones like | 1,024 elements | 1,105.7 | 299.0 | 3.70× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,700.0 | 1,000.0 | 3.70× faster |
| Output reuse: positive | 512 × 3, float64 | 744.5 | 201.2 | 3.70× faster |
| Arguments: ones like shape | 8 × 3, float64 | 824.5 | 222.5 | 3.71× faster |
| squared length | 16,384 values, packed bool | 809.8 | 218.0 | 3.71× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 548.8 | 147.7 | 3.72× faster |
| squared distance | 1,024 elements | 1,318.7 | 354.9 | 3.72× faster |
| 3D vector addition | indexed row, tuple as left operand | 554.7 | 149.2 | 3.72× faster |
| array equal | 3 elements | 888.3 | 238.7 | 3.72× faster |
| squared length | 128 values, packed bool | 199.2 | 53.5 | 3.72× faster |
| count nonzero | 16,384 values, packed bool | 807.8 | 216.8 | 3.73× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 2,591.4 | 695.3 | 3.73× faster |
| linspace: retstep=True | 512 samples | 3,060.0 | 820.0 | 3.73× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 619.1 | 165.6 | 3.74× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 637.5 | 170.3 | 3.74× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,000.0 | 800.0 | 3.75× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,000.0 | 800.0 | 3.75× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,250.0 | 600.0 | 3.75× faster |
| where | 1,024 elements | 1,079.7 | 287.7 | 3.75× faster |
| identity | 2 × 2 | 1,178.7 | 314.0 | 3.75× faster |
| 2D vector subtraction | existing row, tuple as right operand | 435.5 | 115.9 | 3.76× faster |
| linspace: dtype=int64 | 512 samples | 3,990.0 | 1,060.0 | 3.76× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 685.9 | 182.0 | 3.77× faster |
| integer operator.matmul | 3 elements, int64 | 470.9 | 124.8 | 3.77× faster |
| 3D vector addition | indexed row, tuple as right operand | 551.5 | 146.1 | 3.77× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,400.0 | 900.0 | 3.78× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,400.0 | 900.0 | 3.78× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,400.0 | 900.0 | 3.78× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,400.0 | 900.0 | 3.78× faster |
| inner | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 183,434.9 | 48,497.5 | 3.78× faster |
| Output reuse: hypot | 512 × 3, float64 | 5,240.7 | 1,384.8 | 3.78× faster |
| ravel multi index | 64 × 64, broadcast, per-axis modes | 23,535.0 | 6,212.7 | 3.79× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,600.0 | 950.0 | 3.79× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 689.8 | 182.0 | 3.79× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,350.0 | 620.0 | 3.79× faster |
| Array method: sum | 3 elements | 359.0 | 94.7 | 3.79× faster |
| linspace: dtype=bool | 512 samples | 3,830.0 | 1,010.0 | 3.79× faster |
| dot | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 178,377.9 | 47,035.0 | 3.79× faster |
| allclose | 128 × 128, strided float64, broadcast column | 55,327.7 | 14,576.7 | 3.80× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,514.8 | 662.5 | 3.80× faster |
| Output reuse: nanmax | 512 × 3, float64 | 9,042.7 | 2,381.3 | 3.80× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,850.0 | 750.0 | 3.80× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| Output reuse: minimum | 8 × 3, float64 | 366.8 | 96.5 | 3.80× faster |
| dot | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 22,273.5 | 5,855.5 | 3.80× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 439.1 | 115.4 | 3.81× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 542.4 | 142.4 | 3.81× faster |
| rollaxis | 1 × 3 | 511.0 | 134.0 | 3.81× faster |
| rollaxis | 16 × 64 | 508.5 | 133.2 | 3.82× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,100.0 | 550.0 | 3.82× faster |
| linalg.norm | 1,024 elements | 1,257.7 | 329.3 | 3.82× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,191.8 | 834.8 | 3.82× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, stepped int64 indices | 5,439.2 | 1,419.0 | 3.83× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,600.0 | 1,200.0 | 3.83× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 600.0 | 3.83× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,450.0 | 900.0 | 3.83× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 600.0 | 3.83× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,207.0 | 835.2 | 3.84× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 744.5 | 193.8 | 3.84× faster |
| Output reuse: maximum | 8 × 3, float64 | 365.8 | 95.2 | 3.84× faster |
| 3D vector subtraction | existing row, tuple as left operand | 442.1 | 115.0 | 3.84× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,270.0 | 590.0 | 3.85× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,026.9 | 526.6 | 3.85× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,400.0 | 1,400.0 | 3.86× faster |
| Output reuse: logical not | 128 × 256, float64, column-major input and output | 13,801.0 | 3,575.9 | 3.86× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 736.3 | 190.6 | 3.86× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 773.0 | 200.0 | 3.86× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 749.2 | 193.8 | 3.87× faster |
| Column-major output: logical not | 128 × 256, float64, transposed | 13,796.7 | 3,568.6 | 3.87× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 750.0 | 3.87× faster |
| Output reuse: nanmin along axis 0 | 8 × 33, float64, finite/NaN | 1,676.5 | 433.2 | 3.87× faster |
| squared length | 128 values, stepped bool | 226.5 | 58.5 | 3.87× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,500.0 | 900.0 | 3.89× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,500.0 | 900.0 | 3.89× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 429.9 | 110.3 | 3.90× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 432.4 | 110.9 | 3.90× faster |
| 2D repeat, axis 1 | 48 × 64, count 2 | 4,993.0 | 1,277.5 | 3.91× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,700.0 | 1,200.0 | 3.92× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,053.5 | 524.2 | 3.92× faster |
| where | 3 elements | 520.8 | 132.7 | 3.92× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,695.0 | 940.0 | 3.93× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 784.8 | 199.2 | 3.94× faster |
| 2D vector addition | existing row, tuple as right operand | 434.5 | 110.0 | 3.95× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 734.4 | 184.4 | 3.98× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 445.3 | 111.7 | 3.99× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 462.5 | 116.0 | 3.99× faster |
| Order queries: argmax | 8 × 16 float64, axis 1 | 897.0 | 224.8 | 3.99× faster |
| linalg.norm | 8 × 6, float64, ord='nuc' | 11,382.2 | 2,849.2 | 3.99× faster |
| degrees | 1,024 elements | 1,205.3 | 301.4 | 4.00× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,400.0 | 600.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,400.0 | 600.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,400.0 | 600.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,600.0 | 900.0 | 4.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| Order queries: searchsorted | 4,096 int64 values, 32 × 32 queries, strided | 11,422.7 | 2,853.5 | 4.00× faster |
| Strided predicates: isfinite | 4 × 8 × 4, int64, reversed batches, stepped last axis | 470.5 | 117.5 | 4.00× faster |
| count nonzero | 128 values, packed bool | 197.3 | 49.2 | 4.01× faster |
| 3D vector addition | existing row, tuple as right operand | 444.0 | 110.4 | 4.02× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,660.0 | 910.0 | 4.02× faster |
| Truth queries: count nonzero | 512 × 64, float64, packed, axis 0 | 17,033.5 | 4,233.7 | 4.02× faster |
| integer operator.true divide | 3 elements, int64 | 546.2 | 135.5 | 4.03× faster |
| Arguments: prod dtype | 512 × 3, float64 | 5,000.0 | 1,240.0 | 4.03× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,643.7 | 655.5 | 4.03× faster |
| 3D vector addition | existing row, tuple as left operand | 477.7 | 118.4 | 4.03× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,496.3 | 369.8 | 4.05× faster |
| full like | 3 elements | 659.5 | 162.8 | 4.05× faster |
| Order queries: searchsorted | 64 int64 values, 4 × 4 queries, strided | 930.0 | 229.5 | 4.05× faster |
| 3D vector subtraction | existing row, tuple as right operand | 449.9 | 110.9 | 4.06× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 729.7 | 179.7 | 4.06× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,250.0 | 800.0 | 4.06× faster |
| Output reuse: cumsum | 512 × 32, float64, reversed, flattened | 62,476.5 | 15,348.5 | 4.07× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,900.0 | 1,200.0 | 4.08× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 1,791.0 | 438.3 | 4.09× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 452.4 | 110.6 | 4.09× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 748.0 | 182.8 | 4.09× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 772.3 | 188.3 | 4.10× faster |
| sort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 5,195.5 | 1,266.7 | 4.10× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 737.5 | 179.7 | 4.10× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 466.4 | 113.6 | 4.11× faster |
| radians | 1,024 elements | 1,199.1 | 291.5 | 4.11× faster |
| repeat | 1,024 elements | 1,889.0 | 459.0 | 4.12× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,300.0 | 800.0 | 4.12× faster |
| sort | 16 × 64, bool, strided axis 0 | 12,801.2 | 3,103.0 | 4.13× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,430.5 | 1,072.3 | 4.13× faster |
| matmul | 1,024 elements | 931.4 | 225.4 | 4.13× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,100.0 | 750.0 | 4.13× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,400.0 | 1,300.0 | 4.15× faster |
| Broadcast assignment | 4 × 8 × 32 × 2, stepped float64 | 3,302.5 | 795.0 | 4.15× faster |
| dot | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 210,971.7 | 50,782.7 | 4.15× faster |
| deg2rad | 1,024 elements | 1,203.9 | 289.1 | 4.16× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,500.0 | 600.0 | 4.17× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,500.0 | 600.0 | 4.17× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 5,000.0 | 1,200.0 | 4.17× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,750.0 | 900.0 | 4.17× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,328.1 | 558.6 | 4.17× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,696.1 | 1,126.6 | 4.17× faster |
| operator.matmul | 3 elements | 459.8 | 110.3 | 4.17× faster |
| interp.unordered | 3 elements | 571.2 | 136.8 | 4.18× faster |
| Arguments: searchsorted right | 8 elements | 697.7 | 167.0 | 4.18× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,715.0 | 410.0 | 4.18× faster |
| Output reuse: sum Boolean rows | 512 × 64, bool | 12,300.7 | 2,937.5 | 4.19× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 767.5 | 183.2 | 4.19× faster |
| rad2deg | 1,024 elements | 1,229.8 | 293.5 | 4.19× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,140.0 | 510.0 | 4.20× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,100.0 | 500.0 | 4.20× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 802.7 | 191.0 | 4.20× faster |
| inner | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 26,463.5 | 6,278.2 | 4.22× faster |
| full | 3 elements | 516.5 | 122.3 | 4.22× faster |
| hstack | 1,024 elements | 1,568.1 | 370.6 | 4.23× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,021.5 | 477.0 | 4.24× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,350.0 | 1,260.0 | 4.25× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,400.0 | 800.0 | 4.25× faster |
| broadcast shapes | 3 elements | 956.5 | 225.0 | 4.25× faster |
| interp | 3 elements | 576.5 | 135.5 | 4.25× faster |
| mean | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 4,653.5 | 1,092.0 | 4.26× faster |
| zeros like: dtype=bool | 8 elements | 810.0 | 190.0 | 4.26× faster |
| unique: multidimensional input | 128 × 8 × 4, strided int64, all options | 104,697.5 | 24,530.0 | 4.27× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 196.9 | 46.1 | 4.27× faster |
| meshgrid | two 32-element vectors | 8,380.5 | 1,960.7 | 4.27× faster |
| integer true divide | 1,024 elements, int64 | 1,281.7 | 299.8 | 4.28× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 193.7 | 45.3 | 4.28× faster |
| cumsum | 1,024 elements | 4,643.0 | 1,085.5 | 4.28× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,395.0 | 1,260.0 | 4.28× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 459.2 | 107.1 | 4.29× faster |
| broadcast shapes | 1,024 elements | 952.5 | 222.0 | 4.29× faster |
| Arguments: index range | 8 × 3, float64 | 1,382.0 | 322.0 | 4.29× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,610.0 | 1,770.0 | 4.30× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 836.3 | 194.5 | 4.30× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 195.3 | 45.3 | 4.31× faster |
| vecdot | 1,024 elements | 896.5 | 207.7 | 4.32× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 189.1 | 43.8 | 4.32× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 840.6 | 194.5 | 4.32× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,900.0 | 900.0 | 4.33× faster |
| Output reuse: greater equal | 8 × 3, float64 | 349.3 | 80.5 | 4.34× faster |
| Output reuse: equal | 8 × 3, float64 | 348.8 | 80.0 | 4.36× faster |
| Slice assignment | 4 × 4 × 8, int64 to float64, reversed middle axis | 304.0 | 69.7 | 4.36× faster |
| Output reuse: amax | 512 × 3, float64 | 8,750.2 | 2,003.5 | 4.37× faster |
| Output reuse: not equal | 8 × 3, float64 | 347.8 | 79.5 | 4.37× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,500.0 | 800.0 | 4.38× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,500.0 | 800.0 | 4.38× faster |
| Array protocol: iter | 1,024 int64 elements | 22,087.5 | 5,046.4 | 4.38× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 198.4 | 45.3 | 4.38× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,364.7 | 311.2 | 4.39× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,810.0 | 640.0 | 4.39× faster |
| vecdot | 64 values per vector, stepped bool vectors, first pair true | 409.0 | 93.0 | 4.40× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,200.0 | 500.0 | 4.40× faster |
| in-place mod | 1,024 elements | 2,200.0 | 500.0 | 4.40× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 798.4 | 181.3 | 4.40× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 11,466.0 | 2,602.3 | 4.41× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 716.8 | 162.5 | 4.41× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,140.0 | 485.0 | 4.41× faster |
| Output reuse: less | 8 × 3, float64 | 349.0 | 79.0 | 4.42× faster |
| integer divide | 1,024 elements, int64 | 1,346.6 | 304.8 | 4.42× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,770.0 | 400.0 | 4.42× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,304.7 | 746.5 | 4.43× faster |
| indices | 32 × 32 | 2,554.0 | 576.8 | 4.43× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| around | 1,024 elements | 960.8 | 216.7 | 4.43× faster |
| argsort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 51,795.5 | 11,669.2 | 4.44× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,226.9 | 727.0 | 4.44× faster |
| clip | 1,024 elements | 1,716.4 | 386.5 | 4.44× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 725.4 | 163.3 | 4.44× faster |
| Output reuse: less equal | 8 × 3, float64 | 350.2 | 78.8 | 4.44× faster |
| array | 1,024 elements | 18,815.0 | 4,233.4 | 4.44× faster |
| all | 1,024 elements | 1,316.5 | 296.0 | 4.45× faster |
| Output reuse: greater | 8 × 3, float64 | 354.0 | 79.5 | 4.45× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,900.0 | 1,100.0 | 4.45× faster |
| sort | 16 × 64, int64, wide range, strided axis 0 | 5,066.0 | 1,136.0 | 4.46× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,132.7 | 478.2 | 4.46× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 26,350.0 | 5,905.0 | 4.46× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,055.0 | 460.0 | 4.47× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,660.0 | 1,040.0 | 4.48× faster |
| stack | 3 elements | 1,380.7 | 308.0 | 4.48× faster |
| linspace: endpoint=False | 512 samples | 2,870.0 | 640.0 | 4.48× faster |
| zeros like: dtype=int | 8 elements | 810.0 | 180.0 | 4.50× faster |
| zeros like: dtype=float | 8 elements | 810.0 | 180.0 | 4.50× faster |
| Array protocol: reversed | 1,024 int64 elements | 22,867.0 | 5,072.0 | 4.51× faster |
| repeat | 3 elements | 638.5 | 141.2 | 4.52× faster |
| zeros like: dtype=bool | 512 elements | 860.0 | 190.0 | 4.53× faster |
| 2D vector cross product | pre-existing rows | 336.2 | 74.1 | 4.54× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,730.0 | 1,040.0 | 4.55× faster |
| Output reuse: round | 512 × 3, float64 | 863.7 | 189.5 | 4.56× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,754.0 | 823.5 | 4.56× faster |
| argsort | 16 × 64, bool, strided axis 0 | 14,160.0 | 3,099.5 | 4.57× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 11,472.3 | 2,509.0 | 4.57× faster |
| hypot | 1,024 elements | 4,239.0 | 923.9 | 4.59× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,700.0 | 370.0 | 4.59× faster |
| operator.matmul | 1,024 elements | 916.0 | 198.8 | 4.61× faster |
| distance | 1,024 elements | 1,853.7 | 399.9 | 4.64× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,100.0 | 1,100.0 | 4.64× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,362.1 | 508.6 | 4.64× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 11,670.3 | 2,511.7 | 4.65× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,366.5 | 294.0 | 4.65× faster |
| sort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 48,458.7 | 10,424.5 | 4.65× faster |
| argsort | 64 × 64, bool, strided axis 0 | 27,573.0 | 5,925.2 | 4.65× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,980.0 | 640.0 | 4.66× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 30,444.9 | 6,530.0 | 4.66× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,170.0 | 465.0 | 4.67× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 3,781.2 | 807.0 | 4.69× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,750.0 | 800.0 | 4.69× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,750.0 | 800.0 | 4.69× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 205.5 | 43.8 | 4.69× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,227.3 | 685.5 | 4.71× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,775.8 | 800.4 | 4.72× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,200.0 | 1,100.0 | 4.73× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 5,200.0 | 1,100.0 | 4.73× faster |
| argwhere | 1,024 elements | 3,515.1 | 742.6 | 4.73× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,282.8 | 481.6 | 4.74× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 11,851.6 | 2,497.3 | 4.75× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,800.0 | 800.0 | 4.75× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,800.0 | 800.0 | 4.75× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,610.0 | 338.5 | 4.76× faster |
| Output reuse: radians | 512 × 3, float64 | 1,607.0 | 336.5 | 4.78× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 2,894.1 | 605.5 | 4.78× faster |
| zeros like: dtype=float | 512 elements | 980.0 | 205.0 | 4.78× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 2,908.2 | 608.2 | 4.78× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, row-major output | 25,373.7 | 5,299.5 | 4.79× faster |
| argsort | 16 × 64, finite float64, strided axis 0 | 7,696.5 | 1,605.8 | 4.79× faster |
| ptp | 1,024 elements | 1,744.2 | 362.0 | 4.82× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 3,804.5 | 789.5 | 4.82× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 3,614.2 | 749.0 | 4.83× faster |
| unique: return index | 512 elements | 8,670.0 | 1,795.0 | 4.83× faster |
| Output reuse: prod | 512 × 3, float64 | 4,266.5 | 881.3 | 4.84× faster |
| unique with inverse indices | 512 elements, int64, reversed | 11,150.0 | 2,300.0 | 4.85× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,296.1 | 1,089.5 | 4.86× faster |
| 3D vector dot product | pre-existing rows | 357.7 | 73.5 | 4.87× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,479.5 | 304.0 | 4.87× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,334.4 | 273.8 | 4.87× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,900.0 | 800.0 | 4.88× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,900.0 | 800.0 | 4.88× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 341.3 | 69.8 | 4.89× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 810.2 | 165.6 | 4.89× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 710.9 | 145.3 | 4.89× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,850.0 | 1,400.0 | 4.89× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,300.0 | 470.0 | 4.89× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 28,575.0 | 5,835.0 | 4.90× faster |
| broadcast to | 1,024 elements | 1,622.0 | 330.5 | 4.91× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 5,900.0 | 1,200.0 | 4.92× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 3,910.5 | 793.7 | 4.93× faster |
| Row scatter | 4 × 4 × 8, int64 to float64, reversed row indices | 689.0 | 139.7 | 4.93× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,950.0 | 800.0 | 4.94× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,068.7 | 620.3 | 4.95× faster |
| zeros like: dtype=int | 512 elements | 990.0 | 200.0 | 4.95× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,090.0 | 220.0 | 4.95× faster |
| round | 1,024 elements | 881.5 | 177.6 | 4.96× faster |
| Output reuse: argmax | 8 × 3, float64 | 702.0 | 141.3 | 4.97× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,840.0 | 370.0 | 4.97× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 30,684.9 | 6,165.0 | 4.98× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,325.8 | 668.0 | 4.98× faster |
| moveaxis | 16 × 64 | 2,042.2 | 410.0 | 4.98× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,020.7 | 1,007.0 | 4.99× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,945.0 | 390.0 | 4.99× faster |
| 2D vector dot product | pre-existing rows | 363.1 | 72.8 | 4.99× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 11,000.0 | 2,200.0 | 5.00× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,000.0 | 1,200.0 | 5.00× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,000.0 | 1,200.0 | 5.00× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,017.2 | 603.1 | 5.00× faster |
| Arguments: array split axis | 512 × 3, float64 | 4,010.0 | 800.0 | 5.01× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,043.0 | 1,005.9 | 5.01× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,596.5 | 517.6 | 5.02× faster |
| unique: multidimensional input | 8 × 8 × 4, strided int64, all options | 13,274.2 | 2,642.5 | 5.02× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,842.6 | 764.5 | 5.03× faster |
| broadcast to | 3 elements | 1,632.3 | 324.2 | 5.03× faster |
| Strided predicates: isneginf | 128 × 256, float64, transposed, column-major output | 9,336.8 | 1,854.3 | 5.04× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,338.7 | 661.3 | 5.05× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step -1 | 1,688.7 | 334.2 | 5.05× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,820.0 | 360.0 | 5.06× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 425.8 | 84.2 | 5.06× faster |
| Typed indices: repeat | 32 indices, int64 vector, strided int64 counts | 737.0 | 145.7 | 5.06× faster |
| moveaxis | 1 × 3 | 2,051.5 | 405.3 | 5.06× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 4,004.7 | 790.2 | 5.07× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,317.2 | 259.8 | 5.07× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step 2 | 1,777.5 | 350.3 | 5.07× faster |
| inner | 3 elements | 492.2 | 97.0 | 5.07× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step 2 | 1,695.8 | 332.8 | 5.10× faster |
| Truth queries: nonzero | 8 × 32 × 32, float64, reversed batches, stepped last axis | 33,211.5 | 6,513.5 | 5.10× faster |
| inner | 1,024 elements | 960.0 | 188.2 | 5.10× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,391.0 | 271.9 | 5.12× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 445.3 | 87.0 | 5.12× faster |
| Output reuse: argmin | 8 × 3, float64 | 701.0 | 136.5 | 5.14× faster |
| sort | 16 × 64, finite float64, strided axis 0 | 6,641.5 | 1,293.0 | 5.14× faster |
| prod | 1,024 elements | 2,399.5 | 467.0 | 5.14× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 434.3 | 84.5 | 5.14× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,637.5 | 512.9 | 5.14× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,515.7 | 488.5 | 5.15× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,730.1 | 723.4 | 5.16× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,910.0 | 370.0 | 5.16× faster |
| inner | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 214,285.9 | 41,471.2 | 5.17× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 331.3 | 64.1 | 5.17× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 331.3 | 64.1 | 5.17× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,892.5 | 1,328.2 | 5.19× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,600.0 | 500.0 | 5.20× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,284.0 | 823.5 | 5.20× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,391.4 | 267.2 | 5.21× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 853.9 | 163.3 | 5.23× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,923.0 | 558.6 | 5.23× faster |
| dot | 1,024 elements | 820.9 | 156.7 | 5.24× faster |
| interp | 1,024 elements | 3,403.0 | 649.5 | 5.24× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 848.0 | 161.7 | 5.24× faster |
| Output reuse: right shift | 8 × 3, int64 | 422.3 | 80.5 | 5.25× faster |
| Output reuse: left shift | 8 × 3, int64 | 425.7 | 81.0 | 5.26× faster |
| bincount | 1,024 elements | 1,269.5 | 241.5 | 5.26× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,431.6 | 271.9 | 5.27× faster |
| linalg.norm | 4 × 8, float64, ord=2.5 | 2,779.5 | 526.5 | 5.28× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 2,584.0 | 489.1 | 5.28× faster |
| linalg.det | 32 × 32 | 6,385.2 | 1,208.3 | 5.28× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,956.0 | 748.5 | 5.29× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,700.0 | 700.0 | 5.29× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,700.0 | 700.0 | 5.29× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,700.0 | 700.0 | 5.29× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 2,675.8 | 506.2 | 5.29× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,461.7 | 276.2 | 5.29× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,464.1 | 276.6 | 5.29× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,230.0 | 420.0 | 5.31× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 858.6 | 161.7 | 5.31× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 2,502.0 | 471.1 | 5.31× faster |
| Array method: mean | 1,024 elements | 1,658.2 | 311.5 | 5.32× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,075.0 | 577.0 | 5.33× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,800.0 | 900.0 | 5.33× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,400.0 | 450.0 | 5.33× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,327.3 | 248.8 | 5.33× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,698.2 | 879.5 | 5.34× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,702.8 | 879.3 | 5.35× faster |
| determinant | 32 × 32 | 6,409.9 | 1,196.7 | 5.36× faster |
| diagflat | 32 elements | 2,643.8 | 493.0 | 5.36× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,470.0 | 460.0 | 5.37× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 875.0 | 162.5 | 5.38× faster |
| Output reuse: stack | 8 × 3, float64 | 1,850.7 | 343.5 | 5.39× faster |
| nonzero | 1,024 elements | 2,319.5 | 429.5 | 5.40× faster |
| dot | 3 elements | 399.7 | 73.9 | 5.41× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,004.2 | 1,659.7 | 5.43× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,800.0 | 700.0 | 5.43× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,800.0 | 700.0 | 5.43× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,227.8 | 226.0 | 5.43× faster |
| Strided predicates: isposinf | 128 × 256, float64, transposed, column-major output | 10,171.1 | 1,869.1 | 5.44× faster |
| flatnonzero | 1,024 elements | 2,685.7 | 488.7 | 5.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 2,610.5 | 475.0 | 5.50× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,850.0 | 700.0 | 5.50× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,262.1 | 409.4 | 5.53× faster |
| 3D vector squared length | pre-existing rows | 392.4 | 70.8 | 5.54× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 2,705.9 | 486.7 | 5.56× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,450.0 | 800.0 | 5.56× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,900.0 | 700.0 | 5.57× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,756.0 | 315.0 | 5.57× faster |
| squared length | 1,024 elements | 867.8 | 155.5 | 5.58× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,345.0 | 420.0 | 5.58× faster |
| 2D vector squared length | pre-existing rows | 392.0 | 70.1 | 5.59× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,065.0 | 190.0 | 5.61× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,050.0 | 900.0 | 5.61× faster |
| Output reuse: sum Boolean rows | 8 × 64, bool | 1,685.0 | 299.7 | 5.62× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,430.0 | 610.0 | 5.62× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 351.6 | 62.5 | 5.63× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step -1 | 1,959.8 | 347.7 | 5.64× faster |
| array split | 1,024 elements | 4,500.0 | 798.0 | 5.64× faster |
| Typed indices: take | 32 indices, transposed int64 matrix, wrap mode | 6,844.2 | 1,212.7 | 5.64× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 5,008.8 | 886.5 | 5.65× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 9,042.6 | 1,598.8 | 5.66× faster |
| split | 1,024 elements | 5,032.0 | 887.3 | 5.67× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 355.5 | 62.5 | 5.69× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,791.3 | 313.5 | 5.71× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 855.9 | 149.2 | 5.74× faster |
| Output reuse: stack | 512 × 3, float64 | 4,841.7 | 843.8 | 5.74× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,600.0 | 800.0 | 5.75× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,896.3 | 502.7 | 5.76× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,553.0 | 616.0 | 5.77× faster |
| hstack | 3 elements | 944.5 | 163.4 | 5.78× faster |
| isneginf | 1,024 elements | 1,171.2 | 202.3 | 5.79× faster |
| amax | 1,024 elements | 1,089.6 | 187.7 | 5.81× faster |
| Strided predicates: isneginf | 256 × 128, float64, fully reversed | 12,480.7 | 2,145.6 | 5.82× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,200.0 | 550.0 | 5.82× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,568.5 | 612.0 | 5.83× faster |
| ravel multi index | 1,024 elements | 3,971.7 | 680.5 | 5.84× faster |
| split | 3 elements | 4,409.3 | 754.2 | 5.85× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 851.2 | 145.3 | 5.86× faster |
| Truth queries: argwhere | 8 × 32 × 32, float64, reversed batches, stepped last axis | 37,032.0 | 6,302.7 | 5.88× faster |
| Output reuse: logical and | 512 × 3, float64 | 1,731.2 | 294.0 | 5.89× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,321.9 | 223.4 | 5.92× faster |
| Output reuse: nansum along axis 1 | 512 × 64, float64, finite/NaN | 29,656.0 | 5,010.0 | 5.92× faster |
| Array protocol: contains | 1,024 int64 elements | 1,217.6 | 205.6 | 5.92× faster |
| array split | 3 elements | 3,908.2 | 659.0 | 5.93× faster |
| squared length | 3 elements | 443.2 | 74.6 | 5.94× faster |
| meshgrid | two 3-element vectors | 7,645.5 | 1,282.5 | 5.96× faster |
| Output reuse: std | 512 × 3, float64 | 14,703.0 | 2,463.7 | 5.97× faster |
| Output reuse: var | 512 × 3, float64 | 14,202.0 | 2,378.8 | 5.97× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 364.1 | 60.9 | 5.98× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,200.0 | 700.0 | 6.00× faster |
| unique: return index, return counts, return inverse | 512 elements | 16,865.0 | 2,810.0 | 6.00× faster |
| take | 3 elements | 679.7 | 113.2 | 6.00× faster |
| around | 3 elements | 768.3 | 127.7 | 6.02× faster |
| Array method: mean | 3 elements | 1,475.0 | 245.0 | 6.02× faster |
| Arguments: unique options | 512 elements | 17,985.0 | 2,985.0 | 6.03× faster |
| Arguments: var ddof | 512 × 3, float64 | 14,890.0 | 2,470.0 | 6.03× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,575.0 | 425.8 | 6.05× faster |
| Arguments: std ddof | 512 × 3, float64 | 15,250.0 | 2,520.0 | 6.05× faster |
| isclose | 1,024 elements | 10,574.7 | 1,742.3 | 6.07× faster |
| random.uniform | 3 elements | 1,125.7 | 184.7 | 6.09× faster |
| argmin | 1,024 elements | 1,060.3 | 173.5 | 6.11× faster |
| dot | 4,096 values per vector, stepped bool vectors, no shared true value | 7,135.0 | 1,166.7 | 6.12× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,390.0 | 880.0 | 6.13× faster |
| amin | 1,024 elements | 1,090.7 | 178.0 | 6.13× faster |
| ones | 3 elements | 547.6 | 89.2 | 6.14× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,663.3 | 922.3 | 6.14× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 2,345.0 | 380.0 | 6.17× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,840.0 | 460.0 | 6.17× faster |
| Strided predicates: isposinf | 256 × 128, float64, fully reversed | 13,123.6 | 2,118.7 | 6.19× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| vecdot | 4,096 values per vector, stepped bool vectors, first pair true | 580.2 | 93.5 | 6.21× faster |
| diagflat | 3 elements | 2,431.7 | 391.5 | 6.21× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 369.5 | 59.4 | 6.22× faster |
| Output reuse: amin | 512 × 3, float64 | 8,828.2 | 1,409.2 | 6.26× faster |
| zeros like | 1,024 elements | 934.7 | 149.0 | 6.27× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,400.0 | 700.0 | 6.29× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,800.0 | 600.0 | 6.33× faster |
| expand dims | 3 elements | 1,195.5 | 188.5 | 6.34× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,345.0 | 210.0 | 6.40× faster |
| sort | 64 × 64, bool, strided axis 0 | 26,002.0 | 4,059.5 | 6.41× faster |
| searchsorted | 3 elements | 669.5 | 104.2 | 6.43× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,500.0 | 700.0 | 6.43× faster |
| 2D roll | 48 × 64, shifts (1, -1) | 7,086.7 | 1,100.5 | 6.44× faster |
| Broadcast assignment | 4 × 128 × 32 × 2, stepped float64 | 50,394.5 | 7,822.2 | 6.44× faster |
| argsort | 3 elements, non-monotonic | 873.0 | 135.2 | 6.46× faster |
| linspace | 1,024 elements | 3,267.2 | 504.6 | 6.47× faster |
| expand dims | 1,024 elements | 1,259.0 | 193.3 | 6.51× faster |
| linspace: dtype=int64 | 8 samples | 3,285.0 | 500.0 | 6.57× faster |
| Arguments: sort descending | 512 × 3, float64 | 7,360.0 | 1,120.0 | 6.57× faster |
| Output reuse: take | 512 × 3, float64 | 2,326.7 | 353.5 | 6.58× faster |
| unique: return index | 8 elements | 2,770.0 | 420.0 | 6.60× faster |
| linspace: dtype=float64 | 8 samples | 2,845.0 | 430.0 | 6.62× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,647.0 | 248.5 | 6.63× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,000.0 | 600.0 | 6.67× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,291.8 | 493.0 | 6.68× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,670.0 | 1,140.0 | 6.73× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 3,035.0 | 450.0 | 6.74× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,700.0 | 400.0 | 6.75× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,975.0 | 440.0 | 6.76× faster |
| Arguments: var dtype | 512 × 3, float64 | 15,550.0 | 2,290.0 | 6.79× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,509.0 | 516.4 | 6.80× faster |
| Arguments: var correction | 512 × 3, float64 | 15,630.0 | 2,300.0 | 6.80× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,800.0 | 1,000.0 | 6.80× faster |
| ones like | 3 elements | 843.3 | 124.0 | 6.80× faster |
| Arguments: std correction | 512 × 3, float64 | 16,060.0 | 2,360.0 | 6.81× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,649.5 | 242.0 | 6.82× faster |
| dot | 64 values per vector, stepped bool vectors, no shared true value | 488.3 | 71.5 | 6.83× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,100.0 | 600.0 | 6.83× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,100.0 | 600.0 | 6.83× faster |
| Arguments: std dtype | 512 × 3, float64 | 16,060.0 | 2,350.0 | 6.83× faster |
| outer | 3 elements | 1,189.8 | 174.0 | 6.84× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,850.0 | 1,000.0 | 6.85× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,850.0 | 1,000.0 | 6.85× faster |
| Output reuse: nanmin across rows | 8 × 33, float64 | 1,731.3 | 251.7 | 6.88× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,900.0 | 1,000.0 | 6.90× faster |
| round | 3 elements | 707.4 | 102.3 | 6.91× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 16,425.0 | 2,375.0 | 6.92× faster |
| Output reuse: nanmax across rows | 8 × 33, float64 | 1,692.2 | 244.0 | 6.94× faster |
| Array method: all | 3 elements | 650.2 | 93.7 | 6.94× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 493.8 | 71.0 | 6.95× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,720.0 | 390.0 | 6.97× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,380.9 | 340.6 | 6.99× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,260.0 | 180.0 | 7.00× faster |
| tile | 1,024 elements | 2,378.7 | 339.5 | 7.01× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,278.0 | 182.0 | 7.02× faster |
| linspace: retstep=True | 8 samples | 2,675.0 | 380.0 | 7.04× faster |
| linspace: dtype=bool | 8 samples | 3,075.0 | 435.0 | 7.07× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,250.0 | 600.0 | 7.08× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,058.0 | 148.7 | 7.11× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,300.0 | 600.0 | 7.17× faster |
| allclose | 1,024 elements | 11,787.0 | 1,642.7 | 7.18× faster |
| unique with inverse indices | 512 elements, float64, reversed | 12,200.0 | 1,700.0 | 7.18× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,647.7 | 1,341.4 | 7.19× faster |
| argmax | 3 elements | 782.2 | 108.7 | 7.20× faster |
| cumsum | 3 elements | 1,076.2 | 149.5 | 7.20× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,200.0 | 1,000.0 | 7.20× faster |
| isposinf | 1,024 elements | 1,476.0 | 203.5 | 7.25× faster |
| zeros like | 3 elements | 691.8 | 95.2 | 7.27× faster |
| isneginf | 3 elements | 840.5 | 115.5 | 7.28× faster |
| sum | 1,024 elements | 1,143.9 | 157.1 | 7.28× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,300.0 | 1,000.0 | 7.30× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,300.0 | 1,000.0 | 7.30× faster |
| argmin | 3 elements | 778.0 | 106.3 | 7.32× faster |
| linspace: endpoint=False | 8 samples | 2,470.0 | 335.0 | 7.37× faster |
| Arguments: interp period | 8 elements | 5,954.5 | 805.8 | 7.39× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,700.0 | 500.0 | 7.40× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,450.0 | 3,550.0 | 7.45× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 12,000.0 | 1,600.0 | 7.50× faster |
| Truth queries: count nonzero | 3 × 6 × 4, float64, stepped last axis, axis 0 | 1,781.5 | 237.0 | 7.52× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,090.0 | 3,590.0 | 7.55× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 27,200.0 | 3,600.0 | 7.56× faster |
| Arguments: argsort descending | 512 × 3, float64 | 8,500.0 | 1,125.0 | 7.56× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,839.0 | 243.2 | 7.56× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 485.9 | 64.1 | 7.58× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 27,115.0 | 3,570.0 | 7.60× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,322.0 | 173.3 | 7.63× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 489.8 | 64.1 | 7.64× faster |
| Strided predicates: isneginf | 16 × 8, float64, transposed, column-major output | 841.5 | 109.7 | 7.67× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,105.5 | 404.7 | 7.67× faster |
| interp | 128 × 128, strided float64 queries, 128 samples | 511,139.4 | 66,172.2 | 7.72× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 497.6 | 64.1 | 7.76× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 499.2 | 64.1 | 7.79× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,800.0 | 1,000.0 | 7.80× faster |
| indices | 2 × 2 | 1,778.5 | 227.8 | 7.81× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,300.0 | 550.0 | 7.82× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,290.0 | 420.0 | 7.83× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,263.7 | 160.2 | 7.89× faster |
| Output reuse: sum | 8 × 3, float64 | 1,252.5 | 158.5 | 7.90× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,475.0 | 3,440.0 | 7.99× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 6,400.0 | 800.0 | 8.00× faster |
| cumprod | 3 elements | 960.6 | 120.0 | 8.01× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 489.1 | 60.9 | 8.03× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 28,925.0 | 3,580.0 | 8.08× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 1,341.4 | 165.6 | 8.10× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,500.0 | 800.0 | 8.12× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,500.0 | 800.0 | 8.12× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 29,095.0 | 3,570.0 | 8.15× faster |
| any | 3 elements | 1,266.5 | 155.0 | 8.17× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 498.4 | 60.9 | 8.18× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,549.5 | 800.0 | 8.19× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,400.0 | 900.0 | 8.22× faster |
| ptp | 3 elements | 1,478.0 | 179.2 | 8.25× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 1,489.1 | 179.7 | 8.29× faster |
| dot | 64 values per vector, stepped bool vectors, first pair true | 435.2 | 52.5 | 8.29× faster |
| Output reuse: prod | 8 × 3, float64 | 1,164.8 | 140.5 | 8.29× faster |
| 2D vector squared distance | pre-existing rows | 607.5 | 73.2 | 8.30× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 1,498.4 | 180.5 | 8.30× faster |
| Output reuse: amax | 8 × 3, float64 | 1,366.0 | 164.5 | 8.30× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 27,965.0 | 3,360.0 | 8.32× faster |
| 3D vector squared distance | pre-existing rows | 615.9 | 72.8 | 8.46× faster |
| Output reuse: logical and | 8 × 3, float64 | 842.0 | 99.0 | 8.51× faster |
| interp.periodic | 3 elements | 5,703.0 | 667.5 | 8.54× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,850.0 | 800.0 | 8.56× faster |
| Output reuse: cumsum | 8 × 12, float64, transposed, axis 0 | 1,492.3 | 173.7 | 8.59× faster |
| interp.unordered | 1,024 elements | 44,788.0 | 5,205.5 | 8.60× faster |
| dot | 4,096 values per vector, stepped bool vectors, first pair true | 447.8 | 52.0 | 8.61× faster |
| Output reuse: logical xor | 8 × 3, float64 | 846.8 | 97.5 | 8.69× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,950.0 | 800.0 | 8.69× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,950.0 | 800.0 | 8.69× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 14,090.0 | 1,620.0 | 8.70× faster |
| isposinf | 3 elements | 1,035.0 | 118.3 | 8.75× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,000.0 | 800.0 | 8.75× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,333.3 | 152.0 | 8.77× faster |
| Output reuse: amin | 8 × 3, float64 | 1,282.5 | 144.2 | 8.89× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,740.0 | 195.5 | 8.90× faster |
| Order queries: searchsorted | 4,096 float64 values, 32 × 32 queries, strided | 45,126.0 | 5,047.5 | 8.94× faster |
| prod | 3 elements | 1,020.3 | 114.0 | 8.95× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,281.3 | 142.3 | 9.00× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 10,095.0 | 1,120.0 | 9.01× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 10,070.0 | 1,115.0 | 9.03× faster |
| Output reuse: cumprod | 8 × 12, float64, packed, axis 0 | 1,494.0 | 165.2 | 9.04× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,260.7 | 139.0 | 9.07× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,460.0 | 270.0 | 9.11× faster |
| var | 1,024 elements | 5,638.5 | 618.3 | 9.12× faster |
| linalg.norm | 3 elements | 769.3 | 84.0 | 9.16× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,650.0 | 180.0 | 9.17× faster |
| Output reuse: logical or | 8 × 3, float64 | 845.5 | 92.0 | 9.19× faster |
| any | 1,024 elements | 1,458.8 | 158.5 | 9.20× faster |
| mean | 1,024 elements | 1,964.7 | 213.0 | 9.22× faster |
| squared length | 16,384 values, stepped bool | 5,127.7 | 555.0 | 9.24× faster |
| Strided predicates: isneginf | 8 × 16, float64, fully reversed | 1,163.7 | 125.3 | 9.29× faster |
| std | 1,024 elements | 6,079.0 | 653.2 | 9.31× faster |
| clip | 3 elements | 1,333.8 | 143.3 | 9.31× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,330.0 | 250.0 | 9.32× faster |
| squared distance | 3 elements | 676.3 | 72.4 | 9.34× faster |
| Output reuse: round | 8 × 3, float64 | 680.5 | 72.7 | 9.36× faster |
| cross | 1,024 × 3 | 18,231.0 | 1,944.5 | 9.38× faster |
| Output reuse: all | 8 × 3, float64 | 1,240.0 | 132.0 | 9.39× faster |
| roll | 1,024 elements | 4,596.0 | 488.0 | 9.42× faster |
| Output reuse: any | 8 × 3, float64 | 1,235.2 | 131.0 | 9.43× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,650.3 | 172.5 | 9.57× faster |
| 2D vector length (norm) | pre-existing rows | 768.6 | 80.2 | 9.58× faster |
| amax | 3 elements | 958.9 | 99.1 | 9.68× faster |
| 3D vector length (norm) | pre-existing rows | 777.3 | 80.3 | 9.68× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,300.0 | 650.0 | 9.69× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,640.2 | 168.0 | 9.76× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 12,135.0 | 1,230.0 | 9.87× faster |
| Strided predicates: isposinf | 16 × 8, float64, transposed, column-major output | 1,036.0 | 104.5 | 9.91× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,000.0 | 600.0 | 10.00× faster |
| amin | 3 elements | 956.5 | 95.6 | 10.01× faster |
| Order queries: argmin | 8 × 16 float64, reversed | 1,202.2 | 120.0 | 10.02× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,100.0 | 600.0 | 10.17× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 1,980.9 | 194.5 | 10.18× faster |
| 2D vector distance | pre-existing rows | 1,082.4 | 106.0 | 10.21× faster |
| Truth queries: any | 3 × 6 × 4, float64, stepped last axis, all zeros | 1,551.5 | 151.0 | 10.27× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 19,752.0 | 1,918.3 | 10.30× faster |
| unique with inverse indices | 8 elements, int64, reversed | 6,200.0 | 600.0 | 10.33× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,014.5 | 194.9 | 10.34× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 8,900.0 | 860.0 | 10.35× faster |
| 3D vector distance | pre-existing rows | 1,075.6 | 103.5 | 10.39× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,659.8 | 157.5 | 10.54× faster |
| Truth queries: argwhere | 3 × 6 × 4, float64, reversed batches, stepped last axis | 2,488.5 | 236.0 | 10.54× faster |
| sum | 3 elements | 990.3 | 93.5 | 10.59× faster |
| 2D roll | 8 × 12, shifts (1, -1) | 5,917.5 | 557.3 | 10.62× faster |
| distance | 3 elements | 1,113.8 | 104.5 | 10.66× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 6,400.0 | 600.0 | 10.67× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,400.0 | 600.0 | 10.67× faster |
| Output reuse: take | 8 × 3, float64 | 1,068.5 | 99.5 | 10.74× faster |
| Output reuse: isneginf | 8 × 3, float64 | 797.2 | 74.0 | 10.77× faster |
| Strided predicates: isposinf | 8 × 16, float64, fully reversed | 1,430.0 | 131.5 | 10.87× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,970.0 | 180.0 | 10.94× faster |
| Output reuse: cumsum | 8 × 12, float64, reversed, flattened | 1,848.0 | 168.8 | 10.95× faster |
| determinant | 3 × 3 | 1,518.5 | 136.8 | 11.10× faster |
| Arguments: sort descending | 8 × 3, float64 | 2,027.5 | 182.0 | 11.14× faster |
| unique with inverse indices | 8 elements, float64, reversed | 6,700.0 | 600.0 | 11.17× faster |
| fabs | 1,024 elements | 2,155.5 | 193.0 | 11.17× faster |
| Output reuse: any | 512 × 3, float64 | 4,855.5 | 432.7 | 11.22× faster |
| sort | 1,024 elements, non-monotonic, repeated | 19,811.7 | 1,744.5 | 11.36× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,212.7 | 106.5 | 11.39× faster |
| linalg.det | 3 × 3 | 1,503.9 | 131.7 | 11.42× faster |
| random.randint | 3 elements | 2,733.0 | 238.2 | 11.47× faster |
| Truth queries: count nonzero | 8 × 12, float64, packed, axis 0 | 1,680.5 | 146.2 | 11.49× faster |
| linspace: array endpoints, axis=1 | 512 samples | 12,860.0 | 1,110.0 | 11.59× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 7,000.0 | 600.0 | 11.67× faster |
| all | 3 elements | 1,111.3 | 94.3 | 11.78× faster |
| mean | 3 elements | 1,748.8 | 146.0 | 11.98× faster |
| Output reuse: cumsum | 512 × 32, float64, transposed, axis 0 | 93,387.0 | 7,712.2 | 12.11× faster |
| Strided predicates: contains | 4 × 8 × 4, float64, absent value, reversed batches, stepped last axis | 1,473.5 | 120.8 | 12.20× faster |
| nansum | 1,024 elements, finite/NaN | 4,654.3 | 374.5 | 12.43× faster |
| Output reuse: all | 512 × 3, float64 | 5,000.3 | 396.5 | 12.61× faster |
| 2D tile | 2 × 3, reps (2, 2) | 2,251.0 | 176.2 | 12.78× faster |
| unique: multidimensional rows | 128 × 8 × 4, strided int64, all options | 111,718.5 | 8,716.2 | 12.82× faster |
| linspace | 3 elements | 2,554.6 | 199.3 | 12.82× faster |
| 3D vector normalization | pre-existing rows | 1,164.5 | 90.8 | 12.82× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,185.2 | 169.9 | 12.86× faster |
| normalize | 3 elements | 1,171.4 | 90.6 | 12.93× faster |
| 2D vector normalization | pre-existing rows | 1,185.9 | 90.7 | 13.07× faster |
| Output reuse: clip | 8 × 3, float64 | 1,334.5 | 100.8 | 13.24× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,781.2 | 134.5 | 13.24× faster |
| unique: return counts | 8 elements | 5,055.0 | 380.0 | 13.30× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 29,589.9 | 2,215.0 | 13.36× faster |
| argwhere | 3 elements | 1,617.1 | 120.0 | 13.48× faster |
| Strided predicates: isfinite | 4 × 32 × 32, int64, reversed batches, stepped last axis | 2,165.5 | 157.2 | 13.78× faster |
| unique: return index, return counts, return inverse | 8 elements | 8,775.0 | 630.0 | 13.93× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,368.4 | 169.9 | 13.94× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,019.5 | 73.0 | 13.97× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,561.5 | 541.3 | 13.97× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,245.3 | 160.2 | 14.02× faster |
| Output reuse: mean | 8 × 3, float64 | 2,229.7 | 157.7 | 14.14× faster |
| tile | 3 elements | 2,100.5 | 148.0 | 14.19× faster |
| linspace: array endpoints, axis=1 | 8 samples | 8,279.9 | 580.0 | 14.28× faster |
| roll | 3 elements | 4,284.3 | 298.0 | 14.38× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 32,125.0 | 2,220.0 | 14.47× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 29,865.0 | 2,060.0 | 14.50× faster |
| sum | 128 values, packed bool | 1,322.3 | 90.0 | 14.69× faster |
| Output reuse: cumprod | 512 × 32, float64, packed, axis 0 | 57,927.7 | 3,891.7 | 14.88× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 30,705.0 | 2,060.0 | 14.91× faster |
| random.seed | seed value | 1,399.5 | 93.5 | 14.97× faster |
| Output reuse: var | 8 × 3, float64 | 5,213.7 | 347.8 | 14.99× faster |
| Arguments: unique equal nan | 8 elements | 4,936.0 | 326.5 | 15.12× faster |
| nanmin | 3 elements, finite/NaN | 1,788.0 | 116.3 | 15.37× faster |
| Output reuse: std | 8 × 3, float64 | 5,411.5 | 348.5 | 15.53× faster |
| Array protocol: contains | 3 int64 elements | 1,018.3 | 65.5 | 15.55× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,377.7 | 343.5 | 15.66× faster |
| nanmax | 3 elements, finite/NaN | 1,704.2 | 108.8 | 15.66× faster |
| Output reuse: logical or | 512 × 3, float64 | 1,764.5 | 110.0 | 16.04× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,063.8 | 190.0 | 16.13× faster |
| Arguments: unique options | 8 elements | 8,853.0 | 540.2 | 16.39× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 28,820.0 | 1,750.0 | 16.47× faster |
| Output reuse: nansum along axis 1 | 8 × 33, float64, finite/NaN | 2,852.8 | 172.3 | 16.56× faster |
| mean method: out | 512 × 4 × 3, float64 | 27,560.0 | 1,660.0 | 16.60× faster |
| Arguments: var correction | 8 × 3, float64 | 5,294.7 | 312.5 | 16.94× faster |
| mean function: out | 512 × 4 × 3, float64 | 29,380.0 | 1,710.0 | 17.18× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 28,025.0 | 1,620.0 | 17.30× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,702.5 | 151.7 | 17.81× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,684.0 | 317.5 | 17.90× faster |
| unique | 1,024 elements | 8,305.4 | 463.1 | 17.93× faster |
| Output reuse: sin | 4 × 512 × 8, stepped int64 input and float64 output | 227,175.2 | 12,613.0 | 18.01× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 27,315.0 | 1,490.0 | 18.33× faster |
| sum method: out | 512 × 4 × 3, float64 | 27,135.0 | 1,470.0 | 18.46× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 26,499.9 | 1,350.0 | 19.63× faster |
| sum function: out | 512 × 4 × 3, float64 | 26,585.0 | 1,350.0 | 19.69× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,250.2 | 263.5 | 19.92× faster |
| Arguments: std correction | 8 × 3, float64 | 5,903.5 | 290.8 | 20.30× faster |
| Typed indices: take | 32 indices, reversed float64 vector, Boolean indices | 3,928.5 | 192.5 | 20.41× faster |
| unique: return counts | 512 elements | 7,180.0 | 350.0 | 20.51× faster |
| Output reuse: ptp | 512 × 3, float64 | 16,415.7 | 792.0 | 20.73× faster |
| allclose | 16 × 16, strided float64, broadcast column | 12,438.7 | 597.2 | 20.83× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,839.7 | 273.2 | 21.38× faster |
| Typed indices: take | 32 indices, reversed float64 vector, stepped int64 indices | 3,770.7 | 171.2 | 22.03× faster |
| isclose | 16 × 16, strided int64, broadcast column | 12,111.2 | 544.0 | 22.26× faster |
| nansum | 3 elements, finite/NaN | 2,651.0 | 117.5 | 22.56× faster |
| isclose | 16 × 16, strided float64, broadcast column | 11,322.2 | 468.7 | 24.16× faster |
| unique | 3 elements | 4,900.0 | 199.1 | 24.61× faster |
| Typed indices: take | 1,024 indices, 65,536-element reversed float64 vector | 23,667.5 | 925.7 | 25.57× faster |
| unique: axis=0, return index | 8 × 2 | 16,065.0 | 500.0 | 32.13× faster |
| unique: axis=0, return counts | 512 × 2 | 138,969.9 | 4,320.0 | 32.17× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 21,910.0 | 675.0 | 32.46× faster |
| sum | 16,384 values, packed bool | 8,143.2 | 249.3 | 32.66× faster |
| std | 3 elements | 5,116.5 | 156.3 | 32.74× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 20,163.0 | 604.5 | 33.35× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 154,159.9 | 4,530.0 | 34.03× faster |
| isclose | 3 elements | 8,390.0 | 245.0 | 34.24× faster |
| unique: multidimensional rows | 8 × 8 × 4, strided int64, all options | 72,817.7 | 2,067.5 | 35.22× faster |
| unique: axis=0, return counts | 8 × 2 | 18,170.0 | 510.0 | 35.63× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 216,599.9 | 5,920.0 | 36.59× faster |
| unique: axis=0, return index | 512 × 2 | 143,059.9 | 3,910.0 | 36.59× faster |
| var | 3 elements | 4,881.5 | 123.0 | 39.69× faster |
| allclose | 3 elements | 9,478.2 | 145.7 | 65.05× faster |
| 3D vector cross product | pre-existing rows | 11,568.5 | 98.5 | 117.45× faster |
| cross | 3 elements | 12,018.0 | 101.8 | 118.06× faster |
| Array protocol: repr | 3 int64 elements | 12,938.0 | 108.2 | 119.57× faster |
| Typed indices: take | 32 indices, 65,536-element reversed float64 vector | 22,225.7 | 160.2 | 138.74× faster |
| coplanar | 4 points | 13,797.5 | 55.7 | 247.71× faster |
| coplanar | 1,024 points | 717,954.2 | 1,052.3 | 682.27× faster |
| get vector math | Python setting | — | 54.8 | — |
| set vector math | Python setting | — | 56.7 | — |
| vector math | Python setting | — | 1,026.1 | — |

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
