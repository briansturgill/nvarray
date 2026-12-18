# nvarray full benchmark (aarch64, linux)

**Run started** 2026-12-17 20:47 MST on **fred**

Transcendental math: **scalar default**

**4585 benchmark measurements** · **2291 NumPy comparisons**

nvarray faster than NumPy: **2277/2291**
Output reuse at or above 2.0× NumPy: **225/272**
Median nvarray vs NumPy: **2.74× faster** · Average nvarray vs NumPy: **4.57× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Column-major output rows time allocation. Output reuse rows supply a preallocated `out` and time the whole public call, including any intermediate allocations.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.
**Below 2.0×** marks an output reuse row below its speed target.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| sin **NumPy wins** | 3 elements | 200.5 | 569.6 | 2.84× slower |
| bitwise and **NumPy wins** | 1,024 elements | 428.6 | 537.3 | 1.25× slower |
| 2D arctan finite-domain **NumPy wins** | 48 × 64, float64, reversed | 8,685.0 | 9,695.0 | 1.12× slower |
| asarray **NumPy wins** | 1,024 elements | 59.4 | 66.2 | 1.11× slower |
| 2D sin finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 10,351.5 | 11,513.0 | 1.11× slower |
| Array protocol: reversed **NumPy wins** | 3 int64 elements | 226.9 | 237.0 | 1.04× slower |
| asarray **NumPy wins** | 3 elements | 58.5 | 60.2 | 1.03× slower |
| integer operator.not equal **NumPy wins** | 1,024 elements, int64 | 411.6 | 423.0 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 58.5 | 59.9 | 1.02× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 58.5 | 59.9 | 1.02× slower |
| Output reuse: log1p **Below 2.0×** | 512 × 3, float64 | 7,471.6 | 7,557.2 | 1.01× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 46.1 | 46.2 | 1.00× slower |
| integer abs **NumPy wins** | 1,024 elements, int64 | 411.7 | 412.5 | 1.00× slower |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 909.0 | 909.0 | same speed |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 11,815.9 | 11,714.1 | 1.01× faster |
| Output reuse: arccos **Below 2.0×** | 512 × 3, float64 | 5,791.3 | 5,695.6 | 1.02× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 11,513.0 | 11,311.0 | 1.02× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 10,755.5 | 10,553.5 | 1.02× faster |
| Array method: tolist | 3 elements | 111.7 | 109.6 | 1.02× faster |
| Output reuse: arcsinh **Below 2.0×** | 512 × 3, float64 | 9,184.3 | 8,997.2 | 1.02× faster |
| arctan2 | 1,024 elements | 7,110.6 | 6,948.4 | 1.02× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 8,483.0 | 8,281.0 | 1.02× faster |
| Output reuse: sinh **Below 2.0×** | 512 × 3, float64 | 8,509.2 | 8,303.0 | 1.02× faster |
| arcsin | 1,024 elements | 4,150.5 | 4,045.8 | 1.03× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 11,917.0 | 11,613.9 | 1.03× faster |
| log1p | 1,024 elements | 4,246.6 | 4,123.0 | 1.03× faster |
| sin | 1,024 elements | 3,552.3 | 3,446.4 | 1.03× faster |
| sinh | 1,024 elements | 5,500.5 | 5,335.8 | 1.03× faster |
| cos | 1,024 elements | 4,086.3 | 3,960.8 | 1.03× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 10,957.5 | 10,604.0 | 1.03× faster |
| Output reuse: arcsin **Below 2.0×** | 512 × 3, float64 | 5,484.3 | 5,304.4 | 1.03× faster |
| Output reuse: expm1 **Below 2.0×** | 512 × 3, float64 | 5,953.2 | 5,751.1 | 1.04× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 11,816.0 | 11,411.5 | 1.04× faster |
| Output reuse: arctan **Below 2.0×** | 512 × 3, float64 | 4,311.1 | 4,154.6 | 1.04× faster |
| Output reuse: log10 **Below 2.0×** | 512 × 3, float64 | 7,048.3 | 6,784.9 | 1.04× faster |
| log10 | 1,024 elements | 4,672.3 | 4,494.7 | 1.04× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 12,220.0 | 11,715.0 | 1.04× faster |
| arccos | 1,024 elements | 3,722.3 | 3,551.5 | 1.05× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 82,587.5 | 78,680.3 | 1.05× faster |
| Output reuse: tan **Below 2.0×** | 512 × 3, float64 | 5,451.0 | 5,191.9 | 1.05× faster |
| Output reuse: cos **Below 2.0×** | 512 × 3, float64 | 5,203.6 | 4,955.6 | 1.05× faster |
| Output reuse: arctan2 **Below 2.0×** | 512 × 3, float64 | 9,725.7 | 9,257.1 | 1.05× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,523.0 | 11,917.1 | 1.05× faster |
| Output reuse: sin **Below 2.0×** | 512 × 3, float64 | 5,445.4 | 5,173.5 | 1.05× faster |
| arcsinh | 1,024 elements | 5,975.6 | 5,656.1 | 1.06× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 71,557.3 | 67,592.3 | 1.06× faster |
| tan | 1,024 elements | 4,037.3 | 3,797.5 | 1.06× faster |
| true divide | 3 elements | 219.6 | 206.3 | 1.06× faster |
| expm1 | 1,024 elements | 3,896.1 | 3,658.3 | 1.07× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 12,422.0 | 11,614.0 | 1.07× faster |
| Arguments: array copy | 512 × 3, float64 | 152.7 | 142.6 | 1.07× faster |
| Arguments: asarray copy | 512 × 3, float64 | 152.7 | 142.5 | 1.07× faster |
| arctan | 1,024 elements | 2,964.1 | 2,765.5 | 1.07× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,414.0 | 1,313.0 | 1.08× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,414.0 | 1,313.0 | 1.08× faster |
| sin out | 512 elements | 1,954.2 | 1,807.7 | 1.08× faster |
| Array method: tobytes | 3 elements | 86.7 | 79.7 | 1.09× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1,212.0 | 1,110.0 | 1.09× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,111.0 | 1,010.0 | 1.10× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,111.0 | 1,010.0 | 1.10× faster |
| Arguments: asarray copy | 8 × 3, float64 | 97.2 | 88.1 | 1.10× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 1,010.0 | 909.0 | 1.11× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 1,010.0 | 909.0 | 1.11× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 1,010.0 | 909.0 | 1.11× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 68,509.3 | 61,494.6 | 1.11× faster |
| Array method: reshape | 1,024 elements | 147.7 | 132.5 | 1.11× faster |
| Arguments: array copy | 8 × 3, float64 | 96.7 | 86.5 | 1.12× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 8,483.0 | 7,574.0 | 1.12× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 909.1 | 808.0 | 1.13× faster |
| Output reuse: log2 **Below 2.0×** | 512 × 3, float64 | 4,664.9 | 4,115.1 | 1.13× faster |
| Array method: tolist.rows | 3 × 3 float64 | 206.1 | 181.8 | 1.13× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 55,681.6 | 48,935.9 | 1.14× faster |
| power | 1,024 elements | 6,086.7 | 5,334.4 | 1.14× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,616.1 | 1,414.0 | 1.14× faster |
| pow | 1,024 elements | 6,136.2 | 5,361.6 | 1.14× faster |
| Array protocol: len | 3 int64 elements | 52.8 | 45.5 | 1.16× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,043.0 | 894.7 | 1.17× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,060.5 | 909.1 | 1.17× faster |
| Arguments: astype copy | 512 × 3, float64 | 167.9 | 142.5 | 1.18× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 9,291.5 | 7,877.0 | 1.18× faster |
| Output reuse: log **Below 2.0×** | 512 × 3, float64 | 4,612.2 | 3,897.7 | 1.18× faster |
| Array method: transpose | 1,024 elements | 175.9 | 147.9 | 1.19× faster |
| log2 | 1,024 elements | 3,247.6 | 2,707.8 | 1.20× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 1,211.5 | 1,010.0 | 1.20× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 130.0 | 108.0 | 1.20× faster |
| Output reuse: power **Below 2.0×** | 512 × 3, float64 | 9,189.1 | 7,629.5 | 1.20× faster |
| log | 1,024 elements | 3,145.2 | 2,583.1 | 1.22× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 9,291.0 | 7,625.0 | 1.22× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 1,111.0 | 909.1 | 1.22× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,111.1 | 909.0 | 1.22× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,111.0 | 908.5 | 1.22× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,616.1 | 1,312.9 | 1.23× faster |
| Array method: ravel | 1,024 elements | 101.8 | 82.4 | 1.24× faster |
| Array method: ravel | 3 elements | 102.2 | 82.7 | 1.24× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 1,010.0 | 808.0 | 1.25× faster |
| Array method: tolist | 1,024 elements | 15,968.7 | 12,733.9 | 1.25× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,414.0 | 1,111.0 | 1.27× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,414.0 | 1,110.0 | 1.27× faster |
| Array method: transpose | 3 elements | 191.8 | 150.3 | 1.28× faster |
| Output reuse: arcsinh **Below 2.0×** | 8 × 3, float64 | 325.3 | 253.0 | 1.29× faster |
| Array method: tobytes | 1,024 elements | 230.3 | 178.3 | 1.29× faster |
| Array method: reshape | 3 elements | 148.3 | 114.8 | 1.29× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,181.4 | 913.9 | 1.29× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 9,796.0 | 7,574.0 | 1.29× faster |
| Arguments: astype copy | 8 × 3, float64 | 110.9 | 85.5 | 1.30× faster |
| Output reuse: exp **Below 2.0×** | 512 × 3, float64 | 4,708.0 | 3,626.1 | 1.30× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,312.9 | 1,010.0 | 1.30× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,312.9 | 1,010.0 | 1.30× faster |
| Output reuse: sinh **Below 2.0×** | 8 × 3, float64 | 304.7 | 232.7 | 1.31× faster |
| in-place power | 3 elements | 814.0 | 610.9 | 1.33× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,212.0 | 909.0 | 1.33× faster |
| exp | 1,024 elements | 2,885.1 | 2,144.2 | 1.35× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,161.5 | 858.0 | 1.35× faster |
| Output reuse: log10 **Below 2.0×** | 8 × 3, float64 | 282.8 | 206.2 | 1.37× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,111.1 | 808.0 | 1.38× faster |
| Output reuse: sqrt **Below 2.0×** | 512 × 3, float64 | 644.8 | 468.6 | 1.38× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,414.0 | 1,010.0 | 1.40× faster |
| Output reuse: log1p **Below 2.0×** | 8 × 3, float64 | 265.5 | 189.4 | 1.40× faster |
| Output reuse: sin **Below 2.0×** | 4 × 4 × 8, stepped int64 input and float64 output | 1,049.0 | 739.8 | 1.42× faster |
| empty | 1,024 elements | 142.2 | 100.0 | 1.42× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 989.0 | 692.0 | 1.43× faster |
| empty | 3 elements | 115.3 | 80.5 | 1.43× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,161.1 | 808.0 | 1.44× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,312.0 | 909.1 | 1.44× faster |
| Output reuse: expm1 **Below 2.0×** | 8 × 3, float64 | 299.1 | 206.7 | 1.45× faster |
| zeros | 3 elements | 114.9 | 78.4 | 1.47× faster |
| zeros | 1,024 elements | 205.6 | 140.0 | 1.47× faster |
| Output reuse: arcsin **Below 2.0×** | 8 × 3, float64 | 257.6 | 173.1 | 1.49× faster |
| in-place bitwise and | 3 elements | 916.1 | 611.1 | 1.50× faster |
| in-place bitwise or | 3 elements | 916.0 | 610.9 | 1.50× faster |
| in-place bitwise xor | 3 elements | 916.1 | 610.9 | 1.50× faster |
| in-place mod | 3 elements | 916.1 | 610.5 | 1.50× faster |
| Output reuse: arctan **Below 2.0×** | 8 × 3, float64 | 238.3 | 158.8 | 1.50× faster |
| in-place left shift | 3 elements | 916.5 | 610.0 | 1.50× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 891.0 | 593.0 | 1.50× faster |
| float64 | scalar 1,024 | 112.7 | 74.4 | 1.51× faster |
| float64 | scalar 3 | 112.7 | 73.9 | 1.53× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 7,512.4 | 4,906.9 | 1.53× faster |
| sqrt | 1,024 elements | 518.6 | 336.8 | 1.54× faster |
| in-place power | 1,024 elements | 1,119.9 | 713.0 | 1.57× faster |
| sqrt out | 512 elements | 444.3 | 282.8 | 1.57× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,090.0 | 693.5 | 1.57× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,090.0 | 693.0 | 1.57× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,486.0 | 941.5 | 1.58× faster |
| sin out | 8 elements | 303.0 | 191.9 | 1.58× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 10,301.0 | 6,514.0 | 1.58× faster |
| Output reuse: arccos **Below 2.0×** | 8 × 3, float64 | 267.0 | 168.5 | 1.58× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 941.5 | 594.0 | 1.59× faster |
| expm1 | 3 elements | 208.8 | 131.7 | 1.59× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,586.0 | 991.0 | 1.60× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,583.0 | 989.0 | 1.60× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 10,200.0 | 6,363.0 | 1.60× faster |
| Array method: flatten | 3 elements | 153.1 | 94.9 | 1.61× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 7,899.6 | 4,858.2 | 1.63× faster |
| Output reuse: tan **Below 2.0×** | 8 × 3, float64 | 254.3 | 155.8 | 1.63× faster |
| iterable | 1,024 elements | 99.2 | 60.7 | 1.63× faster |
| Output reuse: log2 **Below 2.0×** | 8 × 3, float64 | 243.9 | 148.7 | 1.64× faster |
| Output reuse: sin **Below 2.0×** | 8 × 3, float64 | 253.5 | 153.2 | 1.65× faster |
| arcsinh | 3 elements | 220.8 | 133.4 | 1.66× faster |
| Column-major output: absolute | 128 × 256, float64, transposed | 5,015.5 | 3,024.4 | 1.66× faster |
| in-place right shift | 3 elements | 1,017.5 | 610.9 | 1.67× faster |
| Output reuse: cos **Below 2.0×** | 8 × 3, float64 | 247.7 | 148.7 | 1.67× faster |
| in-place floor divide | 3 elements | 1,017.9 | 610.9 | 1.67× faster |
| arctan | 3 elements | 207.3 | 124.4 | 1.67× faster |
| sinh | 3 elements | 217.8 | 130.7 | 1.67× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 990.9 | 594.1 | 1.67× faster |
| Output reuse: log **Below 2.0×** | 8 × 3, float64 | 245.4 | 147.1 | 1.67× faster |
| log10 | 3 elements | 209.8 | 125.4 | 1.67× faster |
| iterable | 3 elements | 99.7 | 59.5 | 1.68× faster |
| Array method: copy | 3 elements | 152.8 | 90.9 | 1.68× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 7,650.7 | 4,544.7 | 1.68× faster |
| nvarray | 1,024 elements | 207.7 | 122.9 | 1.69× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 7,661.0 | 4,524.6 | 1.69× faster |
| arctan2 | 3 elements | 221.5 | 130.6 | 1.70× faster |
| Array method: copy | 1,024 elements | 291.4 | 171.8 | 1.70× faster |
| Array method: flatten | 1,024 elements | 295.8 | 174.3 | 1.70× faster |
| arcsin | 3 elements | 249.6 | 146.1 | 1.71× faster |
| in-place bitwise xor | 1,024 elements | 1,221.1 | 712.9 | 1.71× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,188.9 | 694.0 | 1.71× faster |
| in-place bitwise and | 1,024 elements | 1,222.0 | 713.0 | 1.71× faster |
| in-place right shift | 1,024 elements | 1,222.0 | 713.0 | 1.71× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 366.5 | 213.8 | 1.71× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,188.0 | 693.0 | 1.71× faster |
| in-place left shift | 1,024 elements | 1,221.0 | 712.0 | 1.71× faster |
| in-place bitwise or | 1,024 elements | 1,221.1 | 712.0 | 1.72× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,205.0 | 702.5 | 1.72× faster |
| log1p | 3 elements | 212.3 | 123.7 | 1.72× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 7,763.8 | 4,521.5 | 1.72× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 7,896.5 | 4,594.3 | 1.72× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 7,761.0 | 4,500.2 | 1.72× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 797.6 | 460.4 | 1.73× faster |
| Arguments: empty like shape | 512 × 3, float64 | 336.0 | 193.4 | 1.74× faster |
| sqrt out | 8 elements | 272.7 | 156.5 | 1.74× faster |
| log | 3 elements | 208.6 | 119.7 | 1.74× faster |
| frombuffer.writable | 3 elements | 172.8 | 99.1 | 1.74× faster |
| log2 | 3 elements | 208.8 | 119.7 | 1.74× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,385.0 | 792.0 | 1.75× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,385.9 | 792.0 | 1.75× faster |
| Output reuse: exp **Below 2.0×** | 8 × 3, float64 | 277.7 | 158.3 | 1.75× faster |
| tan | 3 elements | 196.8 | 111.9 | 1.76× faster |
| Column-major output: divide | 16 × 8, float64, transposed | 299.3 | 168.9 | 1.77× faster |
| radians | 3 elements | 185.4 | 104.3 | 1.78× faster |
| Column-major output: sqrt | 16 × 8, float64, transposed | 286.3 | 160.5 | 1.78× faster |
| degrees | 3 elements | 193.8 | 107.9 | 1.80× faster |
| Strided predicates: isnan | 128 × 256, float64, transposed, column-major output | 3,119.8 | 1,736.4 | 1.80× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 7,580.0 | 4,213.9 | 1.80× faster |
| Column-major output: square | 128 × 256, float64, transposed | 4,943.6 | 2,744.3 | 1.80× faster |
| rad2deg | 3 elements | 186.0 | 103.2 | 1.80× faster |
| Column-major output: greater equal | 16 × 8, float64, transposed | 293.6 | 162.7 | 1.80× faster |
| Column-major output: less equal | 16 × 8, float64, transposed | 294.3 | 162.4 | 1.81× faster |
| Array method: astype | 3 elements | 191.2 | 105.5 | 1.81× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,326.0 | 730.7 | 1.81× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 804.1 | 443.0 | 1.82× faster |
| less | 1,024 elements | 386.5 | 212.5 | 1.82× faster |
| integer multiply | 1,024 elements, int64 | 550.9 | 301.9 | 1.82× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 566.8 | 310.1 | 1.83× faster |
| Arguments: empty like shape | 8 × 3, float64 | 257.1 | 140.5 | 1.83× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 1,325.3 | 724.1 | 1.83× faster |
| Output reuse: absolute **Below 2.0×** | 128 × 256, float64, column-major input and output | 4,881.0 | 2,662.8 | 1.83× faster |
| exp | 3 elements | 221.3 | 120.7 | 1.83× faster |
| arccos | 3 elements | 192.1 | 104.5 | 1.84× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,070.5 | 580.7 | 1.84× faster |
| divide | 1,024 elements | 422.9 | 229.3 | 1.84× faster |
| concatenate | 1,024 elements | 628.5 | 340.7 | 1.84× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,378.0 | 1,288.0 | 1.85× faster |
| Column-major output: less | 16 × 8, float64, transposed | 299.8 | 162.2 | 1.85× faster |
| Column-major output: equal | 16 × 8, float64, transposed | 299.1 | 161.6 | 1.85× faster |
| Output reuse: square **Below 2.0×** | 16 × 8, float64, column-major input and output | 276.3 | 149.2 | 1.85× faster |
| true divide | 1,024 elements | 413.9 | 223.3 | 1.85× faster |
| Column-major output: add | 16 × 8, int64, transposed | 298.1 | 160.7 | 1.86× faster |
| Column-major output: bitwise or | 16 × 8, int64, transposed | 310.0 | 167.1 | 1.86× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,305.0 | 703.0 | 1.86× faster |
| pow | 3 elements | 240.8 | 129.7 | 1.86× faster |
| Output reuse: sqrt **Below 2.0×** | 16 × 8, float64, column-major input and output | 285.6 | 153.8 | 1.86× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,287.0 | 693.0 | 1.86× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 275.1 | 148.1 | 1.86× faster |
| Column-major output: bitwise and | 16 × 8, int64, transposed | 309.5 | 166.4 | 1.86× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,330.3 | 715.2 | 1.86× faster |
| Column-major output: not equal | 16 × 8, float64, transposed | 351.0 | 188.4 | 1.86× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,348.7 | 1,259.4 | 1.86× faster |
| Column-major output: bitwise xor | 16 × 8, int64, transposed | 309.5 | 165.9 | 1.87× faster |
| Column-major output: greater | 16 × 8, float64, transposed | 299.3 | 160.4 | 1.87× faster |
| Column-major output: multiply | 16 × 8, float64, transposed | 301.1 | 161.2 | 1.87× faster |
| frombuffer.writable | 1,024 elements | 174.9 | 93.5 | 1.87× faster |
| integer operator.multiply | 1,024 elements, int64 | 570.0 | 304.7 | 1.87× faster |
| Column-major output: square | 16 × 8, float64, transposed | 286.6 | 153.2 | 1.87× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 590.5 | 315.6 | 1.87× faster |
| where(condition): 2d | 8 × 2 | 444.4 | 237.3 | 1.87× faster |
| integer subtract | 1,024 elements, int64 | 424.9 | 226.8 | 1.87× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,018.0 | 1,610.0 | 1.87× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,018.1 | 1,610.0 | 1.87× faster |
| integer minimum | 1,024 elements, int64 | 412.1 | 219.8 | 1.87× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,019.0 | 1,610.0 | 1.88× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,019.0 | 1,610.0 | 1.88× faster |
| integer maximum | 1,024 elements, int64 | 414.0 | 220.7 | 1.88× faster |
| cos | 3 elements | 194.2 | 103.5 | 1.88× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 583.0 | 310.1 | 1.88× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 1,333.4 | 709.0 | 1.88× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 12,927.0 | 6,867.0 | 1.88× faster |
| Column-major output: negative | 16 × 8, float64, transposed | 283.8 | 150.5 | 1.89× faster |
| Column-major output: floor | 16 × 8, float64, transposed | 281.0 | 149.0 | 1.89× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 547.4 | 290.0 | 1.89× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 456.0 | 241.3 | 1.89× faster |
| Column-major output: subtract | 16 × 8, float64, transposed | 303.8 | 160.2 | 1.90× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 590.7 | 311.2 | 1.90× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 773.8 | 407.2 | 1.90× faster |
| bitwise or | 1,024 elements | 412.0 | 216.7 | 1.90× faster |
| Column-major output: add | 16 × 8, float64, transposed | 308.8 | 162.4 | 1.90× faster |
| Output reuse: arctan2 **Below 2.0×** | 8 × 3, float64 | 440.4 | 231.4 | 1.90× faster |
| Array protocol: pickle | 1,024 int64 elements | 3,645.0 | 1,914.2 | 1.90× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, Boolean indices | 4,126.0 | 2,164.7 | 1.91× faster |
| Output reuse: floor **Below 2.0×** | 128 × 256, float64, column-major input and output | 4,805.5 | 2,520.7 | 1.91× faster |
| Output reuse: power **Below 2.0×** | 8 × 3, float64 | 426.1 | 223.5 | 1.91× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 778.8 | 407.2 | 1.91× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 7,989.4 | 4,176.5 | 1.91× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 13,331.1 | 6,968.5 | 1.91× faster |
| empty like | 3 elements | 200.8 | 104.9 | 1.91× faster |
| integer floor divide | 3 elements, int64 | 211.3 | 110.3 | 1.92× faster |
| Strided predicates: signbit | 128 × 256, float64, transposed, column-major output | 3,105.4 | 1,618.0 | 1.92× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 8,019.0 | 4,175.3 | 1.92× faster |
| integer operator.power | 3 elements, int64 | 234.5 | 122.0 | 1.92× faster |
| bitwise xor | 1,024 elements | 423.7 | 220.2 | 1.92× faster |
| ix  | 3 elements | 1,957.9 | 1,016.5 | 1.93× faster |
| Arguments: astype dtype | 512 × 3, float64 | 529.4 | 274.8 | 1.93× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,717.0 | 1,409.0 | 1.93× faster |
| Output reuse: absolute **Below 2.0×** | 16 × 8, float64, column-major input and output | 279.6 | 144.7 | 1.93× faster |
| greater equal | 1,024 elements | 367.6 | 190.1 | 1.93× faster |
| Output reuse: negative **Below 2.0×** | 16 × 8, float64, column-major input and output | 276.4 | 142.7 | 1.94× faster |
| Column-major output: invert | 16 × 8, int64, transposed | 295.7 | 152.0 | 1.95× faster |
| Output reuse: divide **Below 2.0×** | 16 × 8, float64, column-major input and output | 296.0 | 152.0 | 1.95× faster |
| Output reuse: add **Below 2.0×** | 16 × 8, int64, column-major input and output | 306.3 | 157.1 | 1.95× faster |
| Arguments: transpose axes | 512 × 3, float64 | 397.0 | 203.6 | 1.95× faster |
| Output reuse: bitwise and **Below 2.0×** | 128 × 256, int64, column-major input and output | 7,214.2 | 3,699.0 | 1.95× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 1,670.2 | 856.2 | 1.95× faster |
| minimum | 1,024 elements | 419.3 | 214.8 | 1.95× faster |
| integer equal | 1,024 elements, int64 | 356.3 | 182.3 | 1.95× faster |
| 2D vector absolute value | pre-existing rows | 181.2 | 92.7 | 1.95× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 746.5 | 381.8 | 1.96× faster |
| maximum | 1,024 elements | 423.5 | 216.5 | 1.96× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 572.2 | 292.3 | 1.96× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 338.7 | 173.0 | 1.96× faster |
| 3D vector absolute value | pre-existing rows | 180.9 | 92.3 | 1.96× faster |
| Arguments: bincount weights | 8 elements | 301.3 | 153.7 | 1.96× faster |
| Output reuse: invert **Below 2.0×** | 16 × 8, int64, column-major input and output | 326.2 | 166.2 | 1.96× faster |
| Column-major output: logical or | 16 × 8, float64, transposed | 342.7 | 174.6 | 1.96× faster |
| Column-major output: negative | 128 × 256, float64, transposed | 5,183.7 | 2,638.2 | 1.96× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 1,762.7 | 897.1 | 1.96× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 570.2 | 290.0 | 1.97× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 428.7 | 217.9 | 1.97× faster |
| Output reuse: bitwise and **Below 2.0×** | 16 × 8, int64, column-major input and output | 301.3 | 153.1 | 1.97× faster |
| fmin | 1,024 elements | 438.2 | 222.5 | 1.97× faster |
| 2D repeat, axis 0 | 48 × 64, count 2 | 1,374.5 | 697.7 | 1.97× faster |
| operator.divmod | 3 elements | 502.3 | 254.7 | 1.97× faster |
| Output reuse: bitwise xor **Below 2.0×** | 16 × 8, int64, column-major input and output | 307.0 | 155.6 | 1.97× faster |
| Column-major output: logical not | 16 × 8, float64, transposed | 315.8 | 159.6 | 1.98× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 574.5 | 290.3 | 1.98× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 577.2 | 291.5 | 1.98× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 313.3 | 158.1 | 1.98× faster |
| Column-major output: invert | 128 × 256, int64, transposed | 5,128.6 | 2,583.6 | 1.99× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 431.7 | 217.4 | 1.99× faster |
| squeeze | 1 × 16 × 64 | 210.1 | 105.7 | 1.99× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 888.8 | 446.8 | 1.99× faster |
| Overlapping slice assignment | 8 × 31, stepped int64 | 356.5 | 179.1 | 1.99× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 5,040.4 | 2,529.8 | 1.99× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, column-major output | 3,603.3 | 1,808.0 | 1.99× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 568.7 | 285.3 | 1.99× faster |
| deg2rad | 3 elements | 212.0 | 106.3 | 1.99× faster |
| Output reuse: bitwise or **Below 2.0×** | 16 × 8, int64, column-major input and output | 357.3 | 179.1 | 1.99× faster |
| subtract | 1,024 elements | 429.6 | 215.3 | 2.00× faster |
| less equal | 1,024 elements | 388.0 | 194.3 | 2.00× faster |
| integer greater equal | 1,024 elements, int64 | 372.3 | 186.4 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 563.7 | 282.2 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 404.1 | 202.3 | 2.00× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,189.1 | 595.0 | 2.00× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,405.0 | 703.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 468.6 | 234.4 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,816.9 | 1,409.0 | 2.00× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,405.5 | 703.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,817.0 | 1,409.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,817.0 | 1,409.0 | 2.00× faster |
| where(condition): 1d | 8 elements | 343.3 | 171.7 | 2.00× faster |
| equal | 1,024 elements | 383.6 | 191.8 | 2.00× faster |
| integer mod | 3 elements, int64 | 216.0 | 107.9 | 2.00× faster |
| Output reuse: divmod | 8 × 3, float64 | 607.0 | 303.2 | 2.00× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 444.3 | 221.9 | 2.00× faster |
| multiply | 1,024 elements | 429.1 | 214.3 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 579.1 | 289.2 | 2.00× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 648.6 | 323.7 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 435.7 | 217.4 | 2.00× faster |
| integer less | 1,024 elements, int64 | 372.4 | 185.7 | 2.01× faster |
| integer greater | 1,024 elements, int64 | 374.0 | 186.4 | 2.01× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 736.4 | 367.0 | 2.01× faster |
| integer remainder | 3 elements, int64 | 243.0 | 121.1 | 2.01× faster |
| integer less equal | 1,024 elements, int64 | 373.1 | 185.9 | 2.01× faster |
| greater | 1,024 elements | 428.2 | 213.2 | 2.01× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 682.9 | 339.5 | 2.01× faster |
| concatenate | 3 elements | 370.4 | 184.1 | 2.01× faster |
| Output reuse: trunc | 512 × 3, float64 | 352.3 | 175.1 | 2.01× faster |
| Strided predicates: isinf | 128 × 256, float64, transposed, column-major output | 3,081.8 | 1,531.1 | 2.01× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 1,856.5 | 921.9 | 2.01× faster |
| array | 3 elements | 200.0 | 99.3 | 2.01× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 398.6 | 197.8 | 2.02× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 567.9 | 281.8 | 2.02× faster |
| Output reuse: sqrt | 128 × 256, float64, column-major input and output | 9,022.0 | 4,475.5 | 2.02× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 1,459.0 | 723.7 | 2.02× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 407.9 | 202.3 | 2.02× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 585.3 | 289.9 | 2.02× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,241.7 | 614.8 | 2.02× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 515.3 | 255.0 | 2.02× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 424.7 | 210.1 | 2.02× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 564.4 | 279.1 | 2.02× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 654.1 | 323.3 | 2.02× faster |
| Output reuse: invert | 128 × 256, int64, column-major input and output | 5,043.9 | 2,492.7 | 2.02× faster |
| Arguments: tobytes order | 8 × 3, float64 | 218.4 | 107.9 | 2.02× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 567.5 | 280.3 | 2.02× faster |
| Arguments: astype dtype | 8 × 3, float64 | 191.9 | 94.7 | 2.03× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 680.5 | 335.5 | 2.03× faster |
| Column-major output: absolute | 16 × 8, float64, transposed | 317.1 | 156.3 | 2.03× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 590.0 | 290.7 | 2.03× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 401.6 | 197.8 | 2.03× faster |
| hypot | 3 elements | 223.2 | 109.9 | 2.03× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 641.4 | 315.6 | 2.03× faster |
| Output reuse: multiply | 16 × 8, float64, column-major input and output | 296.5 | 145.7 | 2.04× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 586.9 | 288.4 | 2.04× faster |
| integer operator.subtract | 1,024 elements, int64 | 460.8 | 226.4 | 2.04× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 590.7 | 289.9 | 2.04× faster |
| Output reuse: add | 16 × 8, float64, column-major input and output | 303.2 | 148.8 | 2.04× faster |
| Output reuse: square | 512 × 3, float64 | 350.3 | 171.8 | 2.04× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 552.1 | 270.6 | 2.04× faster |
| power | 3 elements | 225.3 | 110.4 | 2.04× faster |
| maximum | 3 elements | 216.0 | 105.8 | 2.04× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 9,493.0 | 4,645.0 | 2.04× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 572.6 | 279.9 | 2.05× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 285.5 | 139.5 | 2.05× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 431.7 | 210.8 | 2.05× faster |
| Output reuse: floor | 16 × 8, float64, column-major input and output | 285.6 | 139.4 | 2.05× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 554.2 | 270.5 | 2.05× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 1,673.3 | 815.6 | 2.05× faster |
| Output reuse: square | 128 × 256, float64, column-major input and output | 5,234.9 | 2,548.9 | 2.05× faster |
| Column-major output: floor | 128 × 256, float64, transposed | 4,963.9 | 2,416.7 | 2.05× faster |
| integer negative | 1,024 elements, int64 | 360.6 | 175.3 | 2.06× faster |
| column stack | 1,024 elements | 1,594.4 | 774.8 | 2.06× faster |
| Output reuse: negative | 128 × 256, float64, column-major input and output | 5,025.9 | 2,442.0 | 2.06× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,017.4 | 2,436.9 | 2.06× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 588.4 | 285.3 | 2.06× faster |
| integer add | 1,024 elements, int64 | 407.4 | 197.5 | 2.06× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 9,493.1 | 4,595.0 | 2.07× faster |
| operator.xor | 1,024 elements | 431.7 | 208.7 | 2.07× faster |
| fmax | 1,024 elements | 445.6 | 215.4 | 2.07× faster |
| Column-major output: less equal | 128 × 256, float64, transposed | 5,411.5 | 2,615.5 | 2.07× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 1,452.1 | 701.7 | 2.07× faster |
| isfinite | 3 elements | 207.8 | 100.4 | 2.07× faster |
| Output reuse: floor | 512 × 3, float64 | 350.5 | 169.3 | 2.07× faster |
| Column-major output: divide | 128 × 256, float64, transposed | 7,352.9 | 3,548.8 | 2.07× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 1,981.7 | 956.2 | 2.07× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 1,986.8 | 957.8 | 2.07× faster |
| isinf | 3 elements | 207.3 | 99.9 | 2.08× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 413.6 | 199.3 | 2.08× faster |
| Output reuse: subtract | 16 × 8, float64, column-major input and output | 303.5 | 146.2 | 2.08× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,573.0 | 1,239.0 | 2.08× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 824.7 | 397.0 | 2.08× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,717.0 | 1,307.9 | 2.08× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,717.0 | 1,307.9 | 2.08× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,717.0 | 1,307.9 | 2.08× faster |
| signbit | 3 elements | 207.3 | 99.7 | 2.08× faster |
| Column-major output: logical and | 16 × 8, float64, transposed | 356.6 | 171.4 | 2.08× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 573.7 | 275.6 | 2.08× faster |
| isnan | 3 elements | 209.1 | 100.4 | 2.08× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 458.1 | 219.8 | 2.08× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 457.5 | 219.4 | 2.09× faster |
| Output reuse: divide | 512 × 3, float64 | 555.9 | 266.5 | 2.09× faster |
| logical and | 3 elements | 234.9 | 112.6 | 2.09× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 574.9 | 275.3 | 2.09× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 565.6 | 270.6 | 2.09× faster |
| Output reuse: ceil | 512 × 3, float64 | 350.0 | 167.2 | 2.09× faster |
| isinf | 1,024 elements | 340.5 | 162.6 | 2.09× faster |
| Output reuse: negative | 512 × 3, float64 | 351.0 | 167.5 | 2.10× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 19,895.0 | 9,493.0 | 2.10× faster |
| isnan | 1,024 elements | 342.0 | 163.1 | 2.10× faster |
| integer operator.greater | 1,024 elements, int64 | 375.4 | 179.0 | 2.10× faster |
| Output reuse: rint | 512 × 3, float64 | 343.9 | 163.9 | 2.10× faster |
| square | 3 elements | 207.1 | 98.7 | 2.10× faster |
| Column-major output: logical xor | 16 × 8, float64, transposed | 362.2 | 172.6 | 2.10× faster |
| Output reuse: negative | 4 × 512 × 8, reversed float64 input and stepped output | 9,817.8 | 4,678.4 | 2.10× faster |
| fmin.different | 1,024 elements | 421.0 | 200.6 | 2.10× faster |
| sort | 256 × 64, finite float64, strided axis 0 | 373,926.7 | 178,035.2 | 2.10× faster |
| integer minimum | 3 elements, int64 | 220.0 | 104.6 | 2.10× faster |
| Output reuse: less equal | 16 × 8, float64, column-major input and output | 299.2 | 142.1 | 2.11× faster |
| Output reuse: less | 16 × 8, float64, column-major input and output | 298.6 | 141.8 | 2.11× faster |
| square | 1,024 elements | 363.7 | 172.6 | 2.11× faster |
| fromiter | 3 elements | 396.5 | 188.1 | 2.11× faster |
| Output reuse: abs | 512 × 3, float64 | 354.3 | 167.8 | 2.11× faster |
| Strided predicates: isnan | 4 × 32 × 32, float64, reversed batches, stepped last axis | 1,942.9 | 919.8 | 2.11× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,140.2 | 539.6 | 2.11× faster |
| Output reuse: equal | 16 × 8, float64, column-major input and output | 301.4 | 142.6 | 2.11× faster |
| integer maximum | 3 elements, int64 | 219.2 | 103.7 | 2.11× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,357.9 | 4,427.0 | 2.11× faster |
| Output reuse: logical or | 16 × 8, float64, column-major input and output | 342.1 | 161.8 | 2.11× faster |
| operator.floordiv | 3 elements | 222.7 | 105.2 | 2.12× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 581.1 | 274.5 | 2.12× faster |
| Output reuse: isfinite | 512 × 3, float64 | 331.4 | 156.5 | 2.12× faster |
| Output reuse: greater equal | 16 × 8, float64, column-major input and output | 303.9 | 143.3 | 2.12× faster |
| Output reuse: logical and | 16 × 8, float64, column-major input and output | 401.6 | 189.3 | 2.12× faster |
| integer operator.less | 1,024 elements, int64 | 378.5 | 178.4 | 2.12× faster |
| Array method: astype | 1,024 elements | 415.8 | 195.8 | 2.12× faster |
| integer operator.less equal | 1,024 elements, int64 | 375.9 | 176.9 | 2.12× faster |
| add | 1,024 elements | 478.9 | 225.3 | 2.13× faster |
| isscalar | 3 elements | 484.1 | 227.5 | 2.13× faster |
| Output reuse: logical not | 16 × 8, float64, column-major input and output | 318.7 | 149.7 | 2.13× faster |
| atleast 1d | 1,024 elements | 183.1 | 85.9 | 2.13× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 19,592.0 | 9,190.1 | 2.13× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,296.3 | 608.0 | 2.13× faster |
| sign | 1,024 elements | 639.9 | 300.1 | 2.13× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 571.4 | 267.9 | 2.13× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 566.8 | 265.6 | 2.13× faster |
| Output reuse: sign | 512 × 3, float64 | 782.5 | 366.6 | 2.13× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,257.5 | 4,327.0 | 2.14× faster |
| ravel multi index | 16 × 16, broadcast, per-axis modes | 1,774.0 | 828.9 | 2.14× faster |
| sign | 3 elements | 195.2 | 91.2 | 2.14× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 301.5 | 140.7 | 2.14× faster |
| Output reuse: greater | 16 × 8, float64, column-major input and output | 305.8 | 142.6 | 2.14× faster |
| integer operator.greater equal | 1,024 elements, int64 | 387.0 | 180.4 | 2.15× faster |
| not equal | 1,024 elements | 407.9 | 190.1 | 2.15× faster |
| integer not equal | 1,024 elements, int64 | 395.6 | 184.3 | 2.15× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 584.5 | 272.2 | 2.15× faster |
| integer operator.equal | 1,024 elements, int64 | 387.9 | 180.6 | 2.15× faster |
| Output reuse: not equal | 16 × 8, float64, column-major input and output | 307.3 | 143.0 | 2.15× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 586.5 | 272.9 | 2.15× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 566.8 | 263.7 | 2.15× faster |
| Row scatter | 64 × 48 × 8, int64 to float64, reversed row indices | 5,184.5 | 2,409.1 | 2.15× faster |
| size | 3 elements | 170.6 | 79.2 | 2.15× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 303.1 | 140.7 | 2.15× faster |
| Strided predicates: signbit | 4 × 32 × 32, int64, reversed batches, stepped last axis | 2,037.9 | 945.4 | 2.16× faster |
| Output reuse: fmin | 512 × 3, float64 | 672.3 | 311.8 | 2.16× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 303.5 | 140.7 | 2.16× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 587.2 | 272.2 | 2.16× faster |
| abs | 1,024 elements | 335.1 | 155.3 | 2.16× faster |
| Output reuse: fmax | 512 × 3, float64 | 673.5 | 312.1 | 2.16× faster |
| bitwise not | 3 elements | 188.8 | 87.4 | 2.16× faster |
| integer negative | 3 elements, int64 | 199.0 | 92.1 | 2.16× faster |
| Column-major output: multiply | 128 × 256, float64, transposed | 7,365.7 | 3,408.0 | 2.16× faster |
| ndim | 3 elements | 161.6 | 74.7 | 2.16× faster |
| interp | 128 × 128, strided float64 queries, 2 samples | 39,249.2 | 18,141.5 | 2.16× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 596.1 | 275.3 | 2.17× faster |
| size | 1,024 elements | 172.1 | 79.4 | 2.17× faster |
| isclose | 128 × 128, strided int64, broadcast column | 42,206.6 | 19,441.4 | 2.17× faster |
| absolute | 1,024 elements | 343.3 | 158.1 | 2.17× faster |
| trunc | 1,024 elements | 366.5 | 168.6 | 2.17× faster |
| invert | 3 elements | 214.9 | 98.8 | 2.18× faster |
| Column-major output: bitwise and | 128 × 256, int64, transposed | 7,586.6 | 3,487.3 | 2.18× faster |
| empty like | 1,024 elements | 206.6 | 94.9 | 2.18× faster |
| Array method: min | 1,024 elements | 429.9 | 197.4 | 2.18× faster |
| isscalar | 1,024 elements | 496.2 | 227.8 | 2.18× faster |
| negative | 1,024 elements | 331.5 | 152.1 | 2.18× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 1,860.0 | 853.4 | 2.18× faster |
| floor | 1,024 elements | 335.1 | 153.6 | 2.18× faster |
| Order queries: argmin | 256 × 128 float64, reversed | 17,549.1 | 8,035.9 | 2.18× faster |
| Array method: max | 1,024 elements | 431.4 | 197.5 | 2.18× faster |
| Output reuse: negative | 4 × 4 × 8, reversed float64 input and stepped output | 412.2 | 188.7 | 2.18× faster |
| right shift | 1,024 elements | 534.3 | 244.3 | 2.19× faster |
| Output reuse: add | 128 × 256, float64, column-major input and output | 7,209.3 | 3,295.7 | 2.19× faster |
| Arguments: transpose axes | 8 × 3, float64 | 336.4 | 153.7 | 2.19× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 613.2 | 279.9 | 2.19× faster |
| integer abs | 3 elements, int64 | 196.1 | 89.5 | 2.19× faster |
| Strided predicates: signbit | 256 × 128, float64, fully reversed | 4,178.3 | 1,906.8 | 2.19× faster |
| ndim | 1,024 elements | 137.4 | 62.7 | 2.19× faster |
| integer operator.negative | 1,024 elements, int64 | 373.8 | 170.4 | 2.19× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,055.9 | 4,126.0 | 2.19× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 21,611.9 | 9,846.5 | 2.19× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 575.3 | 262.1 | 2.19× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,055.9 | 4,125.0 | 2.20× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 21,309.0 | 9,695.0 | 2.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 558.3 | 253.6 | 2.20× faster |
| Output reuse: equal | 128 × 256, float64, column-major input and output | 5,360.0 | 2,434.7 | 2.20× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 597.8 | 271.3 | 2.20× faster |
| sum | 4 × 32 × 8 × 8, bool, strided axes (0, 2) | 14,579.5 | 6,606.2 | 2.21× faster |
| fabs | 3 elements | 202.9 | 91.9 | 2.21× faster |
| sqrt | 3 elements | 189.4 | 85.7 | 2.21× faster |
| clip | 64 × 64, int64, broadcast array bounds | 6,973.4 | 3,152.7 | 2.21× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 1,845.4 | 833.7 | 2.21× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,119.0 | 1,409.0 | 2.21× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,119.0 | 1,409.0 | 2.21× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 601.8 | 271.7 | 2.21× faster |
| Output reuse: subtract | 128 × 256, float64, column-major input and output | 7,437.8 | 3,357.5 | 2.22× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 602.2 | 271.7 | 2.22× faster |
| Column-major output: add | 128 × 256, int64, transposed | 7,410.4 | 3,337.4 | 2.22× faster |
| Strided predicates: isnan | 16 × 8, float64, transposed, column-major output | 208.8 | 94.0 | 2.22× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 639.1 | 287.7 | 2.22× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 189.5 | 85.1 | 2.23× faster |
| operator.right shift | 1,024 elements | 504.6 | 226.4 | 2.23× faster |
| Output reuse: add | 1,024 elements, packed float64 | 371.8 | 166.8 | 2.23× faster |
| ceil | 1,024 elements | 352.2 | 158.0 | 2.23× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 613.9 | 275.1 | 2.23× faster |
| isfinite | 1,024 elements | 332.3 | 148.9 | 2.23× faster |
| Output reuse: vecdot | 8 × 3, float64 | 392.4 | 175.8 | 2.23× faster |
| 2D repeat, axis 1 | 8 × 12, reversed bool, variable counts | 852.4 | 381.5 | 2.23× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 610.8 | 273.3 | 2.23× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,160.6 | 519.2 | 2.24× faster |
| bitwise invert | 3 elements | 187.1 | 83.7 | 2.24× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,025.9 | 906.1 | 2.24× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 639.9 | 286.1 | 2.24× faster |
| abs | 3 elements | 189.0 | 84.5 | 2.24× faster |
| sort | 256 × 64, int64, wide range, strided axis 0 | 271,300.9 | 121,154.8 | 2.24× faster |
| Output reuse: clip | 512 × 3, float64 | 1,487.5 | 664.2 | 2.24× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 929.1 | 414.1 | 2.24× faster |
| signbit | 1,024 elements | 316.5 | 140.9 | 2.25× faster |
| 2D repeat, axis 1 | 8 × 12, count 2 | 665.3 | 296.0 | 2.25× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,710.0 | 1,205.0 | 2.25× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,717.0 | 1,208.0 | 2.25× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,711.0 | 1,205.0 | 2.25× faster |
| trunc | 3 elements | 208.6 | 92.7 | 2.25× faster |
| in-place floor divide | 1,024 elements | 1,832.5 | 814.0 | 2.25× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 486.0 | 215.8 | 2.25× faster |
| Output reuse: radians | 8 × 3, float64 | 191.7 | 85.0 | 2.26× faster |
| Output reuse: degrees | 8 × 3, float64 | 194.0 | 86.0 | 2.26× faster |
| Output reuse: add | 512 × 3, float64 | 496.9 | 220.2 | 2.26× faster |
| positive | 3 elements | 183.5 | 81.3 | 2.26× faster |
| rint | 3 elements | 226.7 | 100.4 | 2.26× faster |
| Output reuse: less equal | 128 × 256, float64, column-major input and output | 5,263.8 | 2,331.1 | 2.26× faster |
| Output reuse: add | 128 × 256, int64, column-major input and output | 7,394.0 | 3,274.4 | 2.26× faster |
| minimum | 3 elements | 226.1 | 100.1 | 2.26× faster |
| Output reuse: invert | 4 × 512 × 8, reversed int64 input and stepped output | 12,384.4 | 5,482.6 | 2.26× faster |
| Strided predicates: signbit | 16 × 8, float64, transposed, column-major output | 200.6 | 88.8 | 2.26× faster |
| Arguments: fromiter count | 8 Python integers | 469.2 | 207.2 | 2.26× faster |
| Output reuse: less equal | 512 × 3, float64 | 469.4 | 207.2 | 2.27× faster |
| bincount | 3 elements | 222.6 | 98.2 | 2.27× faster |
| atleast 1d | 3 elements | 199.3 | 87.9 | 2.27× faster |
| left shift | 1,024 elements | 506.8 | 223.4 | 2.27× faster |
| Output reuse: isnan | 512 × 3, float64 | 338.6 | 149.2 | 2.27× faster |
| logical not | 3 elements | 217.2 | 95.7 | 2.27× faster |
| Output reuse: logical and | 128 × 256, float64, column-major input and output | 14,459.3 | 6,368.8 | 2.27× faster |
| 3D vector negation | pre-existing rows | 198.9 | 87.6 | 2.27× faster |
| Output reuse: equal | 512 × 3, float64 | 473.2 | 208.2 | 2.27× faster |
| where(condition): 1d | 512 elements | 1,009.9 | 444.3 | 2.27× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 625.4 | 274.9 | 2.28× faster |
| Output reuse: nanmin across strided rows | 512 × 64, float64, step 2 | 13,217.7 | 5,805.6 | 2.28× faster |
| Output reuse: greater | 512 × 3, float64 | 470.7 | 206.7 | 2.28× faster |
| divide | 3 elements | 212.1 | 93.1 | 2.28× faster |
| Column-major output: bitwise or | 128 × 256, int64, transposed | 7,363.2 | 3,230.8 | 2.28× faster |
| Output reuse: less | 512 × 3, float64 | 473.0 | 207.5 | 2.28× faster |
| Column-major output: add | 128 × 256, float64, transposed | 7,391.2 | 3,241.2 | 2.28× faster |
| integer positive | 3 elements, int64 | 217.1 | 95.2 | 2.28× faster |
| 2D repeat, axis 1 | 64 × 48, reversed bool, variable counts | 5,932.4 | 2,599.8 | 2.28× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 627.8 | 274.9 | 2.28× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, column-major output | 207.1 | 90.5 | 2.29× faster |
| Strided predicates: isinf | 256 × 128, float64, fully reversed | 4,381.8 | 1,914.6 | 2.29× faster |
| rint | 1,024 elements | 384.6 | 168.0 | 2.29× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,754.5 | 3,824.0 | 2.29× faster |
| Output reuse: greater equal | 512 × 3, float64 | 474.0 | 207.0 | 2.29× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 596.9 | 260.6 | 2.29× faster |
| atleast 2d | 1,024 elements | 333.5 | 145.6 | 2.29× faster |
| integer operator.remainder | 3 elements, int64 | 239.9 | 104.6 | 2.29× faster |
| Strided predicates: isfinite | 256 × 128, float64, fully reversed | 4,324.9 | 1,885.4 | 2.29× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 331.8 | 144.6 | 2.29× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 493.9 | 215.0 | 2.30× faster |
| Arguments: reshape copy | 512 × 3, float64 | 936.6 | 407.3 | 2.30× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,314.0 | 1,006.1 | 2.30× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,314.0 | 1,005.9 | 2.30× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,314.5 | 1,005.9 | 2.30× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,315.0 | 1,006.1 | 2.30× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,315.0 | 1,006.0 | 2.30× faster |
| Output reuse: floor divide | 8 × 3, float64 | 377.2 | 163.9 | 2.30× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,315.0 | 1,005.9 | 2.30× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,804.5 | 3,823.9 | 2.30× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 459.1 | 199.3 | 2.30× faster |
| 2D vector negation | pre-existing rows | 202.9 | 87.9 | 2.31× faster |
| Output reuse: nanmax across strided rows | 512 × 64, float64, step 2 | 13,838.2 | 5,994.4 | 2.31× faster |
| Output reuse: logical xor | 16 × 8, float64, column-major input and output | 413.5 | 179.1 | 2.31× faster |
| atleast 2d | 3 elements | 331.7 | 143.6 | 2.31× faster |
| result type | 3 elements | 143.7 | 62.2 | 2.31× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 549.1 | 237.5 | 2.31× faster |
| Output reuse: bitwise or | 128 × 256, int64, column-major input and output | 7,511.1 | 3,248.7 | 2.31× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 466.3 | 201.6 | 2.31× faster |
| operator.left shift | 1,024 elements | 506.1 | 218.7 | 2.31× faster |
| Output reuse: isinf | 512 × 3, float64 | 341.6 | 147.6 | 2.31× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 627.0 | 270.9 | 2.31× faster |
| Output reuse: subtract | 512 × 3, float64 | 496.1 | 214.1 | 2.32× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 694.3 | 299.6 | 2.32× faster |
| integer operator.add | 1,024 elements, int64 | 443.9 | 191.5 | 2.32× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 463.9 | 200.1 | 2.32× faster |
| Output reuse: positive | 4 × 512 × 8, reversed float64 input and stepped output | 11,022.3 | 4,749.7 | 2.32× faster |
| Column-major output: logical or | 128 × 256, float64, transposed | 14,343.3 | 6,175.9 | 2.32× faster |
| Arguments: tobytes order | 512 × 3, float64 | 733.0 | 315.6 | 2.32× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 596.9 | 256.7 | 2.33× faster |
| Strided predicates: isinf | 16 × 8, float64, transposed, column-major output | 209.3 | 90.0 | 2.33× faster |
| add | 3 elements | 214.8 | 92.3 | 2.33× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,113.1 | 905.5 | 2.33× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,452.6 | 3,622.0 | 2.33× faster |
| frombuffer | 1,024 elements | 204.7 | 87.7 | 2.33× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 467.9 | 200.4 | 2.33× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 466.3 | 199.3 | 2.34× faster |
| greater | 3 elements | 226.4 | 96.7 | 2.34× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 576.0 | 245.9 | 2.34× faster |
| Column-major output: subtract | 128 × 256, float64, transposed | 7,501.4 | 3,199.0 | 2.34× faster |
| Output reuse: positive | 4 × 4 × 8, reversed float64 input and stepped output | 437.4 | 186.5 | 2.35× faster |
| Output reuse: logical or | 128 × 256, float64, column-major input and output | 14,046.1 | 5,988.4 | 2.35× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 585.7 | 249.7 | 2.35× faster |
| result type | 1,024 elements | 147.8 | 63.0 | 2.35× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,691.8 | 1,146.8 | 2.35× faster |
| Output reuse: add | 32,768 elements, packed float64 | 7,159.5 | 3,050.1 | 2.35× faster |
| Output reuse: multiply | 128 × 256, float64, column-major input and output | 7,452.7 | 3,174.2 | 2.35× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 634.8 | 270.2 | 2.35× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 949.3 | 404.0 | 2.35× faster |
| copysign | 1,024 elements | 672.3 | 286.1 | 2.35× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 552.7 | 235.2 | 2.35× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 468.6 | 199.3 | 2.35× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 463.9 | 197.3 | 2.35× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 571.0 | 242.8 | 2.35× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,069.0 | 879.7 | 2.35× faster |
| Output reuse: not equal | 128 × 256, float64, column-major input and output | 5,339.1 | 2,269.0 | 2.35× faster |
| divmod | 1,024 elements | 4,594.3 | 1,951.2 | 2.35× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 548.2 | 232.8 | 2.35× faster |
| multiply | 3 elements | 212.1 | 90.0 | 2.36× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,321.0 | 1,409.0 | 2.36× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,319.9 | 1,407.9 | 2.36× faster |
| argsort | 256 × 64, int64, wide range, strided axis 0 | 307,862.7 | 130,534.8 | 2.36× faster |
| integer positive | 1,024 elements, int64 | 393.7 | 166.9 | 2.36× faster |
| frombuffer | 3 elements | 205.8 | 87.2 | 2.36× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,616.0 | 1,107.0 | 2.36× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,616.0 | 1,107.0 | 2.36× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,616.0 | 1,107.0 | 2.36× faster |
| Output reuse: bitwise xor | 128 × 256, int64, column-major input and output | 7,418.3 | 3,139.1 | 2.36× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,616.1 | 1,107.0 | 2.36× faster |
| mod | 3 elements | 230.5 | 97.5 | 2.36× faster |
| column stack | 3 elements | 1,001.1 | 423.4 | 2.36× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,805.0 | 3,723.0 | 2.37× faster |
| Column-major output: sqrt | 128 × 256, float64, transposed | 9,284.2 | 3,925.6 | 2.37× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 9,760.0 | 4,126.0 | 2.37× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 9,761.0 | 4,126.0 | 2.37× faster |
| absolute | 3 elements | 190.3 | 80.3 | 2.37× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,425.0 | 2,711.0 | 2.37× faster |
| integer power | 3 elements, int64 | 205.1 | 86.5 | 2.37× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 579.5 | 244.3 | 2.37× faster |
| Output reuse: multiply | 512 × 3, float64 | 507.6 | 213.8 | 2.37× faster |
| argsort | 256 × 64, finite float64, strided axis 0 | 407,696.4 | 171,661.6 | 2.38× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,354.0 | 570.1 | 2.38× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,907.0 | 802.9 | 2.38× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,912.0 | 805.0 | 2.38× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,912.0 | 805.0 | 2.38× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,912.0 | 805.0 | 2.38× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,912.0 | 805.0 | 2.38× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,912.0 | 805.0 | 2.38× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,912.0 | 805.0 | 2.38× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,912.0 | 805.0 | 2.38× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,912.0 | 805.0 | 2.38× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,912.0 | 805.0 | 2.38× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,912.0 | 805.0 | 2.38× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,912.0 | 805.0 | 2.38× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,912.0 | 805.0 | 2.38× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,912.0 | 805.0 | 2.38× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,912.0 | 805.0 | 2.38× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,912.0 | 805.0 | 2.38× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,912.0 | 805.0 | 2.38× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,912.0 | 805.0 | 2.38× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,912.0 | 805.0 | 2.38× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,912.0 | 805.0 | 2.38× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,912.0 | 805.0 | 2.38× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,912.0 | 805.0 | 2.38× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,912.0 | 805.0 | 2.38× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,912.0 | 805.0 | 2.38× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,912.0 | 804.9 | 2.38× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,912.0 | 804.9 | 2.38× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,907.5 | 803.0 | 2.38× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,907.5 | 802.9 | 2.38× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,908.0 | 803.0 | 2.38× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,908.0 | 803.0 | 2.38× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,908.0 | 803.0 | 2.38× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,908.0 | 803.0 | 2.38× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,908.0 | 802.9 | 2.38× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,912.0 | 804.5 | 2.38× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,912.0 | 804.4 | 2.38× faster |
| logical or | 3 elements | 226.4 | 95.1 | 2.38× faster |
| unravel index | 3 elements | 491.4 | 206.3 | 2.38× faster |
| floor | 3 elements | 186.8 | 78.4 | 2.38× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,119.9 | 1,308.0 | 2.39× faster |
| integer pow | 3 elements, int64 | 210.6 | 88.2 | 2.39× faster |
| negative | 3 elements | 217.3 | 91.0 | 2.39× faster |
| reshape | 1,024 elements | 463.7 | 194.1 | 2.39× faster |
| Array protocol: pickle | 3 int64 elements | 3,571.8 | 1,494.3 | 2.39× faster |
| Column-major output: greater | 128 × 256, float64, transposed | 5,451.0 | 2,277.6 | 2.39× faster |
| Output reuse: divide | 128 × 256, float64, column-major input and output | 7,459.2 | 3,116.5 | 2.39× faster |
| integer absolute | 1,024 elements, int64 | 401.1 | 167.5 | 2.39× faster |
| 2D vector component-wise division | pre-existing rows | 253.5 | 105.8 | 2.40× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,061.5 | 860.3 | 2.40× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 525.9 | 219.3 | 2.40× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,019.0 | 1,258.0 | 2.40× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,414.5 | 1,006.1 | 2.40× faster |
| Column-major output: not equal | 128 × 256, float64, transposed | 5,521.3 | 2,300.3 | 2.40× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,415.0 | 1,006.1 | 2.40× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,378.9 | 991.0 | 2.40× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,415.0 | 1,005.9 | 2.40× faster |
| Output reuse: sqrt | 4 × 4 × 8, stepped int64 input and float64 output | 549.6 | 228.7 | 2.40× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 463.9 | 193.0 | 2.40× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,209.7 | 919.2 | 2.40× faster |
| arange | 3 elements | 250.1 | 104.0 | 2.40× faster |
| Output reuse: invert | 4 × 4 × 8, reversed int64 input and stepped output | 518.9 | 215.7 | 2.41× faster |
| Output reuse: less | 128 × 256, float64, column-major input and output | 5,420.3 | 2,251.5 | 2.41× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 460.8 | 191.4 | 2.41× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,666.0 | 1,107.0 | 2.41× faster |
| fmax | 3 elements | 244.7 | 101.6 | 2.41× faster |
| Column-major output: logical and | 128 × 256, float64, transposed | 14,736.2 | 6,118.0 | 2.41× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,666.5 | 1,107.0 | 2.41× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 1,447.4 | 600.8 | 2.41× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 563.6 | 233.9 | 2.41× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 9,459.0 | 3,924.0 | 2.41× faster |
| copysign | 3 elements | 239.9 | 99.5 | 2.41× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 512.5 | 212.3 | 2.41× faster |
| integer operator.negative | 3 elements, int64 | 213.0 | 88.2 | 2.41× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 2,137.4 | 884.2 | 2.42× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,200.7 | 910.1 | 2.42× faster |
| 2D vector addition | pre-existing rows | 219.1 | 90.6 | 2.42× faster |
| Strided predicates: contains | 4 × 32 × 32, float64, absent value, reversed batches, stepped last axis | 2,765.3 | 1,143.4 | 2.42× faster |
| 2D tile | 48 × 64, reps (2, 3) | 5,213.4 | 2,155.4 | 2.42× faster |
| searchsorted | 1,024 elements | 7,834.8 | 3,237.1 | 2.42× faster |
| Truth queries: nonzero | 3 × 6 × 4, float64, reversed batches, stepped last axis | 851.6 | 351.5 | 2.42× faster |
| integer operator.invert | 3 elements, int64 | 216.9 | 89.5 | 2.42× faster |
| fmin | 3 elements | 244.4 | 100.8 | 2.42× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 1,875.8 | 773.5 | 2.43× faster |
| Typed indices: unravel index | 32 indices, strided int64 matrix, C order | 639.8 | 263.7 | 2.43× faster |
| sum | 4 × 32 × 8 × 8, int64, strided axes (0, 2) | 13,338.2 | 5,496.5 | 2.43× faster |
| 3D vector addition | pre-existing rows | 221.2 | 91.1 | 2.43× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,553.0 | 3,521.4 | 2.43× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 358.8 | 147.7 | 2.43× faster |
| linalg.norm | 24 × 18, float64, ord='nuc' | 18,965.2 | 7,805.2 | 2.43× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 525.9 | 216.2 | 2.43× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 619.8 | 254.7 | 2.43× faster |
| bitwise not | 1,024 elements | 393.3 | 161.6 | 2.43× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 1,880.1 | 771.9 | 2.44× faster |
| nanmax | 1,024 elements, finite/NaN | 1,669.5 | 685.2 | 2.44× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,961.9 | 805.0 | 2.44× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,961.9 | 805.0 | 2.44× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,962.0 | 805.0 | 2.44× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,962.0 | 805.0 | 2.44× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,962.0 | 805.0 | 2.44× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,962.0 | 805.0 | 2.44× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,962.0 | 805.0 | 2.44× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,962.0 | 805.0 | 2.44× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 478.0 | 196.1 | 2.44× faster |
| integer floor divide | 1,024 elements, int64 | 1,034.1 | 424.2 | 2.44× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,958.0 | 803.0 | 2.44× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,123.2 | 870.6 | 2.44× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 360.3 | 147.7 | 2.44× faster |
| Strided predicates: isnan | 256 × 128, float64, fully reversed | 4,470.5 | 1,832.0 | 2.44× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 544.4 | 222.9 | 2.44× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,603.0 | 3,522.0 | 2.44× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 567.9 | 232.4 | 2.44× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,855.0 | 3,623.0 | 2.44× faster |
| Column-major output: equal | 128 × 256, float64, transposed | 5,447.6 | 2,226.0 | 2.45× faster |
| Column-major output: less | 128 × 256, float64, transposed | 5,408.5 | 2,209.6 | 2.45× faster |
| Column-major output: greater equal | 128 × 256, float64, transposed | 5,475.0 | 2,236.4 | 2.45× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 9,609.0 | 3,924.0 | 2.45× faster |
| Array method: prod | 3 elements | 424.5 | 173.3 | 2.45× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,710.0 | 1,105.0 | 2.45× faster |
| Output reuse: signbit | 512 × 3, float64 | 304.7 | 124.2 | 2.45× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,716.5 | 1,107.0 | 2.45× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,717.0 | 1,107.0 | 2.45× faster |
| floor divide | 3 elements | 233.2 | 95.0 | 2.45× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,711.0 | 1,104.1 | 2.46× faster |
| bitwise invert | 1,024 elements | 392.4 | 159.8 | 2.46× faster |
| ceil | 3 elements | 190.1 | 77.4 | 2.46× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 527.5 | 214.6 | 2.46× faster |
| integer divmod | 3 elements, int64 | 561.6 | 228.4 | 2.46× faster |
| subtract | 3 elements | 224.2 | 91.1 | 2.46× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,220.0 | 1,308.0 | 2.46× faster |
| Column-major output: bitwise xor | 128 × 256, int64, transposed | 7,480.3 | 3,036.3 | 2.46× faster |
| Typed indices: repeat | 1,024 indices, int64 vector, strided int64 counts | 2,994.3 | 1,215.3 | 2.46× faster |
| integer operator.positive | 3 elements, int64 | 212.2 | 86.1 | 2.46× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 527.1 | 213.8 | 2.47× faster |
| integer operator.absolute | 3 elements, int64 | 213.1 | 86.4 | 2.47× faster |
| integer equal | 3 elements, int64 | 213.7 | 86.6 | 2.47× faster |
| interp | 16 × 16, strided float64 queries, 128 samples | 3,032.5 | 1,228.3 | 2.47× faster |
| copy | 1,024 elements | 408.4 | 165.4 | 2.47× faster |
| sum method: out | 8 × 4 × 3, float64 | 898.8 | 363.6 | 2.47× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,272.0 | 918.8 | 2.47× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 9,459.0 | 3,824.0 | 2.47× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 770.9 | 311.6 | 2.47× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 534.9 | 216.2 | 2.47× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 9,710.0 | 3,924.0 | 2.47× faster |
| Output reuse: not equal | 512 × 3, float64 | 517.0 | 208.7 | 2.48× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 541.6 | 218.5 | 2.48× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 1,912.4 | 771.5 | 2.48× faster |
| unravel index | 1,024 elements | 1,814.6 | 732.0 | 2.48× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,225.1 | 2,510.0 | 2.48× faster |
| around.decimals | 3 elements | 1,467.8 | 591.8 | 2.48× faster |
| Typed indices: unravel index | 1,024 indices, strided int64 matrix, C order | 3,536.4 | 1,425.6 | 2.48× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 4,552.1 | 1,831.0 | 2.49× faster |
| operator.floordiv | 1,024 elements | 1,217.1 | 489.5 | 2.49× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 469.3 | 188.7 | 2.49× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,055.7 | 825.8 | 2.49× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 559.7 | 224.8 | 2.49× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 2,585.9 | 1,038.4 | 2.49× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 531.7 | 213.5 | 2.49× faster |
| bincount | 64 × 64, flattened, stepped float64 weights | 6,942.8 | 2,784.5 | 2.49× faster |
| Typed indices: take | 32 indices, int64 matrix, reversed 3D int64 indices | 741.3 | 297.3 | 2.49× faster |
| integer operator.absolute | 1,024 elements, int64 | 421.8 | 169.1 | 2.49× faster |
| linalg.norm | 32 × 64, float64, ord=2.5 | 14,884.4 | 5,957.0 | 2.50× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,019.0 | 1,208.0 | 2.50× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,019.0 | 1,208.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,011.9 | 805.0 | 2.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,012.0 | 805.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,012.0 | 805.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,012.0 | 805.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,012.0 | 805.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,012.0 | 805.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,012.0 | 805.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,012.0 | 805.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,012.0 | 805.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,012.0 | 805.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,012.0 | 805.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,012.0 | 805.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,012.0 | 805.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,012.0 | 805.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,012.0 | 805.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,012.0 | 805.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,012.0 | 805.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,012.0 | 805.0 | 2.50× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,012.0 | 805.0 | 2.50× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,012.0 | 805.0 | 2.50× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,012.0 | 805.0 | 2.50× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,012.0 | 805.0 | 2.50× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,012.0 | 805.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,012.0 | 804.9 | 2.50× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,007.5 | 803.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,012.5 | 805.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,012.5 | 805.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,012.5 | 805.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,012.5 | 805.0 | 2.50× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,553.0 | 3,421.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,007.5 | 802.9 | 2.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,012.9 | 805.0 | 2.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,012.9 | 805.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,012.9 | 805.0 | 2.50× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,012.9 | 805.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,007.9 | 803.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,007.9 | 803.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,007.9 | 803.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,013.0 | 805.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,008.0 | 803.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,008.0 | 803.0 | 2.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,012.9 | 804.9 | 2.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,012.0 | 804.5 | 2.50× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,008.0 | 802.9 | 2.50× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,516.0 | 1,006.0 | 2.50× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,516.0 | 1,005.9 | 2.50× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 336.4 | 134.4 | 2.50× faster |
| Output reuse: concatenate | 8 × 3, float64 | 434.6 | 173.6 | 2.50× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 536.4 | 214.2 | 2.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 585.3 | 233.5 | 2.51× faster |
| integer less | 3 elements, int64 | 218.6 | 87.2 | 2.51× faster |
| integer not equal | 3 elements, int64 | 218.1 | 87.0 | 2.51× faster |
| Output reuse: remainder | 8 × 3, float64 | 366.3 | 146.1 | 2.51× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,049.4 | 816.4 | 2.51× faster |
| Typed indices: take | 1,024 indices, transposed int64 matrix, wrap mode | 86,310.4 | 34,360.8 | 2.51× faster |
| Arguments: full like shape | 512 × 3, float64 | 997.7 | 397.0 | 2.51× faster |
| round.decimals | 3 elements | 1,424.4 | 566.7 | 2.51× faster |
| around.decimals | 1,024 elements | 1,989.0 | 790.9 | 2.51× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 1,875.3 | 745.2 | 2.52× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,773.4 | 1,101.7 | 2.52× faster |
| Output reuse: greater equal | 128 × 256, float64, column-major input and output | 5,315.9 | 2,111.0 | 2.52× faster |
| integer operator.positive | 1,024 elements, int64 | 414.5 | 164.6 | 2.52× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 630.9 | 250.5 | 2.52× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 580.7 | 230.4 | 2.52× faster |
| integer greater | 3 elements, int64 | 220.7 | 87.5 | 2.52× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 547.5 | 217.0 | 2.52× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 9,660.0 | 3,823.5 | 2.53× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 529.3 | 209.5 | 2.53× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,483.0 | 5,333.0 | 2.53× faster |
| Output reuse: greater | 128 × 256, float64, column-major input and output | 5,383.3 | 2,129.1 | 2.53× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,424.0 | 958.6 | 2.53× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 552.6 | 218.5 | 2.53× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 558.9 | 220.9 | 2.53× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 480.5 | 189.8 | 2.53× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,911.9 | 755.0 | 2.53× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,912.0 | 755.0 | 2.53× faster |
| invert | 1,024 elements | 458.2 | 180.9 | 2.53× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 534.8 | 211.1 | 2.53× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,907.9 | 753.0 | 2.53× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 621.8 | 245.3 | 2.53× faster |
| integer greater equal | 3 elements, int64 | 221.8 | 87.5 | 2.53× faster |
| integer less equal | 3 elements, int64 | 220.3 | 86.9 | 2.54× faster |
| sum | 4 × 4 × 8 × 8, bool, strided axes (0, 2) | 2,933.9 | 1,156.8 | 2.54× faster |
| logical or | 1,024 elements | 709.7 | 279.7 | 2.54× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 631.7 | 248.9 | 2.54× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 9,962.0 | 3,925.1 | 2.54× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,320.0 | 1,308.0 | 2.54× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 365.0 | 143.8 | 2.54× faster |
| Output reuse: logical not | 8 × 3, float64 | 184.8 | 72.8 | 2.54× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,007.8 | 397.0 | 2.54× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,320.5 | 1,308.0 | 2.54× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 484.0 | 190.6 | 2.54× faster |
| logical and | 1,024 elements | 734.7 | 289.3 | 2.54× faster |
| nanmin | 1,024 elements, finite/NaN | 1,650.5 | 649.9 | 2.54× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 557.0 | 219.3 | 2.54× faster |
| round.decimals | 1,024 elements | 1,975.3 | 776.7 | 2.54× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 571.0 | 224.5 | 2.54× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.9 | 825.8 | 2.54× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,226.0 | 1,660.0 | 2.55× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 382.0 | 150.0 | 2.55× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 382.0 | 150.0 | 2.55× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 987.5 | 386.9 | 2.55× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 341.0 | 133.6 | 2.55× faster |
| full | 1,024 elements | 622.7 | 243.8 | 2.55× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 558.1 | 218.5 | 2.55× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,314.0 | 905.9 | 2.55× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,314.6 | 906.1 | 2.55× faster |
| diag | 32 elements | 852.9 | 333.8 | 2.56× faster |
| Output reuse: invert | 4 × 4 × 8, reversed bool input and stepped output | 422.4 | 165.3 | 2.56× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 575.8 | 225.3 | 2.56× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 4,553.0 | 1,781.0 | 2.56× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 483.6 | 189.0 | 2.56× faster |
| Output reuse: minimum | 512 × 3, float64 | 668.5 | 261.2 | 2.56× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 1,893.3 | 739.7 | 2.56× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,058.0 | 803.0 | 2.56× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,058.0 | 803.0 | 2.56× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 10,062.0 | 3,924.0 | 2.56× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 10,968.0 | 4,276.5 | 2.56× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,157.9 | 841.1 | 2.57× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 1,991.6 | 776.2 | 2.57× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 533.6 | 207.9 | 2.57× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 541.2 | 210.7 | 2.57× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 552.6 | 215.0 | 2.57× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 627.8 | 244.2 | 2.57× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 10,867.0 | 4,226.5 | 2.57× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,716.6 | 1,056.5 | 2.57× faster |
| remainder | 3 elements | 226.6 | 88.1 | 2.57× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,811.0 | 704.0 | 2.57× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,811.0 | 704.0 | 2.57× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,811.5 | 704.0 | 2.57× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,812.0 | 704.0 | 2.57× faster |
| equal | 3 elements | 227.6 | 88.4 | 2.57× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 1,890.6 | 734.2 | 2.58× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 2,342.4 | 908.9 | 2.58× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 1,478.7 | 573.7 | 2.58× faster |
| integer operator.invert | 1,024 elements, int64 | 423.3 | 164.2 | 2.58× faster |
| integer divmod | 1,024 elements, int64 | 1,663.4 | 645.1 | 2.58× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,931.0 | 1,912.0 | 2.58× faster |
| Output reuse: absolute | 4 × 512 × 8, reversed int64 input and stepped output | 12,823.4 | 4,970.1 | 2.58× faster |
| shape | 1,024 elements | 157.4 | 61.0 | 2.58× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 584.5 | 226.5 | 2.58× faster |
| 2D vector component-wise multiplication | pre-existing rows | 234.1 | 90.7 | 2.58× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,119.0 | 1,208.0 | 2.58× faster |
| bitwise xor | 3 elements | 214.6 | 83.1 | 2.58× faster |
| not equal | 3 elements | 227.5 | 88.0 | 2.59× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 1,916.5 | 741.3 | 2.59× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 549.9 | 212.6 | 2.59× faster |
| Arguments: bincount weights | 512 elements | 845.0 | 325.7 | 2.59× faster |
| shape | 3 elements | 158.4 | 61.0 | 2.60× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,962.0 | 755.0 | 2.60× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,609.9 | 1,004.1 | 2.60× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,610.0 | 1,004.1 | 2.60× faster |
| diag | 3 elements | 640.3 | 246.3 | 2.60× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,616.0 | 1,006.1 | 2.60× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 1,925.6 | 740.5 | 2.60× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 476.4 | 183.2 | 2.60× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 518.8 | 199.5 | 2.60× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,616.5 | 1,006.1 | 2.60× faster |
| Output reuse: maximum | 512 × 3, float64 | 675.3 | 259.6 | 2.60× faster |
| where(condition): 2d | 512 × 2 | 3,600.2 | 1,383.6 | 2.60× faster |
| operator.divmod | 1,024 elements | 1,727.9 | 663.9 | 2.60× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 552.1 | 211.9 | 2.61× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 9,961.4 | 3,823.0 | 2.61× faster |
| bool | scalar 3 | 169.2 | 64.9 | 2.61× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,179.9 | 836.0 | 2.61× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 9,710.0 | 3,723.0 | 2.61× faster |
| bool | scalar 1,024 | 169.5 | 64.9 | 2.61× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 537.2 | 205.6 | 2.61× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,365.0 | 1,287.0 | 2.61× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 2,370.8 | 906.6 | 2.62× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,421.0 | 1,308.0 | 2.62× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,421.0 | 1,308.0 | 2.62× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,421.0 | 1,307.9 | 2.62× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,421.0 | 1,307.9 | 2.62× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 563.6 | 215.4 | 2.62× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 2,266.7 | 866.3 | 2.62× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,021.1 | 771.9 | 2.62× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,182.1 | 5,031.5 | 2.62× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 539.7 | 205.9 | 2.62× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 11,241.7 | 4,288.4 | 2.62× faster |
| bitwise and | 3 elements | 217.1 | 82.8 | 2.62× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 10,817.0 | 4,125.5 | 2.62× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 628.1 | 239.4 | 2.62× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 10,565.0 | 4,025.1 | 2.62× faster |
| integer absolute | 3 elements, int64 | 217.6 | 82.9 | 2.62× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,113.1 | 805.0 | 2.62× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,113.1 | 805.0 | 2.62× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,113.1 | 805.0 | 2.62× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 10,565.6 | 4,024.9 | 2.63× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,108.0 | 803.0 | 2.63× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,108.5 | 803.0 | 2.63× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 10,062.0 | 3,824.0 | 2.63× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 541.1 | 205.6 | 2.63× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 769.3 | 292.3 | 2.63× faster |
| left shift | 3 elements | 220.3 | 83.7 | 2.63× faster |
| integer multiply | 3 elements, int64 | 215.6 | 81.9 | 2.63× faster |
| Output reuse: absolute | 4 × 4 × 8, reversed int64 input and stepped output | 451.6 | 171.5 | 2.63× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 486.6 | 184.7 | 2.63× faster |
| less equal | 3 elements | 235.4 | 89.3 | 2.64× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 11,302.4 | 4,278.2 | 2.64× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,861.0 | 704.0 | 2.64× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,723.0 | 1,408.0 | 2.64× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 589.4 | 222.9 | 2.64× faster |
| nonzero | 3 elements | 352.5 | 133.2 | 2.65× faster |
| Output reuse: vecdot | 512 × 3, float64 | 2,295.0 | 867.2 | 2.65× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,330.0 | 880.4 | 2.65× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 11,459.2 | 4,328.8 | 2.65× faster |
| diagonal | 32 × 32 | 433.2 | 163.6 | 2.65× faster |
| integer subtract | 3 elements, int64 | 214.5 | 81.0 | 2.65× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 10,666.0 | 4,025.1 | 2.65× faster |
| Output reuse: divmod | 512 × 3, float64 | 6,541.1 | 2,464.9 | 2.65× faster |
| sum | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 14,037.8 | 5,288.4 | 2.65× faster |
| Output reuse: nanmax along axis 0 | 512 × 64, float64, finite/NaN | 10,774.0 | 4,058.3 | 2.65× faster |
| diagonal | 1 × 3 | 432.7 | 162.9 | 2.66× faster |
| right shift | 3 elements | 222.7 | 83.8 | 2.66× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 647.8 | 243.4 | 2.66× faster |
| Output reuse: sqrt | 8 × 3, float64 | 175.4 | 65.9 | 2.66× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 10,716.0 | 4,024.9 | 2.66× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 309.4 | 116.2 | 2.66× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,007.9 | 753.0 | 2.67× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,065.5 | 774.4 | 2.67× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 1,965.8 | 736.7 | 2.67× faster |
| transpose | 16 × 64 | 271.8 | 101.7 | 2.67× faster |
| less | 3 elements | 231.5 | 86.6 | 2.67× faster |
| Output reuse: square | 8 × 3, float64 | 180.5 | 67.5 | 2.67× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 10,364.0 | 3,874.0 | 2.68× faster |
| vector norm: ord=0, axis=0 | 512 elements | 1,617.6 | 602.9 | 2.68× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 560.0 | 208.7 | 2.68× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 655.3 | 244.2 | 2.68× faster |
| Array protocol: unpickle | 3 int64 elements | 2,495.8 | 929.9 | 2.68× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 10,264.0 | 3,824.0 | 2.68× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 10,264.0 | 3,824.0 | 2.68× faster |
| reshape | 3 elements | 461.9 | 171.9 | 2.69× faster |
| Arguments: unique equal nan | 512 elements | 6,164.4 | 2,290.6 | 2.69× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 10,565.0 | 3,924.0 | 2.69× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 10,565.6 | 3,924.0 | 2.69× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 560.0 | 207.9 | 2.69× faster |
| transpose | 1 × 3 | 275.3 | 102.2 | 2.69× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,238.5 | 2,314.1 | 2.70× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,238.9 | 2,314.0 | 2.70× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,710.4 | 1,004.1 | 2.70× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,711.0 | 1,004.0 | 2.70× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,711.0 | 1,004.0 | 2.70× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,711.0 | 1,004.0 | 2.70× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,711.0 | 1,004.0 | 2.70× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,717.0 | 1,006.1 | 2.70× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,717.0 | 1,006.1 | 2.70× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,717.0 | 1,005.9 | 2.70× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,717.0 | 1,005.9 | 2.70× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 560.0 | 207.1 | 2.70× faster |
| Output reuse: sign | 8 × 3, float64 | 188.6 | 69.7 | 2.71× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 984.7 | 363.6 | 2.71× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,909.5 | 705.0 | 2.71× faster |
| Output reuse: nanmin along axis 0 | 512 × 64, float64, finite/NaN | 10,842.4 | 4,001.8 | 2.71× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 553.2 | 204.1 | 2.71× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,911.5 | 705.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,911.9 | 705.0 | 2.71× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,911.9 | 705.0 | 2.71× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,911.5 | 704.5 | 2.71× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,912.0 | 704.5 | 2.71× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,912.0 | 704.5 | 2.71× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,908.0 | 703.0 | 2.71× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,911.1 | 704.1 | 2.71× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,911.5 | 704.1 | 2.71× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,823.0 | 1,408.0 | 2.72× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,911.9 | 704.1 | 2.72× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,912.0 | 704.1 | 2.72× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,912.0 | 704.1 | 2.72× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,912.0 | 704.1 | 2.72× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,912.0 | 704.1 | 2.72× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,911.9 | 704.0 | 2.72× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,912.0 | 704.0 | 2.72× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,912.0 | 704.0 | 2.72× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,912.0 | 704.0 | 2.72× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,912.0 | 704.0 | 2.72× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,912.0 | 704.0 | 2.72× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,912.0 | 704.0 | 2.72× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,912.0 | 704.0 | 2.72× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 692.8 | 254.4 | 2.72× faster |
| Array protocol: repr | 1,024 int64 elements | 14,722.9 | 5,404.4 | 2.72× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 10,565.0 | 3,874.0 | 2.73× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,019.0 | 1,107.0 | 2.73× faster |
| linspace: dtype=float64 | 512 samples | 2,837.8 | 1,040.2 | 2.73× faster |
| Array method: max | 3 elements | 326.5 | 119.5 | 2.73× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 2,305.7 | 843.6 | 2.73× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 559.2 | 204.4 | 2.74× faster |
| integer operator.add | 3 elements, int64 | 236.4 | 86.4 | 2.74× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,042.0 | 380.2 | 2.74× faster |
| Output reuse: invert | 512 × 3, int64 | 434.1 | 158.1 | 2.75× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 606.2 | 220.6 | 2.75× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,213.5 | 805.0 | 2.75× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,214.0 | 805.0 | 2.75× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,214.0 | 805.0 | 2.75× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,214.0 | 805.0 | 2.75× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,534.0 | 2,012.0 | 2.75× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 566.5 | 205.9 | 2.75× faster |
| mean | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 15,364.9 | 5,567.2 | 2.76× faster |
| Array method: min | 3 elements | 327.6 | 118.5 | 2.76× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 14,239.9 | 5,150.0 | 2.77× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,623.0 | 1,307.9 | 2.77× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,623.0 | 1,307.9 | 2.77× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 10,314.0 | 3,723.0 | 2.77× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 658.0 | 237.4 | 2.77× faster |
| Output reuse: floor divide | 512 × 3, float64 | 6,350.6 | 2,291.0 | 2.77× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,069.0 | 1,107.0 | 2.77× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,138.0 | 2,214.0 | 2.77× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 567.9 | 204.8 | 2.77× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 14,442.0 | 5,201.0 | 2.78× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 606.0 | 218.1 | 2.78× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 606.2 | 218.1 | 2.78× faster |
| variable-count repeat | 512 elements, int64, contiguous | 8,936.0 | 3,212.9 | 2.78× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,053.3 | 738.2 | 2.78× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 563.2 | 202.4 | 2.78× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 572.6 | 205.6 | 2.79× faster |
| copy | 3 elements | 275.5 | 98.9 | 2.79× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,962.0 | 704.1 | 2.79× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,553.5 | 915.6 | 2.79× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 1,483.8 | 532.0 | 2.79× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,371.0 | 1,208.0 | 2.79× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,068.2 | 740.9 | 2.79× faster |
| Strided predicates: isnan | 4 × 8 × 4, float64, reversed batches, stepped last axis | 412.9 | 147.9 | 2.79× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 416.8 | 149.2 | 2.79× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,409.4 | 862.4 | 2.79× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,100.8 | 393.9 | 2.79× faster |
| full like | 1,024 elements | 741.9 | 265.3 | 2.80× faster |
| floor divide | 1,024 elements | 4,289.1 | 1,529.3 | 2.80× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,490.0 | 2,314.0 | 2.80× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,936.9 | 2,113.5 | 2.81× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,936.0 | 2,113.1 | 2.81× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,936.5 | 2,113.1 | 2.81× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,936.9 | 2,113.1 | 2.81× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 329.6 | 117.1 | 2.81× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 665.6 | 236.3 | 2.82× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,119.0 | 1,107.0 | 2.82× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,119.0 | 1,107.0 | 2.82× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,119.0 | 1,107.0 | 2.82× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,119.0 | 1,107.0 | 2.82× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,119.5 | 1,107.0 | 2.82× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,119.9 | 1,107.0 | 2.82× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,120.0 | 1,107.0 | 2.82× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,119.0 | 1,106.5 | 2.82× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 627.3 | 222.5 | 2.82× faster |
| sort | 3 elements, non-monotonic | 539.7 | 191.3 | 2.82× faster |
| eye | 32 × 32 | 894.7 | 316.7 | 2.83× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,540.0 | 2,314.0 | 2.83× faster |
| variable-count repeat | 512 elements, float64, contiguous | 9,086.0 | 3,212.9 | 2.83× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 2,081.2 | 735.8 | 2.83× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 10,816.4 | 3,824.0 | 2.83× faster |
| ones | 1,024 elements | 681.8 | 241.0 | 2.83× faster |
| integer operator.not equal | 3 elements, int64 | 238.3 | 84.2 | 2.83× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,201.9 | 777.5 | 2.83× faster |
| 3D vector component-wise multiplication | pre-existing rows | 259.0 | 91.4 | 2.83× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,566.0 | 905.0 | 2.84× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 2,112.3 | 744.8 | 2.84× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 10,565.0 | 3,723.1 | 2.84× faster |
| Typed indices: take | 1,024 indices, int64 matrix, reversed 3D int64 indices | 1,946.4 | 685.7 | 2.84× faster |
| Output reuse: isnan | 8 × 3, float64 | 183.8 | 64.7 | 2.84× faster |
| integer operator.greater equal | 3 elements, int64 | 237.3 | 83.5 | 2.84× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,191.7 | 770.4 | 2.84× faster |
| integer operator.equal | 3 elements, int64 | 237.3 | 83.4 | 2.85× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 3,662.0 | 1,287.0 | 2.85× faster |
| integer operator.less equal | 3 elements, int64 | 239.6 | 84.2 | 2.85× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,723.0 | 1,308.0 | 2.85× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,723.0 | 1,307.9 | 2.85× faster |
| variable-count repeat | 512 elements, float64, reversed | 9,437.0 | 3,313.1 | 2.85× faster |
| variable-count repeat | 512 elements, int64, reversed | 9,437.0 | 3,313.1 | 2.85× faster |
| Output reuse: signbit | 8 × 3, float64 | 178.4 | 62.6 | 2.85× faster |
| Output reuse: invert | 8 × 3, int64 | 179.3 | 62.9 | 2.85× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,160.0 | 406.5 | 2.85× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,012.0 | 705.0 | 2.85× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,012.9 | 705.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,012.0 | 704.5 | 2.86× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,007.9 | 703.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,012.0 | 704.1 | 2.86× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,012.0 | 704.1 | 2.86× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,038.0 | 2,112.9 | 2.86× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,012.0 | 704.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,012.0 | 704.0 | 2.86× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,169.5 | 1,107.0 | 2.86× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,339.0 | 2,214.0 | 2.86× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,170.0 | 1,107.0 | 2.86× faster |
| Output reuse: floor | 8 × 3, float64 | 180.7 | 63.1 | 2.86× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,327.0 | 1,509.0 | 2.87× faster |
| Output reuse: isinf | 8 × 3, float64 | 183.3 | 63.9 | 2.87× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,641.0 | 2,314.0 | 2.87× faster |
| flip | 1,024 elements | 300.8 | 104.7 | 2.87× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,314.0 | 805.0 | 2.87× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,314.0 | 805.0 | 2.87× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,314.0 | 805.0 | 2.87× faster |
| fmin.different | 3 elements | 224.6 | 78.1 | 2.88× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 1,813.9 | 630.4 | 2.88× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,220.0 | 771.2 | 2.88× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,623.0 | 1,258.0 | 2.88× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,358.6 | 1,164.7 | 2.88× faster |
| Output reuse: trunc | 8 × 3, float64 | 180.7 | 62.6 | 2.89× faster |
| operator.left shift | 3 elements | 230.1 | 79.7 | 2.89× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,616.0 | 905.9 | 2.89× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,616.6 | 906.1 | 2.89× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,616.1 | 905.9 | 2.89× faster |
| outer | 1,024 elements | 5,657.8 | 1,959.1 | 2.89× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,616.0 | 905.0 | 2.89× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,616.1 | 905.0 | 2.89× faster |
| Output reuse: isfinite | 8 × 3, float64 | 183.3 | 63.4 | 2.89× faster |
| Output reuse: abs | 8 × 3, float64 | 182.5 | 63.1 | 2.89× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,534.5 | 1,912.0 | 2.89× faster |
| Output reuse: negative | 8 × 3, float64 | 182.8 | 63.1 | 2.90× faster |
| eye | 2 × 2 | 675.9 | 233.3 | 2.90× faster |
| count nonzero | 3 elements | 197.6 | 68.2 | 2.90× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,836.0 | 2,012.5 | 2.90× faster |
| Arguments: reshape copy | 8 × 3, float64 | 685.0 | 236.2 | 2.90× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,918.1 | 1,006.1 | 2.90× faster |
| isclose | 128 × 128, strided float64, broadcast column | 40,832.6 | 14,073.8 | 2.90× faster |
| flip | 3 elements | 309.0 | 106.4 | 2.90× faster |
| Arguments: interp period | 512 elements | 8,337.9 | 2,871.0 | 2.90× faster |
| interp.periodic | 1,024 elements | 22,309.7 | 7,677.5 | 2.91× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 1,879.0 | 646.2 | 2.91× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,219.0 | 1,107.0 | 2.91× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,440.0 | 2,214.0 | 2.91× faster |
| Output reuse: rint | 8 × 3, float64 | 175.6 | 60.3 | 2.91× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,678.9 | 576.5 | 2.91× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,126.7 | 729.3 | 2.92× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,585.1 | 1,912.0 | 2.92× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,912.0 | 654.0 | 2.92× faster |
| vstack | 1,024 elements | 1,450.0 | 495.8 | 2.92× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,886.0 | 2,012.0 | 2.93× faster |
| 2D vector unary plus | pre-existing rows | 227.1 | 77.6 | 2.93× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,426.9 | 1,509.0 | 2.93× faster |
| squeeze | 1 × 3 | 206.1 | 70.2 | 2.94× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 540.5 | 184.0 | 2.94× faster |
| allclose | 128 × 128, strided float64, broadcast column | 42,127.5 | 14,339.0 | 2.94× faster |
| Output reuse: ceil | 8 × 3, float64 | 180.7 | 61.4 | 2.94× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,196.8 | 746.0 | 2.94× faster |
| Arguments: take clip | 512 × 3, float64 | 1,649.3 | 560.0 | 2.95× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,635.0 | 1,912.0 | 2.95× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,635.0 | 1,912.0 | 2.95× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,937.1 | 2,012.5 | 2.95× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,968.0 | 1,005.9 | 2.95× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 427.0 | 144.7 | 2.95× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 1,864.0 | 630.9 | 2.95× faster |
| 3D vector unary plus | pre-existing rows | 228.1 | 77.2 | 2.95× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,383.0 | 4,528.0 | 2.96× faster |
| Output reuse: nanmax across strided rows | 512 × 64, float64, step -1 | 13,669.0 | 4,617.8 | 2.96× faster |
| normalize | 1,024 elements | 1,672.0 | 564.6 | 2.96× faster |
| Array method: any | 3 elements | 684.0 | 230.4 | 2.97× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,136.0 | 382.5 | 2.97× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,207.8 | 742.9 | 2.97× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 1,502.7 | 504.9 | 2.98× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 436.1 | 146.4 | 2.98× faster |
| Output reuse: copysign | 512 × 3, float64 | 871.8 | 292.5 | 2.98× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,193.6 | 735.8 | 2.98× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,141.8 | 382.5 | 2.99× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 434.8 | 145.6 | 2.99× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,112.9 | 705.0 | 3.00× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,113.0 | 704.9 | 3.00× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,019.0 | 1,007.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,811.0 | 604.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,018.1 | 1,006.5 | 3.00× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,037.1 | 2,013.0 | 3.00× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,641.0 | 2,214.0 | 3.00× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,282.0 | 4,428.0 | 3.00× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,012.0 | 1,004.1 | 3.00× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,012.0 | 1,004.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,018.0 | 1,005.9 | 3.00× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,339.5 | 2,112.9 | 3.00× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,622.0 | 1,207.1 | 3.00× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,019.0 | 1,005.9 | 3.00× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,113.0 | 704.0 | 3.00× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,113.0 | 704.0 | 3.00× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,410.0 | 802.9 | 3.00× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,314.0 | 1,104.0 | 3.00× faster |
| Strided predicates: isnan | 8 × 16, float64, fully reversed | 330.6 | 110.1 | 3.00× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,313.7 | 770.3 | 3.00× faster |
| integer operator.bitwise or | 3 elements, int64 | 240.5 | 80.0 | 3.01× faster |
| Output reuse: nanmin across strided rows | 512 × 64, float64, step -1 | 13,483.5 | 4,475.0 | 3.01× faster |
| integer operator.bitwise and | 3 elements, int64 | 241.8 | 80.2 | 3.01× faster |
| Output reuse: fmax | 8 × 3, float64 | 295.5 | 98.0 | 3.02× faster |
| intp | scalar 3 | 196.9 | 65.2 | 3.02× faster |
| fliplr | 3 elements | 245.3 | 81.2 | 3.02× faster |
| Output reuse: sum | 512 × 3, float64 | 4,354.9 | 1,441.5 | 3.02× faster |
| integer operator.multiply | 3 elements, int64 | 240.2 | 79.5 | 3.02× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,081.0 | 4,327.0 | 3.02× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,389.5 | 2,112.9 | 3.02× faster |
| operator.xor | 3 elements | 229.1 | 75.6 | 3.03× faster |
| Output reuse: positive | 8 × 3, float64 | 184.3 | 60.8 | 3.03× faster |
| int64 | scalar 3 | 195.3 | 64.4 | 3.03× faster |
| int64 | scalar 1,024 | 195.3 | 64.4 | 3.03× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,343.6 | 771.9 | 3.04× faster |
| random.randint | 1,024 elements | 8,176.8 | 2,693.0 | 3.04× faster |
| intp | scalar 1,024 | 197.4 | 64.9 | 3.04× faster |
| Output reuse: hypot | 8 × 3, float64 | 357.9 | 117.6 | 3.04× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,371.0 | 1,107.0 | 3.05× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,220.0 | 1,057.0 | 3.05× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 591.9 | 194.2 | 3.05× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 2,267.0 | 743.0 | 3.05× faster |
| matmul | 3 elements | 402.2 | 131.8 | 3.05× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 440.6 | 144.3 | 3.05× faster |
| integer operator.subtract | 3 elements, int64 | 237.4 | 77.7 | 3.06× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,534.0 | 1,811.0 | 3.06× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,366.2 | 773.2 | 3.06× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,460.0 | 803.0 | 3.06× faster |
| fliplr | 1,024 elements | 247.3 | 80.7 | 3.06× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,163.0 | 705.0 | 3.07× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,163.0 | 704.5 | 3.07× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 12,980.1 | 4,226.0 | 3.07× faster |
| integer operator.power | 1,024 elements, int64 | 1,318.0 | 428.5 | 3.08× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 1,616.0 | 525.0 | 3.08× faster |
| Output reuse: argmax | 512 × 3, float64 | 1,742.0 | 565.0 | 3.08× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,723.0 | 1,207.5 | 3.08× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,723.0 | 1,207.0 | 3.08× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,421.0 | 1,107.0 | 3.09× faster |
| frombuffer.offset | 3 elements | 387.0 | 125.2 | 3.09× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 588.0 | 190.2 | 3.09× faster |
| Output reuse: sqrt | 4 × 512 × 8, stepped int64 input and float64 output | 9,323.4 | 3,015.4 | 3.09× faster |
| frombuffer.offset | 1,024 elements | 388.1 | 125.5 | 3.09× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,383.0 | 4,327.0 | 3.09× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,291.5 | 740.5 | 3.09× faster |
| Output reuse: copysign | 8 × 3, float64 | 297.3 | 96.0 | 3.10× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,238.5 | 2,012.9 | 3.10× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 735.9 | 237.4 | 3.10× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,120.0 | 1,006.5 | 3.10× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,119.0 | 1,006.1 | 3.10× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,119.0 | 1,006.0 | 3.10× faster |
| greater equal | 3 elements | 255.2 | 82.3 | 3.10× faster |
| Output reuse: fmin | 8 × 3, float64 | 299.9 | 96.7 | 3.10× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 590.4 | 190.2 | 3.10× faster |
| trace | 32 × 32 | 651.5 | 209.6 | 3.11× faster |
| arange | 1,024 elements | 656.3 | 211.1 | 3.11× faster |
| Output reuse: nanmax along axis 0 | 8 × 33, float64, finite/NaN | 1,551.5 | 497.8 | 3.12× faster |
| Strided predicates: isinf | 8 × 16, float64, fully reversed | 329.3 | 105.4 | 3.12× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,510.0 | 803.0 | 3.13× faster |
| interp | 16 × 16, strided float64 queries, 2 samples | 1,276.2 | 408.1 | 3.13× faster |
| Strided predicates: signbit | 8 × 16, float64, fully reversed | 321.7 | 102.8 | 3.13× faster |
| Array protocol: iter | 3 int64 elements | 389.1 | 124.3 | 3.13× faster |
| bitwise or | 3 elements | 242.2 | 77.2 | 3.14× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,214.0 | 705.0 | 3.14× faster |
| in-place mod | 1,024 elements | 2,238.9 | 712.9 | 3.14× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 3,519.7 | 1,119.8 | 3.14× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,214.0 | 704.0 | 3.14× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 1,972.2 | 627.0 | 3.15× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,339.0 | 2,012.9 | 3.15× faster |
| Order queries: argmax | 256 × 128 float64, axis 1 | 10,266.2 | 3,255.6 | 3.15× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 1,603.2 | 508.0 | 3.16× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,912.0 | 604.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 1,621.4 | 511.9 | 3.17× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,585.0 | 1,761.1 | 3.17× faster |
| trace | 1 × 3 | 640.3 | 201.4 | 3.18× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,522.0 | 1,107.0 | 3.18× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,522.0 | 1,106.1 | 3.18× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 1,901.4 | 596.7 | 3.19× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 1,564.2 | 490.2 | 3.19× faster |
| Truth queries: count nonzero | 8 × 32 × 32, float64, stepped last axis, axis 0 | 7,173.2 | 2,246.9 | 3.19× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,181.0 | 4,125.5 | 3.20× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,415.0 | 755.0 | 3.20× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,219.9 | 1,006.1 | 3.20× faster |
| sum | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 2,758.4 | 861.4 | 3.20× faster |
| count nonzero | 1,024 elements | 440.4 | 137.2 | 3.21× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 1,691.0 | 526.5 | 3.21× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,918.1 | 905.9 | 3.22× faster |
| Column-major output: logical xor | 128 × 256, float64, transposed | 18,175.4 | 5,634.5 | 3.23× faster |
| operator.right shift | 3 elements | 238.1 | 73.7 | 3.23× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,226.0 | 1,308.0 | 3.23× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,226.0 | 1,308.0 | 3.23× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 422.2 | 130.4 | 3.24× faster |
| random.rand | 3 elements | 402.9 | 124.4 | 3.24× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,924.5 | 1,208.0 | 3.25× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,616.0 | 805.0 | 3.25× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 1,891.3 | 581.5 | 3.25× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,522.0 | 775.4 | 3.25× faster |
| positive | 1,024 elements | 521.5 | 160.2 | 3.26× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 591.9 | 181.7 | 3.26× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 964.9 | 296.2 | 3.26× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,512.6 | 771.1 | 3.26× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 895.9 | 274.9 | 3.26× faster |
| Strided predicates: isfinite | 8 × 16, float64, fully reversed | 1,955.8 | 599.3 | 3.26× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,930.0 | 1,509.4 | 3.27× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,966.3 | 908.1 | 3.27× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,420.0 | 739.7 | 3.27× faster |
| 2D vector subtraction | existing row, tuple as left operand | 358.6 | 109.6 | 3.27× faster |
| Array method: all | 1,024 elements | 795.3 | 242.9 | 3.27× faster |
| Arguments: index tuple | 512 × 3, float64 | 967.1 | 295.3 | 3.27× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,827.6 | 863.1 | 3.28× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,968.5 | 906.0 | 3.28× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 350.3 | 106.8 | 3.28× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 2,484.3 | 757.0 | 3.28× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,943.0 | 2,113.1 | 3.29× faster |
| integer power | 1,024 elements, int64 | 1,285.8 | 390.6 | 3.29× faster |
| broadcast arrays | 3 elements | 800.2 | 242.8 | 3.30× faster |
| array equiv | 1,024 elements | 1,165.4 | 353.5 | 3.30× faster |
| bincount | 16 × 16, flattened, stepped float64 weights | 808.4 | 245.2 | 3.30× faster |
| array equal | 1,024 elements | 969.3 | 294.0 | 3.30× faster |
| Output reuse: logical xor | 128 × 256, float64, column-major input and output | 17,726.1 | 5,374.6 | 3.30× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,313.0 | 1,004.1 | 3.30× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,312.9 | 1,004.0 | 3.30× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,313.1 | 1,004.0 | 3.30× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,321.0 | 1,006.1 | 3.30× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,321.0 | 1,005.9 | 3.30× faster |
| nvarray | 3 elements | 305.6 | 92.5 | 3.30× faster |
| integer pow | 1,024 elements, int64 | 1,285.1 | 388.6 | 3.31× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 601.2 | 181.7 | 3.31× faster |
| Slice assignment | 64 × 48 × 8, int64 to float64, reversed middle axis | 11,389.7 | 3,437.7 | 3.31× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,558.3 | 771.1 | 3.32× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 417.8 | 125.9 | 3.32× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,556.4 | 770.0 | 3.32× faster |
| 3D vector subtraction | existing row, tuple as right operand | 372.3 | 112.0 | 3.32× faster |
| Truth queries: any | 8 × 32 × 32, float64, stepped last axis, all zeros | 4,537.2 | 1,364.3 | 3.33× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 1,945.6 | 585.0 | 3.33× faster |
| dot | 4,096 values per vector, stepped bool vectors, no shared true value | 3,361.0 | 1,009.5 | 3.33× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 428.4 | 128.6 | 3.33× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,018.5 | 906.1 | 3.33× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,012.0 | 904.0 | 3.33× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,012.0 | 903.5 | 3.33× faster |
| logical not | 1,024 elements | 680.0 | 203.9 | 3.33× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,570.2 | 768.8 | 3.34× faster |
| sum | 4 × 4 × 8 × 8, int64, strided axes (0, 2) | 2,815.1 | 841.8 | 3.34× faster |
| inner | 4,096 values per vector, 8 × 8 Boolean inner products | 700.2 | 209.0 | 3.35× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,598.0 | 475.4 | 3.36× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,598.0 | 475.3 | 3.36× faster |
| integer mod | 1,024 elements, int64 | 1,411.0 | 418.6 | 3.37× faster |
| Arguments: searchsorted right | 512 elements | 722.8 | 213.8 | 3.38× faster |
| Output reuse: add | 8 × 3, float64 | 306.5 | 90.6 | 3.38× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,426.9 | 1,308.0 | 3.38× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 464.7 | 137.3 | 3.38× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,045.3 | 308.5 | 3.39× faster |
| integer operator.greater | 3 elements, int64 | 267.9 | 78.9 | 3.40× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 364.5 | 107.3 | 3.40× faster |
| vstack | 3 elements | 1,097.8 | 323.0 | 3.40× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,421.0 | 1,006.0 | 3.40× faster |
| fromiter | 1,024 elements | 13,248.2 | 3,895.8 | 3.40× faster |
| 3D vector subtraction | pre-existing rows | 263.9 | 77.6 | 3.40× faster |
| 3D vector subtraction | existing row, tuple as left operand | 376.0 | 110.4 | 3.41× faster |
| broadcast arrays | 1,024 elements | 827.9 | 242.8 | 3.41× faster |
| 2D vector subtraction | pre-existing rows | 263.0 | 77.1 | 3.41× faster |
| Order queries: searchsorted | 64 float64 values, 4 × 4 queries, strided | 748.4 | 219.3 | 3.41× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,306.2 | 382.3 | 3.42× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,007.2 | 587.4 | 3.42× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,544.2 | 744.4 | 3.42× faster |
| Output reuse: fabs | 8 × 3, float64 | 211.8 | 61.9 | 3.42× faster |
| diff | 3 elements | 1,164.6 | 340.2 | 3.42× faster |
| Output reuse: divide | 8 × 3, float64 | 292.7 | 85.5 | 3.42× faster |
| cumprod | 1,024 elements | 3,798.0 | 1,109.3 | 3.42× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,696.6 | 494.8 | 3.43× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 449.3 | 131.0 | 3.43× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 426.0 | 124.1 | 3.43× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 2,662.1 | 775.5 | 3.43× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 468.7 | 136.5 | 3.43× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 468.7 | 136.5 | 3.43× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 466.3 | 135.7 | 3.44× faster |
| 3D vector component-wise division | pre-existing rows | 252.7 | 73.5 | 3.44× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 469.4 | 136.5 | 3.44× faster |
| vecdot | 3 elements | 384.6 | 111.7 | 3.44× faster |
| Array method: sum | 1,024 elements | 482.7 | 140.0 | 3.45× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,171.5 | 629.3 | 3.45× faster |
| divmod | 3 elements | 491.8 | 142.5 | 3.45× faster |
| diff | 1,024 elements | 1,430.2 | 414.2 | 3.45× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 438.9 | 127.1 | 3.45× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 471.4 | 136.5 | 3.45× faster |
| squared distance | 1,024 elements | 1,095.8 | 316.9 | 3.46× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,559.6 | 737.8 | 3.47× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 515.3 | 148.5 | 3.47× faster |
| Arguments: clip aliases | 512 × 3, float64 | 1,873.3 | 539.6 | 3.47× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,685.9 | 771.1 | 3.48× faster |
| flatnonzero | 3 elements | 655.0 | 187.9 | 3.49× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,592.6 | 743.7 | 3.49× faster |
| argsort | 16 × 64, int64, wide range, strided axis 0 | 4,056.3 | 1,163.4 | 3.49× faster |
| integer operator.matmul | 3 elements, int64 | 411.4 | 117.9 | 3.49× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 1,425.0 | 408.2 | 3.49× faster |
| ones like | 1,024 elements | 860.0 | 246.3 | 3.49× faster |
| Output reuse: remainder | 512 × 3, float64 | 6,149.0 | 1,760.7 | 3.49× faster |
| integer true divide | 3 elements, int64 | 430.9 | 123.3 | 3.49× faster |
| Arguments: fromiter count | 512 Python integers | 6,831.2 | 1,954.6 | 3.49× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,521.0 | 1,006.1 | 3.50× faster |
| Output reuse: multiply | 8 × 3, float64 | 300.4 | 85.8 | 3.50× faster |
| array equiv | 3 elements | 892.6 | 254.8 | 3.50× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,460.7 | 416.4 | 3.51× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 631.6 | 179.9 | 3.51× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 1,972.3 | 561.3 | 3.51× faster |
| Array method: prod | 1,024 elements | 1,541.5 | 438.3 | 3.52× faster |
| random.uniform | 1,024 elements | 4,721.6 | 1,342.3 | 3.52× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 2,384.5 | 677.3 | 3.52× faster |
| Output reuse: argmin | 512 × 3, float64 | 1,999.8 | 567.8 | 3.52× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 525.8 | 149.2 | 3.52× faster |
| take | 1,024 elements | 1,368.2 | 388.1 | 3.53× faster |
| Arguments: take clip | 8 × 3, float64 | 665.9 | 188.8 | 3.53× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,130.7 | 603.7 | 3.53× faster |
| argsort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 4,658.7 | 1,319.5 | 3.53× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 2,387.3 | 674.2 | 3.54× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,738.6 | 773.2 | 3.54× faster |
| integer remainder | 1,024 elements, int64 | 1,470.9 | 415.1 | 3.54× faster |
| Output reuse: logical not | 512 × 3, float64 | 760.9 | 214.1 | 3.55× faster |
| remainder | 1,024 elements | 4,330.7 | 1,218.4 | 3.55× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 530.4 | 149.2 | 3.55× faster |
| Output reuse: subtract | 8 × 3, float64 | 303.9 | 85.3 | 3.56× faster |
| Output reuse: nanmax across rows | 512 × 64, float64 | 10,788.3 | 3,026.7 | 3.56× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 529.6 | 148.5 | 3.57× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 521.1 | 146.1 | 3.57× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 342.9 | 96.1 | 3.57× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 521.5 | 146.1 | 3.57× faster |
| Arguments: diff order axis | 512 × 3, float64 | 4,983.4 | 1,394.7 | 3.57× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,031.0 | 1,408.0 | 3.57× faster |
| Output reuse: minimum | 8 × 3, float64 | 299.1 | 83.7 | 3.57× faster |
| Output reuse: nanmin across rows | 512 × 64, float64 | 10,707.5 | 2,994.3 | 3.58× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,327.0 | 1,207.9 | 3.58× faster |
| Overlapping slice assignment | 128 × 31, stepped int64 | 2,595.7 | 724.0 | 3.59× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,286.5 | 636.3 | 3.59× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, stepped int64 indices | 4,282.4 | 1,191.1 | 3.60× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 606.6 | 168.6 | 3.60× faster |
| Arguments: clip bounds | 512 × 3, float64 | 1,649.2 | 458.1 | 3.60× faster |
| identity | 32 × 32 | 1,238.7 | 344.0 | 3.60× faster |
| linspace: retstep=True | 512 samples | 2,656.0 | 737.2 | 3.60× faster |
| Output reuse: left shift | 512 × 3, int64 | 607.5 | 168.6 | 3.60× faster |
| identity | 2 × 2 | 1,022.6 | 283.8 | 3.60× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 696.9 | 193.4 | 3.60× faster |
| random.rand | 1,024 elements | 3,728.3 | 1,032.7 | 3.61× faster |
| Arguments: take wrap | 8 × 3, float64 | 654.2 | 181.2 | 3.61× faster |
| array equal | 3 elements | 728.0 | 201.4 | 3.61× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 1,437.0 | 397.4 | 3.62× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,730.1 | 1,308.0 | 3.62× faster |
| Output reuse: right shift | 512 × 3, int64 | 606.5 | 167.6 | 3.62× faster |
| 2D repeat, axis 1 | 48 × 64, count 2 | 3,926.6 | 1,084.5 | 3.62× faster |
| Order queries: searchsorted | 64 int64 values, 4 × 4 queries, strided | 759.2 | 209.6 | 3.62× faster |
| Arguments: index tuple | 8 × 3, float64 | 875.3 | 241.3 | 3.63× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 1,823.2 | 502.6 | 3.63× faster |
| Array method: any | 1,024 elements | 821.6 | 226.4 | 3.63× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 533.1 | 146.9 | 3.63× faster |
| Order queries: argmax | 8 × 16 float64, axis 1 | 666.8 | 183.6 | 3.63× faster |
| argmax | 1,024 elements | 920.8 | 252.8 | 3.64× faster |
| where | 3 elements | 434.3 | 119.2 | 3.64× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 613.1 | 168.2 | 3.65× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 2,158.8 | 591.1 | 3.65× faster |
| Strided predicates: signbit | 4 × 8 × 4, int64, reversed batches, stepped last axis | 494.9 | 135.5 | 3.65× faster |
| linspace: dtype=int64 | 512 samples | 3,433.7 | 939.2 | 3.66× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 532.0 | 145.4 | 3.66× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,209.0 | 603.0 | 3.66× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,321.0 | 906.0 | 3.67× faster |
| clip | 16 × 16, int64, broadcast array bounds | 1,907.2 | 520.3 | 3.67× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,321.0 | 905.9 | 3.67× faster |
| linspace: dtype=bool | 512 samples | 3,110.4 | 848.3 | 3.67× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,534.0 | 1,509.0 | 3.67× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,984.7 | 812.7 | 3.67× faster |
| Output reuse: maximum | 8 × 3, float64 | 298.3 | 81.2 | 3.67× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 523.1 | 142.3 | 3.68× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 2,175.4 | 591.1 | 3.68× faster |
| zeros like: dtype=bool | 8 elements | 707.0 | 191.9 | 3.68× faster |
| matmul | 1,024 elements | 781.7 | 212.1 | 3.69× faster |
| inner | 64 values per vector, 8 × 8 Boolean inner products | 744.1 | 201.3 | 3.70× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,371.0 | 905.9 | 3.72× faster |
| 2D vector addition | existing row, tuple as right operand | 354.3 | 95.2 | 3.72× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 359.1 | 96.4 | 3.73× faster |
| Output reuse: positive | 512 × 3, float64 | 655.0 | 175.6 | 3.73× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, row-major output | 416.9 | 111.7 | 3.73× faster |
| squared length | 128 values, packed bool | 173.0 | 46.3 | 3.74× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 578.4 | 154.6 | 3.74× faster |
| ravel multi index | 3 elements | 597.6 | 159.6 | 3.74× faster |
| Arguments: full like shape | 8 × 3, float64 | 701.2 | 186.8 | 3.75× faster |
| 2D repeat, axis 0 | 8 × 12, count 2 | 609.1 | 162.1 | 3.76× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 4,658.0 | 1,239.0 | 3.76× faster |
| ravel multi index | 64 × 64, broadcast, per-axis modes | 18,982.6 | 5,040.8 | 3.77× faster |
| dot | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 148,914.3 | 39,516.5 | 3.77× faster |
| rollaxis | 16 × 64 | 438.9 | 116.4 | 3.77× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,184.3 | 1,109.7 | 3.77× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 829.3 | 219.9 | 3.77× faster |
| Output reuse: mean | 512 × 3, float64 | 5,395.0 | 1,429.1 | 3.78× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,421.0 | 905.9 | 3.78× faster |
| count nonzero | 16,384 values, packed bool | 702.1 | 185.8 | 3.78× faster |
| stack | 1,024 elements | 1,588.9 | 420.4 | 3.78× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,414.0 | 903.0 | 3.78× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,421.6 | 905.0 | 3.78× faster |
| Output reuse: invert | 4 × 512 × 8, reversed bool input and stepped output | 9,624.9 | 2,544.9 | 3.78× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,031.5 | 535.7 | 3.79× faster |
| ix  | 1,024 elements | 1,703.5 | 449.2 | 3.79× faster |
| rollaxis | 1 × 3 | 439.7 | 115.9 | 3.79× faster |
| Output reuse: nanmax | 512 × 3, float64 | 7,702.8 | 2,030.0 | 3.79× faster |
| Output reuse: hypot | 512 × 3, float64 | 4,340.6 | 1,142.7 | 3.80× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 2,666.8 | 701.3 | 3.80× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 354.7 | 93.2 | 3.81× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 1,427.3 | 375.0 | 3.81× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 159.5 | 41.8 | 3.82× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 367.7 | 96.2 | 3.82× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,354.3 | 354.3 | 3.82× faster |
| 2D vector addition | existing row, tuple as left operand | 357.3 | 93.4 | 3.83× faster |
| Arguments: index range | 512 × 3, float64 | 15,540.6 | 4,062.0 | 3.83× faster |
| squared length | 16,384 values, packed bool | 706.8 | 184.5 | 3.83× faster |
| where | 1,024 elements | 988.4 | 257.8 | 3.83× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,471.0 | 905.0 | 3.84× faster |
| inner | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 148,857.0 | 38,689.4 | 3.85× faster |
| 2D vector subtraction | existing row, tuple as right operand | 364.8 | 94.8 | 3.85× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 595.4 | 154.6 | 3.85× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 161.0 | 41.8 | 3.85× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 161.0 | 41.8 | 3.85× faster |
| 3D vector addition | existing row, tuple as right operand | 367.9 | 95.5 | 3.85× faster |
| dot | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 19,429.0 | 5,027.8 | 3.86× faster |
| full | 3 elements | 418.9 | 108.4 | 3.86× faster |
| logical xor | 1,024 elements | 943.7 | 244.2 | 3.86× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,918.1 | 754.5 | 3.87× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 1,729.6 | 446.9 | 3.87× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,112.0 | 803.0 | 3.88× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,521.0 | 906.1 | 3.89× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,514.0 | 904.0 | 3.89× faster |
| zeros like: dtype=float | 8 elements | 706.9 | 181.8 | 3.89× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,522.0 | 905.5 | 3.89× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,521.5 | 905.0 | 3.89× faster |
| Output reuse: nanmin along axis 0 | 8 × 33, float64, finite/NaN | 1,531.7 | 393.6 | 3.89× faster |
| 2D vector addition | indexed row, tuple as right operand | 500.6 | 128.4 | 3.90× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 163.4 | 41.8 | 3.91× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 4,658.0 | 1,189.5 | 3.92× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,729.0 | 1,207.0 | 3.92× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,504.8 | 383.7 | 3.92× faster |
| Strided predicates: isfinite | 4 × 8 × 4, int64, reversed batches, stepped last axis | 394.8 | 100.6 | 3.92× faster |
| Arguments: ones like shape | 8 × 3, float64 | 722.6 | 183.8 | 3.93× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,564.0 | 903.0 | 3.95× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 159.5 | 40.3 | 3.96× faster |
| linalg.norm | 8 × 6, float64, ord='nuc' | 9,086.4 | 2,295.0 | 3.96× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 4,438.8 | 1,119.9 | 3.96× faster |
| zeros like: dtype=bool | 512 elements | 762.5 | 191.9 | 3.97× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 6,189.8 | 1,557.7 | 3.97× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 4,474.3 | 1,125.0 | 3.98× faster |
| 3D vector addition | indexed row, tuple as right operand | 516.4 | 129.7 | 3.98× faster |
| inner | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 19,108.5 | 4,797.8 | 3.98× faster |
| Order queries: searchsorted | 4,096 int64 values, 32 × 32 queries, strided | 9,555.5 | 2,393.0 | 3.99× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 727.9 | 182.2 | 4.00× faster |
| integer operator.less | 3 elements, int64 | 273.7 | 68.5 | 4.00× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,428.0 | 1,107.0 | 4.00× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,830.0 | 1,207.5 | 4.00× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,622.0 | 905.0 | 4.00× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 506.0 | 126.3 | 4.01× faster |
| Array method: sum | 3 elements | 322.6 | 80.4 | 4.01× faster |
| 3D vector addition | existing row, tuple as left operand | 375.6 | 93.5 | 4.02× faster |
| count nonzero | 128 values, packed bool | 175.5 | 43.6 | 4.03× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 523.0 | 129.6 | 4.04× faster |
| sort | 16 × 64, bool, strided axis 0 | 10,490.7 | 2,594.4 | 4.04× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 23,717.5 | 5,862.4 | 4.05× faster |
| Column-major output: logical not | 128 × 256, float64, transposed | 12,525.8 | 3,094.9 | 4.05× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 647.4 | 159.8 | 4.05× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 643.8 | 158.6 | 4.06× faster |
| Output reuse: logical not | 128 × 256, float64, column-major input and output | 12,409.8 | 3,056.8 | 4.06× faster |
| integer true divide | 1,024 elements, int64 | 1,072.5 | 263.8 | 4.07× faster |
| deg2rad | 1,024 elements | 1,016.4 | 250.0 | 4.07× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,124.5 | 1,505.9 | 4.07× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 2,863.9 | 703.2 | 4.07× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,239.2 | 303.9 | 4.08× faster |
| Truth queries: count nonzero | 512 × 64, float64, packed, axis 0 | 15,056.9 | 3,686.3 | 4.08× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 1,873.2 | 458.1 | 4.09× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 634.7 | 155.0 | 4.09× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 650.5 | 158.6 | 4.10× faster |
| Array protocol: iter | 1,024 int64 elements | 18,725.1 | 4,565.0 | 4.10× faster |
| integer operator.true divide | 3 elements, int64 | 487.8 | 118.9 | 4.10× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 650.9 | 158.6 | 4.10× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 651.7 | 158.6 | 4.11× faster |
| 2D vector addition | indexed row, tuple as left operand | 504.2 | 122.6 | 4.11× faster |
| Output reuse: cumsum | 512 × 32, float64, reversed, flattened | 51,409.5 | 12,500.6 | 4.11× faster |
| zeros like: dtype=int | 8 elements | 727.1 | 176.7 | 4.11× faster |
| Output reuse: sum Boolean rows | 512 × 64, bool | 10,365.1 | 2,516.9 | 4.12× faster |
| integer divide | 1,024 elements, int64 | 1,074.5 | 260.8 | 4.12× faster |
| repeat | 1,024 elements | 1,607.6 | 389.7 | 4.13× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 1,590.1 | 385.4 | 4.13× faster |
| argsort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 44,039.3 | 10,668.2 | 4.13× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 1,994.7 | 483.2 | 4.13× faster |
| mod | 1,024 elements | 4,983.2 | 1,206.0 | 4.13× faster |
| rad2deg | 1,024 elements | 1,010.6 | 244.4 | 4.14× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 3,116.1 | 753.0 | 4.14× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,362.8 | 1,053.9 | 4.14× faster |
| radians | 1,024 elements | 1,010.7 | 243.9 | 4.14× faster |
| 3D vector addition | indexed row, tuple as left operand | 512.8 | 123.5 | 4.15× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,462.4 | 592.9 | 4.15× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,385.2 | 1,055.4 | 4.16× faster |
| degrees | 1,024 elements | 1,017.1 | 243.8 | 4.17× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 9,788.8 | 2,342.8 | 4.18× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 1,860.9 | 445.0 | 4.18× faster |
| operator.matmul | 3 elements | 373.5 | 89.2 | 4.19× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 631.2 | 150.7 | 4.19× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,317.1 | 791.6 | 4.19× faster |
| full like | 3 elements | 529.8 | 126.4 | 4.19× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,484.0 | 1,308.0 | 4.19× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 632.0 | 150.7 | 4.19× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,741.9 | 2,322.8 | 4.19× faster |
| interp.unordered | 3 elements | 514.4 | 122.6 | 4.20× faster |
| unique: multidimensional input | 128 × 8 × 4, strided int64, all options | 87,532.8 | 20,824.3 | 4.20× faster |
| squared length | 128 values, stepped bool | 197.0 | 46.8 | 4.21× faster |
| dot | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 22,338.1 | 5,306.2 | 4.21× faster |
| interp | 3 elements | 515.1 | 122.0 | 4.22× faster |
| argsort | 16 × 64, finite float64, strided axis 0 | 5,363.9 | 1,269.5 | 4.23× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 1,795.2 | 424.8 | 4.23× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,534.0 | 1,307.9 | 4.23× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,614.0 | 853.6 | 4.23× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 639.9 | 151.1 | 4.23× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 723.0 | 170.7 | 4.24× faster |
| meshgrid | two 32-element vectors | 7,097.9 | 1,674.3 | 4.24× faster |
| broadcast shapes | 3 elements | 775.4 | 182.6 | 4.25× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 9,956.6 | 2,343.2 | 4.25× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,545.1 | 363.6 | 4.25× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,421.0 | 805.0 | 4.25× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 640.5 | 150.7 | 4.25× faster |
| Slice assignment | 4 × 4 × 8, int64 to float64, reversed middle axis | 254.1 | 59.6 | 4.26× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 168.8 | 39.5 | 4.27× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 10,105.4 | 2,364.5 | 4.27× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 644.6 | 150.7 | 4.28× faster |
| broadcast shapes | 1,024 elements | 778.2 | 181.9 | 4.28× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 649.7 | 151.5 | 4.29× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,182.0 | 1,207.0 | 4.29× faster |
| linspace: endpoint=False | 512 samples | 2,474.3 | 575.7 | 4.30× faster |
| zeros like: dtype=float | 512 elements | 868.5 | 202.0 | 4.30× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 719.1 | 167.0 | 4.31× faster |
| array | 1,024 elements | 16,708.9 | 3,875.8 | 4.31× faster |
| Output reuse: not equal | 8 × 3, float64 | 305.5 | 70.8 | 4.31× faster |
| Strided predicates: isposinf | 128 × 256, float64, transposed, column-major output | 8,293.6 | 1,921.7 | 4.32× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 624.2 | 144.6 | 4.32× faster |
| Broadcast assignment | 4 × 8 × 32 × 2, stepped float64 | 2,882.3 | 667.1 | 4.32× faster |
| mean | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 3,825.9 | 883.7 | 4.33× faster |
| Output reuse: logical xor | 512 × 3, float64 | 993.0 | 229.1 | 4.33× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 421.8 | 97.2 | 4.34× faster |
| Output reuse: amax | 512 × 3, float64 | 7,237.2 | 1,664.1 | 4.35× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,494.7 | 343.4 | 4.35× faster |
| Output reuse: equal | 8 × 3, float64 | 312.1 | 71.5 | 4.37× faster |
| vecdot | 1,024 elements | 776.0 | 177.6 | 4.37× faster |
| unique with inverse indices | 512 elements, int64, reversed | 11,847.0 | 2,711.0 | 4.37× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,514.0 | 804.0 | 4.37× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,448.5 | 559.9 | 4.37× faster |
| indices | 32 × 32 | 2,157.3 | 493.3 | 4.37× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,522.0 | 804.9 | 4.38× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 9,889.0 | 2,259.0 | 4.38× faster |
| cumsum | 1,024 elements | 3,809.7 | 869.0 | 4.38× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 617.9 | 140.7 | 4.39× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,177.5 | 268.0 | 4.39× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 730.7 | 166.2 | 4.40× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 2,645.5 | 601.5 | 4.40× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 2,724.8 | 617.8 | 4.41× faster |
| repeat | 3 elements | 532.9 | 120.7 | 4.42× faster |
| Arguments: searchsorted right | 8 elements | 613.8 | 139.0 | 4.42× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 1,790.2 | 404.6 | 4.42× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 432.0 | 97.4 | 4.44× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,025.0 | 906.0 | 4.44× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,025.1 | 905.9 | 4.44× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 22,732.8 | 5,099.9 | 4.46× faster |
| Output reuse: less | 8 × 3, float64 | 312.3 | 70.0 | 4.46× faster |
| vecdot | 64 values per vector, stepped bool vectors, first pair true | 327.3 | 73.3 | 4.47× faster |
| around | 1,024 elements | 834.5 | 186.8 | 4.47× faster |
| Output reuse: less equal | 8 × 3, float64 | 311.6 | 69.7 | 4.47× faster |
| hstack | 1,024 elements | 1,407.2 | 314.1 | 4.48× faster |
| Output reuse: greater | 8 × 3, float64 | 312.8 | 69.7 | 4.49× faster |
| Output reuse: greater equal | 8 × 3, float64 | 314.4 | 70.0 | 4.49× faster |
| vecdot | 4,096 values per vector, stepped bool vectors, first pair true | 324.8 | 72.3 | 4.49× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,621.9 | 805.0 | 4.50× faster |
| Strided predicates: isposinf | 256 × 128, float64, fully reversed | 10,843.4 | 2,410.0 | 4.50× faster |
| all | 1,024 elements | 1,155.0 | 256.7 | 4.50× faster |
| hypot | 1,024 elements | 3,759.4 | 834.0 | 4.51× faster |
| argsort | 16 × 64, bool, strided axis 0 | 11,300.6 | 2,499.3 | 4.52× faster |
| zeros like: dtype=int | 512 elements | 868.5 | 191.9 | 4.53× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,989.5 | 439.3 | 4.53× faster |
| sort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 4,151.3 | 913.2 | 4.55× faster |
| Arguments: index range | 8 × 3, float64 | 1,219.1 | 267.8 | 4.55× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,126.0 | 905.0 | 4.56× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,494.5 | 545.3 | 4.57× faster |
| Strided predicates: isneginf | 128 × 256, float64, transposed, column-major output | 7,574.8 | 1,654.6 | 4.58× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 1,975.9 | 431.4 | 4.58× faster |
| clip | 1,024 elements | 1,527.7 | 333.1 | 4.59× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 930.5 | 202.3 | 4.60× faster |
| sort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 38,731.8 | 8,394.1 | 4.61× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 24,803.2 | 5,372.6 | 4.62× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,587.9 | 343.9 | 4.62× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,868.3 | 403.9 | 4.63× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,132.1 | 676.2 | 4.63× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,136.0 | 676.2 | 4.64× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,721.0 | 799.2 | 4.66× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,986.3 | 641.1 | 4.66× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,226.0 | 905.9 | 4.66× faster |
| Output reuse: prod | 512 × 3, float64 | 4,259.0 | 910.7 | 4.68× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,143.5 | 885.7 | 4.68× faster |
| Output reuse: round | 512 × 3, float64 | 785.6 | 167.9 | 4.68× faster |
| inner | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 21,986.4 | 4,692.1 | 4.69× faster |
| Array protocol: reversed | 1,024 int64 elements | 21,511.9 | 4,580.1 | 4.70× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,567.6 | 333.7 | 4.70× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,036.0 | 646.2 | 4.70× faster |
| unique: return index | 512 elements | 7,453.1 | 1,585.5 | 4.70× faster |
| ptp | 1,024 elements | 1,381.3 | 293.7 | 4.70× faster |
| argwhere | 1,024 elements | 3,051.1 | 648.5 | 4.70× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 25,096.0 | 5,332.3 | 4.71× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 3,282.9 | 696.3 | 4.71× faster |
| operator.matmul | 1,024 elements | 749.2 | 158.9 | 4.71× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,716.9 | 363.6 | 4.72× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 2,421.7 | 510.3 | 4.75× faster |
| argsort | 64 × 64, bool, strided axis 0 | 22,113.7 | 4,656.8 | 4.75× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,562.6 | 328.7 | 4.75× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 2,433.6 | 511.5 | 4.76× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,736.3 | 783.9 | 4.77× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,270.5 | 266.5 | 4.77× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 1,877.2 | 393.0 | 4.78× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,140.2 | 238.6 | 4.78× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,005.2 | 627.6 | 4.79× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 3,074.9 | 642.0 | 4.79× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 4,418.1 | 920.9 | 4.80× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 349.2 | 72.7 | 4.80× faster |
| Output reuse: radians | 512 × 3, float64 | 1,403.9 | 292.0 | 4.81× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,144.1 | 445.6 | 4.81× faster |
| round | 1,024 elements | 753.6 | 156.3 | 4.82× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 346.7 | 71.9 | 4.82× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 689.7 | 143.0 | 4.82× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,126.0 | 855.0 | 4.83× faster |
| inner | 3 elements | 434.3 | 89.8 | 4.84× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 346.2 | 71.4 | 4.85× faster |
| dot | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 175,114.5 | 36,104.9 | 4.85× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,405.1 | 289.7 | 4.85× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 1,975.0 | 405.4 | 4.87× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, row-major output | 20,823.3 | 4,267.3 | 4.88× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 272.5 | 55.8 | 4.88× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 272.5 | 55.8 | 4.88× faster |
| dot | 3 elements | 333.5 | 68.2 | 4.89× faster |
| Strided predicates: isneginf | 256 × 128, float64, fully reversed | 10,082.8 | 2,059.5 | 4.90× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,125.6 | 229.9 | 4.90× faster |
| dot | 1,024 elements | 716.5 | 145.6 | 4.92× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,471.5 | 704.0 | 4.93× faster |
| unique: multidimensional input | 8 × 8 × 4, strided int64, all options | 11,060.1 | 2,239.3 | 4.94× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 2,458.4 | 497.2 | 4.94× faster |
| Output reuse: argmax | 8 × 3, float64 | 598.2 | 120.9 | 4.95× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,314.0 | 265.5 | 4.95× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step 2 | 1,515.6 | 306.2 | 4.95× faster |
| Typed indices: repeat | 32 indices, int64 vector, strided int64 counts | 615.6 | 124.2 | 4.96× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 3,355.0 | 676.2 | 4.96× faster |
| Output reuse: stack | 8 × 3, float64 | 1,380.8 | 278.3 | 4.96× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 301.7 | 60.7 | 4.97× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 1,861.0 | 374.3 | 4.97× faster |
| Output reuse: argmin | 8 × 3, float64 | 600.5 | 120.4 | 4.99× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 625.1 | 125.3 | 4.99× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,522.0 | 705.0 | 5.00× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,521.0 | 704.0 | 5.00× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 729.5 | 145.7 | 5.01× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step 2 | 1,534.6 | 306.2 | 5.01× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step -1 | 1,536.2 | 306.4 | 5.01× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,029.9 | 403.9 | 5.03× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step -1 | 1,525.4 | 303.3 | 5.03× faster |
| broadcast to | 1,024 elements | 1,424.0 | 282.8 | 5.04× faster |
| Truth queries: nonzero | 8 × 32 × 32, float64, reversed batches, stepped last axis | 27,912.0 | 5,523.9 | 5.05× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,502.1 | 692.2 | 5.06× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,316.0 | 259.6 | 5.07× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 2,650.1 | 521.9 | 5.08× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 4,391.4 | 864.8 | 5.08× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,152.3 | 423.7 | 5.08× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,499.8 | 885.7 | 5.08× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,138.0 | 1,208.0 | 5.08× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,229.1 | 241.8 | 5.08× faster |
| Output reuse: sum Boolean rows | 8 × 64, bool | 1,341.3 | 263.8 | 5.08× faster |
| moveaxis | 16 × 64 | 1,736.7 | 340.5 | 5.10× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,014.7 | 393.9 | 5.11× faster |
| Output reuse: left shift | 8 × 3, int64 | 349.9 | 68.4 | 5.12× faster |
| sort | 16 × 64, int64, wide range, strided axis 0 | 4,798.8 | 935.6 | 5.13× faster |
| inner | 1,024 elements | 834.8 | 162.7 | 5.13× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,151.1 | 419.1 | 5.13× faster |
| interp | 1,024 elements | 2,990.2 | 582.5 | 5.13× faster |
| Output reuse: right shift | 8 × 3, int64 | 348.7 | 67.9 | 5.14× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,622.0 | 704.5 | 5.14× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 2,644.0 | 514.2 | 5.14× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 4,377.8 | 851.3 | 5.14× faster |
| prod | 1,024 elements | 1,910.1 | 371.4 | 5.14× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,622.0 | 704.0 | 5.14× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,138.6 | 220.5 | 5.16× faster |
| moveaxis | 1 × 3 | 1,760.5 | 340.7 | 5.17× faster |
| broadcast to | 3 elements | 1,434.9 | 277.3 | 5.17× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,434.1 | 277.0 | 5.18× faster |
| linalg.norm | 4 × 8, float64, ord=2.5 | 2,287.0 | 441.2 | 5.18× faster |
| stack | 3 elements | 1,282.4 | 247.3 | 5.19× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,240.5 | 239.0 | 5.19× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 734.5 | 141.5 | 5.19× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,302.8 | 827.8 | 5.20× faster |
| bincount | 1,024 elements | 1,073.0 | 206.3 | 5.20× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 869.1 | 167.0 | 5.20× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 2,236.1 | 428.7 | 5.22× faster |
| vector norm: ord=1, axis=0 | 8 elements | 949.3 | 181.8 | 5.22× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,963.2 | 1,325.1 | 5.25× faster |
| distance | 1,024 elements | 1,811.7 | 344.4 | 5.26× faster |
| linalg.det | 32 × 32 | 5,297.8 | 1,005.1 | 5.27× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 2,173.1 | 412.1 | 5.27× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,741.3 | 707.0 | 5.29× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,455.8 | 275.1 | 5.29× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 2,832.8 | 535.2 | 5.29× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,138.0 | 1,157.0 | 5.31× faster |
| determinant | 32 × 32 | 5,317.2 | 1,001.8 | 5.31× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 296.5 | 55.7 | 5.32× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,440.0 | 1,207.0 | 5.34× faster |
| Array method: mean | 1,024 elements | 1,498.7 | 280.3 | 5.35× faster |
| Output reuse: take | 512 × 3, float64 | 1,790.2 | 334.7 | 5.35× faster |
| 2D vector dot product | pre-existing rows | 336.3 | 62.7 | 5.36× faster |
| 2D vector cross product | pre-existing rows | 323.5 | 60.3 | 5.36× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,327.0 | 805.0 | 5.38× faster |
| nonzero | 1,024 elements | 1,972.3 | 366.5 | 5.38× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,239.0 | 1,157.0 | 5.39× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 292.7 | 54.2 | 5.40× faster |
| 3D vector dot product | pre-existing rows | 344.4 | 63.5 | 5.42× faster |
| Row scatter | 4 × 4 × 8, int64 to float64, reversed row indices | 653.5 | 120.4 | 5.43× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 2,192.8 | 402.8 | 5.44× faster |
| squared length | 1,024 elements | 841.8 | 154.4 | 5.45× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 1,955.1 | 358.2 | 5.46× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 3,780.3 | 692.3 | 5.46× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,591.0 | 1,207.0 | 5.46× faster |
| array split | 1,024 elements | 3,764.2 | 687.5 | 5.48× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 2,164.2 | 395.1 | 5.48× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 297.3 | 54.2 | 5.49× faster |
| take | 3 elements | 623.7 | 113.6 | 5.49× faster |
| flatnonzero | 1,024 elements | 2,335.8 | 425.2 | 5.49× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,417.0 | 619.5 | 5.52× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 2,125.1 | 385.1 | 5.52× faster |
| split | 1,024 elements | 4,151.0 | 749.9 | 5.54× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,668.9 | 482.0 | 5.54× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,155.4 | 750.3 | 5.54× faster |
| Output reuse: nanmin | 512 × 3, float64 | 7,716.3 | 1,391.5 | 5.55× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,521.7 | 274.4 | 5.55× faster |
| inner | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 173,463.9 | 31,247.8 | 5.55× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,166.4 | 750.3 | 5.55× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,020.7 | 542.9 | 5.56× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,022.5 | 542.1 | 5.58× faster |
| Typed indices: take | 32 indices, transposed int64 matrix, wrap mode | 5,699.0 | 1,020.7 | 5.58× faster |
| integer add | 3 elements, int64 | 454.0 | 81.0 | 5.60× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 7,713.7 | 1,373.3 | 5.62× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,218.0 | 394.2 | 5.63× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,239.0 | 1,107.0 | 5.64× faster |
| squared length | 3 elements | 354.4 | 62.8 | 5.64× faster |
| diagflat | 32 elements | 2,227.1 | 393.0 | 5.67× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,146.2 | 202.0 | 5.67× faster |
| Array method: mean | 3 elements | 1,325.1 | 233.5 | 5.67× faster |
| Truth queries: argwhere | 8 × 32 × 32, float64, reversed batches, stepped last axis | 30,381.7 | 5,343.6 | 5.69× faster |
| amin | 1,024 elements | 917.4 | 161.0 | 5.70× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 300.4 | 52.7 | 5.70× faster |
| array split | 3 elements | 3,245.1 | 569.1 | 5.70× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,192.0 | 910.1 | 5.70× faster |
| amax | 1,024 elements | 940.4 | 164.3 | 5.72× faster |
| split | 3 elements | 3,748.3 | 651.8 | 5.75× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,731.8 | 474.6 | 5.76× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 728.0 | 126.0 | 5.78× faster |
| 2D roll | 48 × 64, shifts (1, -1) | 5,802.7 | 999.4 | 5.81× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,440.0 | 1,107.0 | 5.82× faster |
| Array protocol: contains | 1,024 int64 elements | 1,179.6 | 201.2 | 5.86× faster |
| meshgrid | two 3-element vectors | 6,519.9 | 1,111.8 | 5.86× faster |
| Arguments: unique options | 512 elements | 14,588.7 | 2,484.0 | 5.87× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 736.1 | 125.3 | 5.87× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,318.4 | 224.4 | 5.88× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,937.0 | 1,006.1 | 5.90× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,936.0 | 1,005.9 | 5.90× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 5,937.1 | 1,006.0 | 5.90× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,936.9 | 1,005.9 | 5.90× faster |
| hstack | 3 elements | 865.8 | 146.4 | 5.91× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,440.4 | 412.1 | 5.92× faster |
| Output reuse: nansum along axis 1 | 512 × 64, float64, finite/NaN | 25,662.5 | 4,300.3 | 5.97× faster |
| isneginf | 1,024 elements | 1,036.7 | 173.6 | 5.97× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,078.4 | 180.5 | 5.97× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,604.4 | 435.0 | 5.99× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,641.0 | 1,107.0 | 6.00× faster |
| unique: return index, return counts, return inverse | 512 elements | 14,517.3 | 2,413.7 | 6.01× faster |
| random.uniform | 3 elements | 1,023.7 | 169.6 | 6.04× faster |
| ones like | 3 elements | 665.4 | 110.2 | 6.04× faster |
| ones | 3 elements | 503.4 | 83.1 | 6.06× faster |
| Output reuse: stack | 512 × 3, float64 | 4,447.1 | 732.1 | 6.07× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,388.7 | 721.4 | 6.08× faster |
| sort | 16 × 64, finite float64, strided axis 0 | 6,669.4 | 1,092.9 | 6.10× faster |
| isclose | 1,024 elements | 9,053.9 | 1,480.9 | 6.11× faster |
| argmin | 1,024 elements | 915.8 | 148.9 | 6.15× faster |
| linspace: dtype=int64 | 8 samples | 2,858.0 | 464.5 | 6.15× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,121.0 | 181.8 | 6.17× faster |
| around | 3 elements | 676.0 | 109.1 | 6.20× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,239.0 | 1,006.0 | 6.20× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,239.0 | 1,005.9 | 6.20× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 4,683.1 | 753.4 | 6.22× faster |
| 3D vector squared length | pre-existing rows | 368.0 | 59.2 | 6.22× faster |
| Arguments: sort descending | 512 × 3, float64 | 6,205.1 | 997.7 | 6.22× faster |
| linspace: dtype=float64 | 8 samples | 2,514.7 | 404.0 | 6.22× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,327.8 | 373.6 | 6.23× faster |
| searchsorted | 3 elements | 561.6 | 89.9 | 6.25× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,903.5 | 464.6 | 6.25× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 5,672.6 | 903.5 | 6.28× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 6,429.0 | 1,018.1 | 6.31× faster |
| ravel multi index | 1,024 elements | 3,692.7 | 583.8 | 6.33× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,524.8 | 398.9 | 6.33× faster |
| Output reuse: logical and | 512 × 3, float64 | 1,618.7 | 255.6 | 6.33× faster |
| Output reuse: amin | 512 × 3, float64 | 7,245.7 | 1,142.5 | 6.34× faster |
| expand dims | 1,024 elements | 1,028.5 | 162.1 | 6.34× faster |
| argsort | 3 elements, non-monotonic | 939.9 | 147.9 | 6.35× faster |
| Output reuse: std | 512 × 3, float64 | 13,381.9 | 2,104.9 | 6.36× faster |
| expand dims | 3 elements | 1,033.5 | 162.1 | 6.38× faster |
| 2D vector squared length | pre-existing rows | 372.5 | 58.4 | 6.38× faster |
| unique with inverse indices | 512 elements, float64, reversed | 12,851.0 | 2,008.0 | 6.40× faster |
| Output reuse: var | 512 × 3, float64 | 12,861.8 | 2,008.8 | 6.40× faster |
| cumsum | 3 elements | 904.0 | 140.9 | 6.42× faster |
| unique: return index | 8 elements | 2,413.6 | 373.7 | 6.46× faster |
| sort | 64 × 64, bool, strided axis 0 | 21,093.3 | 3,265.3 | 6.46× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,534.0 | 855.0 | 6.47× faster |
| argmax | 3 elements | 683.2 | 105.4 | 6.48× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,448.7 | 223.2 | 6.49× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,238.9 | 956.0 | 6.53× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,768.1 | 422.9 | 6.55× faster |
| outer | 3 elements | 958.8 | 146.4 | 6.55× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 10,541.1 | 1,606.5 | 6.56× faster |
| Arguments: std correction | 512 × 3, float64 | 13,713.2 | 2,087.0 | 6.57× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,811.1 | 425.3 | 6.61× faster |
| Arguments: var ddof | 512 × 3, float64 | 13,504.5 | 2,041.2 | 6.62× faster |
| Arguments: std dtype | 512 × 3, float64 | 13,743.8 | 2,076.8 | 6.62× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,807.5 | 424.1 | 6.62× faster |
| dot | 64 values per vector, stepped bool vectors, no shared true value | 403.8 | 60.9 | 6.63× faster |
| Arguments: std ddof | 512 × 3, float64 | 13,977.9 | 2,107.4 | 6.63× faster |
| Arguments: var correction | 512 × 3, float64 | 13,519.8 | 2,036.1 | 6.64× faster |
| diagflat | 3 elements | 2,000.8 | 300.5 | 6.66× faster |
| linspace | 1,024 elements | 2,790.5 | 416.4 | 6.70× faster |
| Arguments: var dtype | 512 × 3, float64 | 13,514.7 | 2,015.7 | 6.70× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 13,998.3 | 2,087.0 | 6.71× faster |
| linspace: retstep=True | 8 samples | 2,307.6 | 343.4 | 6.72× faster |
| zeros like | 3 elements | 596.8 | 88.7 | 6.73× faster |
| Output reuse: nanmax across rows | 8 × 33, float64 | 1,498.5 | 222.0 | 6.75× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 7,858.7 | 1,156.4 | 6.80× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,188.0 | 906.0 | 6.83× faster |
| linspace: endpoint=False | 8 samples | 2,141.0 | 313.1 | 6.84× faster |
| Output reuse: nanmin across rows | 8 × 33, float64 | 1,515.6 | 220.9 | 6.86× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,090.6 | 158.8 | 6.87× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,534.0 | 805.0 | 6.87× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,425.5 | 207.3 | 6.88× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 425.9 | 61.9 | 6.88× faster |
| Array method: all | 3 elements | 544.5 | 78.6 | 6.93× faster |
| Broadcast assignment | 4 × 128 × 32 × 2, stepped float64 | 47,404.5 | 6,832.0 | 6.94× faster |
| Arguments: argsort descending | 512 × 3, float64 | 6,958.5 | 997.7 | 6.97× faster |
| tile | 1,024 elements | 1,933.8 | 276.3 | 7.00× faster |
| allclose | 1,024 elements | 10,067.4 | 1,428.0 | 7.05× faster |
| sum | 1,024 elements | 1,011.4 | 142.7 | 7.09× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 397.2 | 55.8 | 7.12× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 1,956.7 | 274.6 | 7.13× faster |
| isneginf | 3 elements | 714.5 | 100.2 | 7.13× faster |
| interp | 128 × 128, strided float64 queries, 128 samples | 413,417.4 | 57,872.5 | 7.14× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 401.0 | 55.8 | 7.19× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 5,773.0 | 803.0 | 7.19× faster |
| round | 3 elements | 673.0 | 93.2 | 7.22× faster |
| Arguments: index memoryview | 8 × 3, float64 | 882.8 | 122.2 | 7.22× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,836.0 | 805.0 | 7.25× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,836.0 | 805.0 | 7.25× faster |
| argmin | 3 elements | 679.5 | 93.7 | 7.25× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 405.7 | 55.7 | 7.28× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 407.2 | 55.8 | 7.30× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 395.6 | 54.2 | 7.30× faster |
| linspace: dtype=bool | 8 samples | 2,964.1 | 404.0 | 7.34× faster |
| zeros like | 1,024 elements | 923.8 | 125.8 | 7.34× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 408.0 | 55.0 | 7.42× faster |
| Arguments: interp period | 8 elements | 5,011.0 | 674.5 | 7.43× faster |
| unique with inverse indices | 8 elements, int64, reversed | 6,727.0 | 904.0 | 7.44× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 2,622.9 | 350.8 | 7.48× faster |
| Truth queries: count nonzero | 3 × 6 × 4, float64, stepped last axis, axis 0 | 1,500.1 | 199.9 | 7.50× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 22,167.3 | 2,948.9 | 7.52× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,075.3 | 142.9 | 7.52× faster |
| isposinf | 1,024 elements | 1,317.3 | 174.4 | 7.55× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 22,465.1 | 2,959.0 | 7.59× faster |
| Strided predicates: isneginf | 16 × 8, float64, transposed, column-major output | 676.5 | 89.0 | 7.60× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,603.1 | 208.3 | 7.70× faster |
| Output reuse: sum | 8 × 3, float64 | 1,072.4 | 138.7 | 7.73× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 6,225.1 | 803.0 | 7.75× faster |
| interp.unordered | 1,024 elements | 36,486.8 | 4,690.2 | 7.78× faster |
| cumprod | 3 elements | 825.1 | 106.0 | 7.78× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 23,293.3 | 2,979.2 | 7.82× faster |
| indices | 2 × 2 | 1,520.1 | 194.0 | 7.84× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,079.4 | 137.6 | 7.84× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 23,439.8 | 2,969.1 | 7.89× faster |
| dot | 64 values per vector, stepped bool vectors, first pair true | 362.9 | 45.9 | 7.91× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,383.2 | 424.2 | 7.98× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 23,369.1 | 2,928.7 | 7.98× faster |
| Output reuse: amax | 8 × 3, float64 | 1,078.1 | 134.4 | 8.02× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,792.4 | 3,463.9 | 8.02× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 23,449.8 | 2,918.6 | 8.03× faster |
| mean | 1,024 elements | 1,688.0 | 209.8 | 8.05× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,034.9 | 252.4 | 8.06× faster |
| dot | 4,096 values per vector, stepped bool vectors, first pair true | 363.9 | 45.1 | 8.07× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 27,949.0 | 3,453.8 | 8.09× faster |
| ptp | 3 elements | 1,171.5 | 144.4 | 8.11× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 1,262.6 | 155.4 | 8.12× faster |
| any | 3 elements | 1,023.1 | 125.9 | 8.13× faster |
| integer divide | 3 elements, int64 | 1,180.9 | 144.4 | 8.18× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 1,282.0 | 156.2 | 8.21× faster |
| Output reuse: prod | 8 × 3, float64 | 1,192.3 | 145.1 | 8.22× faster |
| Order queries: searchsorted | 4,096 float64 values, 32 × 32 queries, strided | 34,783.7 | 4,217.4 | 8.25× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 11,553.2 | 1,398.7 | 8.26× faster |
| 3D vector length (norm) | pre-existing rows | 639.2 | 77.2 | 8.28× faster |
| isposinf | 3 elements | 876.9 | 105.4 | 8.32× faster |
| unique with inverse indices | 8 elements, float64, reversed | 7,528.9 | 904.1 | 8.33× faster |
| interp.periodic | 3 elements | 5,032.0 | 599.4 | 8.40× faster |
| squared distance | 3 elements | 550.3 | 65.2 | 8.44× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,454.2 | 171.7 | 8.47× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,055.1 | 242.4 | 8.48× faster |
| Output reuse: cumsum | 8 × 12, float64, transposed, axis 0 | 1,256.1 | 147.9 | 8.49× faster |
| Output reuse: logical and | 8 × 3, float64 | 751.7 | 87.6 | 8.58× faster |
| Output reuse: logical xor | 8 × 3, float64 | 738.7 | 85.8 | 8.61× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,071.3 | 123.9 | 8.65× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 8,935.8 | 1,031.6 | 8.66× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 1,713.8 | 197.6 | 8.67× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 8,753.7 | 991.2 | 8.83× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 8,718.2 | 981.1 | 8.89× faster |
| Output reuse: any | 8 × 3, float64 | 1,043.8 | 116.6 | 8.95× faster |
| Output reuse: all | 8 × 3, float64 | 1,024.6 | 114.4 | 8.96× faster |
| Output reuse: amin | 8 × 3, float64 | 1,120.3 | 124.9 | 8.97× faster |
| amin | 3 elements | 840.6 | 93.0 | 9.04× faster |
| Output reuse: cumprod | 8 × 12, float64, packed, axis 0 | 1,282.1 | 141.6 | 9.05× faster |
| Output reuse: round | 8 × 3, float64 | 578.7 | 63.9 | 9.06× faster |
| prod | 3 elements | 864.7 | 95.4 | 9.06× faster |
| clip | 3 elements | 1,200.0 | 132.3 | 9.07× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 1,300.9 | 143.0 | 9.10× faster |
| Output reuse: logical or | 8 × 3, float64 | 741.5 | 81.5 | 9.10× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,110.0 | 121.6 | 9.13× faster |
| linalg.norm | 1,024 elements | 2,541.9 | 273.8 | 9.28× faster |
| var | 1,024 elements | 5,203.5 | 560.3 | 9.29× faster |
| any | 1,024 elements | 1,205.5 | 129.4 | 9.32× faster |
| linalg.norm | 3 elements | 665.2 | 71.3 | 9.33× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,348.1 | 144.4 | 9.34× faster |
| squared length | 16,384 values, stepped bool | 4,347.6 | 462.0 | 9.41× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,171.3 | 124.2 | 9.43× faster |
| std | 1,024 elements | 5,630.4 | 594.9 | 9.46× faster |
| Strided predicates: isneginf | 8 × 16, float64, fully reversed | 987.6 | 104.0 | 9.50× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,397.3 | 147.1 | 9.50× faster |
| amax | 3 elements | 805.7 | 84.2 | 9.57× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,747.1 | 181.8 | 9.61× faster |
| Truth queries: any | 3 × 6 × 4, float64, stepped last axis, all zeros | 1,159.6 | 120.4 | 9.63× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,560.2 | 161.9 | 9.64× faster |
| cross | 1,024 × 3 | 15,193.0 | 1,576.0 | 9.64× faster |
| distance | 3 elements | 954.1 | 98.7 | 9.67× faster |
| 2D vector squared distance | pre-existing rows | 591.6 | 60.8 | 9.73× faster |
| 3D vector squared distance | pre-existing rows | 594.5 | 60.9 | 9.76× faster |
| Strided predicates: isposinf | 16 × 8, float64, transposed, column-major output | 865.0 | 88.3 | 9.80× faster |
| roll | 1,024 elements | 4,002.8 | 405.6 | 9.87× faster |
| Order queries: argmin | 8 × 16 float64, reversed | 978.5 | 98.2 | 9.96× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 7,316.7 | 727.1 | 10.06× faster |
| sum | 3 elements | 838.8 | 83.2 | 10.08× faster |
| 2D roll | 8 × 12, shifts (1, -1) | 5,033.1 | 487.3 | 10.33× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,389.0 | 134.4 | 10.33× faster |
| Output reuse: take | 8 × 3, float64 | 865.2 | 81.9 | 10.56× faster |
| Strided predicates: isposinf | 8 × 16, float64, fully reversed | 1,224.9 | 115.9 | 10.57× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 19,079.1 | 1,790.6 | 10.66× faster |
| Output reuse: cumsum | 8 × 12, float64, reversed, flattened | 1,493.2 | 139.4 | 10.71× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,720.0 | 159.8 | 10.76× faster |
| Output reuse: isneginf | 8 × 3, float64 | 658.4 | 60.7 | 10.85× faster |
| Truth queries: argwhere | 3 × 6 × 4, float64, reversed batches, stepped last axis | 2,153.4 | 197.6 | 10.90× faster |
| linspace: array endpoints, axis=1 | 512 samples | 10,578.6 | 969.5 | 10.91× faster |
| 2D vector length (norm) | pre-existing rows | 724.2 | 66.0 | 10.97× faster |
| sort | 1,024 elements, non-monotonic, repeated | 17,148.0 | 1,539.6 | 11.14× faster |
| Output reuse: any | 512 × 3, float64 | 4,156.6 | 371.9 | 11.18× faster |
| logical xor | 3 elements | 1,208.0 | 106.5 | 11.34× faster |
| 2D vector distance | pre-existing rows | 992.6 | 86.6 | 11.46× faster |
| 3D vector distance | pre-existing rows | 992.6 | 86.4 | 11.49× faster |
| random.randint | 3 elements | 2,452.6 | 212.4 | 11.55× faster |
| Truth queries: count nonzero | 8 × 12, float64, packed, axis 0 | 1,436.2 | 123.7 | 11.61× faster |
| fabs | 1,024 elements | 1,841.7 | 158.4 | 11.63× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 985.9 | 84.7 | 11.64× faster |
| determinant | 3 × 3 | 1,299.5 | 110.1 | 11.80× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 1,994.9 | 167.4 | 11.92× faster |
| mean | 3 elements | 1,468.2 | 123.1 | 11.93× faster |
| all | 3 elements | 977.1 | 81.5 | 11.99× faster |
| Output reuse: cumsum | 512 × 32, float64, transposed, axis 0 | 78,822.6 | 6,528.2 | 12.07× faster |
| Strided predicates: contains | 4 × 8 × 4, float64, absent value, reversed batches, stepped last axis | 1,185.5 | 98.1 | 12.08× faster |
| nansum | 1,024 elements, finite/NaN | 3,781.0 | 307.0 | 12.32× faster |
| linspace | 3 elements | 2,142.0 | 173.1 | 12.37× faster |
| normalize | 3 elements | 1,053.7 | 84.8 | 12.43× faster |
| Output reuse: all | 512 × 3, float64 | 4,259.0 | 339.7 | 12.54× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,514.4 | 119.4 | 12.68× faster |
| 2D tile | 2 × 3, reps (2, 2) | 1,818.2 | 143.1 | 12.71× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 1,788.2 | 140.4 | 12.74× faster |
| unique: return counts | 8 elements | 4,377.9 | 343.4 | 12.75× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 24,267.8 | 1,838.0 | 13.20× faster |
| unique: multidimensional rows | 128 × 8 × 4, strided int64, all options | 96,951.4 | 7,323.5 | 13.24× faster |
| linspace: array endpoints, axis=1 | 8 samples | 6,741.1 | 494.9 | 13.62× faster |
| Output reuse: clip | 8 × 3, float64 | 1,194.2 | 87.2 | 13.69× faster |
| tile | 3 elements | 1,677.5 | 121.9 | 13.76× faster |
| Output reuse: isposinf | 8 × 3, float64 | 832.0 | 60.4 | 13.77× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 1,940.9 | 140.4 | 13.82× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 1,940.9 | 139.6 | 13.90× faster |
| Strided predicates: isfinite | 4 × 32 × 32, int64, reversed batches, stepped last axis | 1,744.4 | 125.0 | 13.96× faster |
| unique: return index, return counts, return inverse | 8 elements | 7,533.9 | 535.3 | 14.07× faster |
| roll | 3 elements | 3,694.5 | 261.3 | 14.14× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 25,737.3 | 1,807.7 | 14.24× faster |
| Output reuse: mean | 8 × 3, float64 | 2,007.1 | 140.3 | 14.31× faster |
| Output reuse: var | 8 × 3, float64 | 4,369.2 | 302.2 | 14.46× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 31,094.8 | 2,120.8 | 14.66× faster |
| random.seed | seed value | 1,274.9 | 86.9 | 14.67× faster |
| Output reuse: cumprod | 512 × 32, float64, packed, axis 0 | 47,840.4 | 3,252.6 | 14.71× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 27,237.0 | 1,838.0 | 14.82× faster |
| nanmax | 3 elements, finite/NaN | 1,520.1 | 101.4 | 14.99× faster |
| nanmin | 3 elements, finite/NaN | 1,499.0 | 99.5 | 15.07× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 6,741.3 | 445.1 | 15.15× faster |
| Output reuse: std | 8 × 3, float64 | 4,632.2 | 302.5 | 15.31× faster |
| sum | 128 values, packed bool | 1,123.2 | 73.1 | 15.37× faster |
| 3D vector normalization | pre-existing rows | 1,153.5 | 74.3 | 15.52× faster |
| argwhere | 3 elements | 1,589.0 | 102.2 | 15.55× faster |
| 2D vector normalization | pre-existing rows | 1,156.8 | 74.4 | 15.55× faster |
| Array protocol: contains | 3 int64 elements | 853.0 | 54.6 | 15.62× faster |
| Arguments: unique equal nan | 8 elements | 4,357.0 | 272.8 | 15.97× faster |
| Output reuse: sin | 4 × 512 × 8, stepped int64 input and float64 output | 188,786.1 | 11,819.3 | 15.97× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 26,817.9 | 1,676.4 | 16.00× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,664.2 | 166.0 | 16.05× faster |
| Output reuse: nansum along axis 1 | 8 × 33, float64, finite/NaN | 2,676.5 | 166.6 | 16.07× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 23,555.9 | 1,454.2 | 16.20× faster |
| Arguments: var ddof | 8 × 3, float64 | 4,724.2 | 284.0 | 16.63× faster |
| Arguments: unique options | 8 elements | 7,540.2 | 450.0 | 16.76× faster |
| mean function: out | 512 × 4 × 3, float64 | 28,277.2 | 1,671.4 | 16.92× faster |
| mean method: out | 512 × 4 × 3, float64 | 24,818.3 | 1,454.3 | 17.07× faster |
| Output reuse: logical or | 512 × 3, float64 | 1,555.1 | 91.1 | 17.07× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,639.5 | 154.6 | 17.07× faster |
| Arguments: var correction | 8 × 3, float64 | 4,629.4 | 270.3 | 17.13× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 22,217.8 | 1,242.2 | 17.89× faster |
| sum method: out | 512 × 4 × 3, float64 | 22,212.7 | 1,221.9 | 18.18× faster |
| unique: return counts | 512 elements | 6,175.5 | 333.2 | 18.53× faster |
| unique | 1,024 elements | 6,993.9 | 370.2 | 18.89× faster |
| Arguments: std ddof | 8 × 3, float64 | 4,988.4 | 263.7 | 18.92× faster |
| Arguments: var dtype | 8 × 3, float64 | 4,584.8 | 231.6 | 19.80× faster |
| nansum | 3 elements, finite/NaN | 1,987.3 | 99.9 | 19.89× faster |
| Typed indices: take | 32 indices, reversed float64 vector, Boolean indices | 3,222.6 | 161.6 | 19.94× faster |
| allclose | 16 × 16, strided float64, broadcast column | 10,785.4 | 539.3 | 20.00× faster |
| sum function: out | 512 × 4 × 3, float64 | 24,116.4 | 1,191.6 | 20.24× faster |
| Arguments: std correction | 8 × 3, float64 | 4,921.8 | 242.8 | 20.27× faster |
| Arguments: std dtype | 8 × 3, float64 | 4,878.0 | 240.3 | 20.30× faster |
| Output reuse: ptp | 512 × 3, float64 | 13,993.3 | 677.2 | 20.66× faster |
| Typed indices: take | 32 indices, reversed float64 vector, stepped int64 indices | 3,155.2 | 147.2 | 21.43× faster |
| linalg.det | 3 × 3 | 2,495.0 | 111.1 | 22.46× faster |
| isclose | 16 × 16, strided float64, broadcast column | 9,634.0 | 428.0 | 22.51× faster |
| isclose | 16 × 16, strided int64, broadcast column | 10,014.7 | 437.8 | 22.88× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 28,443.8 | 1,201.8 | 23.67× faster |
| Typed indices: take | 1,024 indices, 65,536-element reversed float64 vector | 19,561.4 | 823.4 | 23.76× faster |
| unique | 3 elements | 4,487.0 | 158.4 | 28.33× faster |
| unique: axis=0, return index | 8 × 2 | 13,815.4 | 454.4 | 30.40× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 18,758.9 | 605.9 | 30.96× faster |
| unique: axis=0, return counts | 512 × 2 | 117,466.4 | 3,736.6 | 31.44× faster |
| std | 3 elements | 4,739.3 | 150.6 | 31.47× faster |
| sum | 16,384 values, packed bool | 6,786.4 | 210.3 | 32.27× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 130,105.3 | 3,888.1 | 33.46× faster |
| unique: axis=0, return counts | 8 × 2 | 15,608.0 | 464.5 | 33.60× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 16,984.8 | 501.4 | 33.87× faster |
| isclose | 3 elements | 7,140.8 | 208.3 | 34.28× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 177,050.3 | 4,886.6 | 36.23× faster |
| unique: axis=0, return index | 512 × 2 | 121,940.2 | 3,352.9 | 36.37× faster |
| unique: multidimensional rows | 8 × 8 × 4, strided int64, all options | 59,566.2 | 1,521.2 | 39.16× faster |
| var | 3 elements | 4,407.8 | 111.2 | 39.64× faster |
| allclose | 3 elements | 8,185.0 | 129.9 | 63.01× faster |
| cross | 3 elements | 10,116.3 | 87.9 | 115.09× faster |
| Array protocol: repr | 3 int64 elements | 10,840.6 | 89.4 | 121.26× faster |
| Typed indices: take | 32 indices, 65,536-element reversed float64 vector | 17,975.4 | 130.7 | 137.53× faster |
| 3D vector cross product | pre-existing rows | 10,810.9 | 76.7 | 140.95× faster |
| coplanar | 4 points | 12,454.6 | 49.1 | 253.66× faster |
| coplanar | 1,024 points | 660,149.5 | 914.7 | 721.71× faster |
| get vector math | Python setting | — | 51.3 | — |
| set vector math | Python setting | — | 52.7 | — |
| vector math | Python setting | — | 897.0 | — |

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
